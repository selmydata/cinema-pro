package com.selmydata.cinemapro;

import android.content.Context;
import android.graphics.ImageFormat;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.media.Image;
import android.media.ImageReader;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Size;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.Executor;

final class Camera2LensDiscovery implements AutoCloseable {
    interface Listener {
        void onProbeStarted(String id);
        void onProbeResult(String id, String message, LensCandidate candidate);
        void onFinished(List<LensCandidate> candidates);
    }

    static final class LensCandidate {
        final String id;
        final String parentId;
        final boolean physical;
        final int width;
        final int height;

        LensCandidate(String id, String parentId, boolean physical, Size size) {
            this.id = id;
            this.parentId = parentId;
            this.physical = physical;
            width = size.getWidth();
            height = size.getHeight();
        }

        String routeLabel() {
            return physical ? "physical via " + parentId : "standalone";
        }
    }

    private static final long TIMEOUT_MS = 4500L;
    private final CameraManager manager;
    private final Listener listener;
    private final Handler main = new Handler(android.os.Looper.getMainLooper());
    private final HandlerThread thread = new HandlerThread("CinemaPro-LensProbe");
    private final Handler worker;
    private final List<String> ids = CameraIdRange.primaryAndExtendedIds();
    private final List<LensCandidate> passed = new ArrayList<>();
    private final Set<String> logicalIds = new HashSet<>();
    private final Map<String, String> physicalParents = new HashMap<>();

    private int index;
    private boolean closed;
    private boolean finished;
    private String currentId;
    private String parentId;
    private boolean physical;
    private ImageReader reader;
    private CameraDevice device;
    private CameraCaptureSession session;
    private Runnable timeout;

