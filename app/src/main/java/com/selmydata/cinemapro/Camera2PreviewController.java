package com.selmydata.cinemapro;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Size;
import android.view.Surface;
import android.view.TextureView;

import java.util.Collections;
import java.util.concurrent.Executor;

final class Camera2PreviewController implements AutoCloseable {
    interface Listener {
        void onStarted();
        void onError(String message);
    }

    private final CameraManager manager;
    private final Handler main = new Handler(android.os.Looper.getMainLooper());
    private final HandlerThread thread = new HandlerThread("CinemaPro-Camera2Preview");
    private final Handler worker;
    private CameraDevice device;
    private CameraCaptureSession session;
    private Surface surface;
    private int generation;
    private boolean closed;

    Camera2PreviewController(Context context) {
        manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    void start(Camera2LensDiscovery.LensCandidate lens, TextureView view, Listener listener) {
        int request = ++generation;
        worker.post(() -> {
            releaseCamera();
            if (closed || request != generation) return;
            SurfaceTexture texture = view.getSurfaceTexture();
            if (texture == null) { error(listener, "Preview surface is not ready"); return; }

            try {
                CameraCharacteristics c = manager.getCameraCharacteristics(lens.parentId);
                android.hardware.camera2.params.StreamConfigurationMap map =
                        c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
                Size size = chooseSize(map == null ? null : map.getOutputSizes(SurfaceTexture.class));
                if (size == null) { error(listener, "No SurfaceTexture output supported"); return; }
                texture.setDefaultBufferSize(size.getWidth(), size.getHeight());
                surface = new Surface(texture);

                manager.openCamera(lens.parentId, new CameraDevice.StateCallback() {
                    @Override public void onOpened(CameraDevice opened) {
                        if (closed || request != generation) { opened.close(); return; }
                        device = opened;
                        configure(opened, lens, listener, request);
                    }
                    @Override public void onDisconnected(CameraDevice camera) {
                        camera.close();
                        error(listener, "Camera disconnected");
                    }
                    @Override public void onError(CameraDevice camera, int code) {
                        camera.close();
                        error(listener, "Camera open error " + code);
                    }
                }, worker);
            } catch (CameraAccessException | SecurityException | IllegalArgumentException
                     | IllegalStateException e) {
                error(listener, "Preview open failed: " + e.getMessage());
            }
        });
    }

    private void configure(CameraDevice camera, Camera2LensDiscovery.LensCandidate lens,
                           Listener listener, int request) {
        CameraCaptureSession.StateCallback callback = new CameraCaptureSession.StateCallback() {
            @Override public void onConfigured(CameraCaptureSession configured) {
                if (closed || request != generation) { configured.close(); return; }
                session = configured;
                try {
                    CaptureRequest.Builder builder =
                            camera.createCaptureRequest(CameraDevice.TEMPLATE_PREVIEW);
                    builder.addTarget(surface);
                    builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
                    builder.set(CaptureRequest.CONTROL_AF_MODE,
                            CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO);
                    configured.setRepeatingRequest(builder.build(), null, worker);
                    main.post(() -> { if (!closed && request == generation) listener.onStarted(); });
                } catch (CameraAccessException | IllegalStateException e) {
                    error(listener, "Preview request failed: " + e.getMessage());
                }
            }
            @Override public void onConfigureFailed(CameraCaptureSession failed) {
                failed.close();
                error(listener, "Preview session configuration failed");
            }
        };

        try {
            if (lens.physical && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                OutputConfiguration output = new OutputConfiguration(surface);
                output.setPhysicalCameraId(lens.id);
                Executor executor = command -> worker.post(command);
                camera.createCaptureSession(new SessionConfiguration(
                        SessionConfiguration.SESSION_REGULAR,
                        Collections.singletonList(output), executor, callback));
            } else {
                camera.createCaptureSession(Collections.singletonList(surface), callback, worker);
            }
        } catch (CameraAccessException | IllegalArgumentException | IllegalStateException e) {
            error(listener, "Preview configuration failed: " + e.getMessage());
        }
    }

    private static Size chooseSize(Size[] sizes) {
        if (sizes == null) return null;
        Size best = null;
        long bestScore = Long.MAX_VALUE;
        for (Size size : sizes) {
            if (size.getWidth() < 320 || size.getHeight() < 240) continue;
            long score = Math.abs((long) size.getWidth() * size.getHeight() - 1280L * 720L);
            if (score < bestScore) { best = size; bestScore = score; }
        }
        return best;
    }

    private void error(Listener listener, String message) {
        main.post(() -> { if (!closed) listener.onError(message); });
    }

    private void releaseCamera() {
        if (session != null) {
            try { session.stopRepeating(); } catch (Exception ignored) {}
            session.close();
            session = null;
        }
        if (device != null) { device.close(); device = null; }
        if (surface != null) { surface.release(); surface = null; }
    }

    @Override public void close() {
        closed = true;
        generation++;
        worker.post(this::releaseCamera);
        thread.quitSafely();
    }
}