    Camera2LensDiscovery(Context context, Listener listener) {
        manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        this.listener = listener;
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    void start() {
        worker.post(() -> {
            if (closed) return;
            buildPhysicalMap();
            probeNext();
        });
    }

    private void buildPhysicalMap() {
        try {
            for (String logicalId : manager.getCameraIdList()) {
                // Logical camera IDs are available on all supported Camera2
                // versions. Physical-camera relationships require API 28.
                logicalIds.add(logicalId);
                if (Build.VERSION.SDK_INT < Build.VERSION_CODES.P) continue;

                CameraCharacteristics c = manager.getCameraCharacteristics(logicalId);
                Set<String> children = c.getPhysicalCameraIds();
                if (children != null) {
                    for (String child : children) physicalParents.put(child, logicalId);
                }
            }
        } catch (CameraAccessException | SecurityException e) {
            postResult("—", "Could not read Camera2 inventory: " + e.getMessage(), null);
        }
    }

    private void probeNext() {
        if (closed) return;
        if (index >= ids.size()) {
            List<LensCandidate> copy = new ArrayList<>(passed);
            main.post(() -> { if (!closed) listener.onFinished(Collections.unmodifiableList(copy)); });
            return;
        }

        currentId = ids.get(index++);
        final String probingId = currentId;
        finished = false;
        main.post(() -> { if (!closed) listener.onProbeStarted(probingId); });

        try {
            physical = !logicalIds.contains(currentId) && physicalParents.containsKey(currentId);
            if (!logicalIds.contains(currentId) && !physical) {
                finish("Not exposed by Camera2 as a logical or physical ID", null);
                return;
            }

            parentId = physical ? physicalParents.get(currentId) : currentId;
            CameraCharacteristics c = manager.getCameraCharacteristics(parentId);
            android.hardware.camera2.params.StreamConfigurationMap map =
                    c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            Size size = chooseSize(map == null ? null : map.getOutputSizes(ImageFormat.YUV_420_888));
            if (size == null) {
                finish("No usable YUV output stream", null);
                return;
            }

            reader = ImageReader.newInstance(size.getWidth(), size.getHeight(),
                    ImageFormat.YUV_420_888, 2);
            reader.setOnImageAvailableListener(source -> {
                Image image = null;
                try {
                    image = source.acquireLatestImage();
                    if (image != null) {
                        Size delivered = new Size(image.getWidth(), image.getHeight());
                        image.close();
                        image = null;
                        finish("First frame delivered: " + delivered.getWidth() + "x"
                                + delivered.getHeight(),
                                new LensCandidate(currentId, parentId, physical, delivered));
                    }
                } catch (IllegalStateException e) {
                    finish("ImageReader error: " + e.getMessage(), null);
                } finally {
                    if (image != null) image.close();
                }
            }, worker);

            timeout = () -> finish("Timed out waiting for a real frame", null);
            worker.postDelayed(timeout, TIMEOUT_MS);
            manager.openCamera(parentId, new CameraDevice.StateCallback() {
                @Override public void onOpened(CameraDevice opened) {
                    if (closed || finished) { opened.close(); return; }
                    device = opened;
                    configureProbe(opened);
                }
                @Override public void onDisconnected(CameraDevice camera) {
                    camera.close();
                    finish("Camera disconnected during probe", null);
                }
                @Override public void onError(CameraDevice camera, int error) {
                    camera.close();
                    finish("Camera open error " + error, null);
                }
            }, worker);
        } catch (CameraAccessException | SecurityException | IllegalArgumentException
                 | IllegalStateException e) {
            finish("Probe setup failed: " + e.getMessage(), null);
        }
    }

    private void configureProbe(CameraDevice camera) {
        CameraCaptureSession.StateCallback callback = new CameraCaptureSession.StateCallback() {
            @Override public void onConfigured(CameraCaptureSession configured) {
                if (closed || finished) { configured.close(); return; }
                session = configured;
                try {
                    CaptureRequest.Builder request =
                            camera.createCaptureRequest(CameraDevice.TEMPLATE_PREVIEW);
                    request.addTarget(reader.getSurface());
                    request.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                    configured.setRepeatingRequest(request.build(), null, worker);
                } catch (CameraAccessException | IllegalStateException e) {
                    finish("Repeating stream failed: " + e.getMessage(), null);
                }
            }
            @Override public void onConfigureFailed(CameraCaptureSession failed) {
                failed.close();
                finish("HAL rejected stream configuration", null);
            }
        };

        try {
            if (physical && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                OutputConfiguration output = new OutputConfiguration(reader.getSurface());
                output.setPhysicalCameraId(currentId);
                Executor executor = command -> worker.post(command);
                camera.createCaptureSession(new SessionConfiguration(
                        SessionConfiguration.SESSION_REGULAR,
                        Collections.singletonList(output), executor, callback));
            } else {
                camera.createCaptureSession(Collections.singletonList(reader.getSurface()),
                        callback, worker);
            }
        } catch (CameraAccessException | IllegalArgumentException | IllegalStateException e) {
            finish("Session creation failed: " + e.getMessage(), null);
        }
    }

    private static Size chooseSize(Size[] sizes) {
        if (sizes == null) return null;
        Size best = null;
        long bestScore = Long.MAX_VALUE;
        for (Size size : sizes) {
            if (size.getWidth() < 320 || size.getHeight() < 240) continue;
            double ratioError = Math.abs((double) size.getWidth() / size.getHeight() - 4.0 / 3.0);
            long areaError = Math.abs((long) size.getWidth() * size.getHeight() - 640L * 480L);
            long score = areaError + (long) (ratioError * 300000L);
            if (score < bestScore) { best = size; bestScore = score; }
        }
        return best;
    }

    private void finish(String message, LensCandidate candidate) {
        if (finished || closed) return;
        finished = true;
        if (timeout != null) { worker.removeCallbacks(timeout); timeout = null; }
        closeCurrent();
        if (candidate != null) passed.add(candidate);
        postResult(currentId, message, candidate);
        worker.postDelayed(this::probeNext, 180L);
    }

    private void postResult(String id, String message, LensCandidate candidate) {
        main.post(() -> { if (!closed) listener.onProbeResult(id, message, candidate); });
    }

    private void closeCurrent() {
        if (session != null) {
            try { session.stopRepeating(); } catch (Exception ignored) {}
            session.close();
            session = null;
        }
        if (device != null) { device.close(); device = null; }
        if (reader != null) {
            reader.setOnImageAvailableListener(null, null);
            reader.close();
            reader = null;
        }
    }

    @Override public void close() {
        closed = true;
        worker.post(() -> {
            if (timeout != null) worker.removeCallbacks(timeout);
            closeCurrent();
        });
        thread.quitSafely();
    }
}
