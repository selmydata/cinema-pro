package com.selmydata.cinemapro;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.MeteringRectangle;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.util.Range;
import android.util.Size;
import android.view.Surface;
import android.view.TextureView;

import java.util.Collections;
import java.util.concurrent.Executor;

/**
 * Owns the live Camera2 preview and applies only request keys selected from the
 * active camera's advertised capabilities. All camera/session calls stay on
 * its dedicated handler thread.
 */
final class Camera2PreviewController implements AutoCloseable {
    interface Listener {
        void onPreviewSizeResolved(Size actualSize);
        void onStarted();
        void onError(String message);
    }

    private final CameraManager manager;
    private final Handler main = new Handler(android.os.Looper.getMainLooper());
    private final HandlerThread thread = new HandlerThread("CinemaPro-Camera2Preview");
    private final Handler worker;

    private CameraDevice device;
    private CameraCaptureSession session;
    private CaptureRequest.Builder previewRequest;
    private Surface surface;
    private Rect activeArray;
    private int maxAfRegions;
    private int maxAeRegions;
    private volatile float zoomRatio = 1f;
    private int generation;
    private boolean closed;

    private volatile CameraController.LensCandidate activeLens;
    private volatile TextureView activeView;
    private volatile Listener activeListener;
    private volatile Size requestedPreviewSize;
    private volatile Size highSpeedPreviewSize;

    private volatile int awbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
    private volatile int tonemapMode = CaptureRequest.TONEMAP_MODE_FAST;
    private volatile int afMode = CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO;
    private volatile Integer exposureCompensation = 0;
    private volatile Integer manualIso;
    private volatile Long manualExposureNs;
    private volatile Float manualFocusDiopters;
    private volatile Float aperture;
    private volatile Range<Integer> targetFpsRange;

    Camera2PreviewController(Context context) {
        manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    void resetForLens(int whiteBalanceMode, int autofocusMode,
                       Range<Integer> defaultFpsRange, Size defaultPreviewSize) {
        awbMode = whiteBalanceMode;
        afMode = autofocusMode;
        tonemapMode = CaptureRequest.TONEMAP_MODE_FAST;
        exposureCompensation = 0;
        manualIso = null;
        manualExposureNs = null;
        manualFocusDiopters = null;
        aperture = null;
        targetFpsRange = defaultFpsRange;
        requestedPreviewSize = defaultPreviewSize;
        highSpeedPreviewSize = null;
        zoomRatio = 1f;
    }

    void start(CameraController.LensCandidate lens, TextureView view, Listener listener) {
        activeLens = lens;
        activeView = view;
        activeListener = listener;
        final int request = ++generation;
        worker.post(() -> {
            releaseCamera();
            if (closed || request != generation) return;
            SurfaceTexture texture = view.getSurfaceTexture();
            if (texture == null) {
                error(listener, "Preview surface is not ready");
                return;
            }

            try {
                CameraCharacteristics c = manager.getCameraCharacteristics(lens.parentId);
                android.hardware.camera2.params.StreamConfigurationMap map =
                        c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
                Size desiredSize = highSpeedPreviewSize != null
                        ? highSpeedPreviewSize : requestedPreviewSize;
                Size size = chooseSize(map == null
                        ? null : map.getOutputSizes(SurfaceTexture.class), desiredSize);
                if (size == null) {
                    error(listener, "No compatible SurfaceTexture output size");
                    return;
                }
                texture.setDefaultBufferSize(size.getWidth(), size.getHeight());
                main.post(() -> {
                    if (!closed && request == generation && listener != null) {
                        listener.onPreviewSizeResolved(size);
                    }
                });
                surface = new Surface(texture);

                manager.openCamera(lens.parentId, new CameraDevice.StateCallback() {
                    @Override public void onOpened(CameraDevice opened) {
                        if (closed || request != generation) {
                            opened.close();
                            return;
                        }
                        device = opened;
                        configure(opened, lens, listener, request);
                    }
                    @Override public void onDisconnected(CameraDevice camera) {
                        camera.close();
                        if (device == camera) device = null;
                        error(listener, "Camera disconnected");
                    }
                    @Override public void onError(CameraDevice camera, int code) {
                        camera.close();
                        if (device == camera) device = null;
                        error(listener, "Camera open error " + code);
                    }
                }, worker);
            } catch (CameraAccessException | SecurityException | IllegalArgumentException
                     | IllegalStateException e) {
                error(listener, "Preview open failed: " + e.getMessage());
            }
        });
    }

    private void configure(CameraDevice camera, CameraController.LensCandidate lens,
                           Listener listener, int request) {
        CameraCaptureSession.StateCallback callback = new CameraCaptureSession.StateCallback() {
            @Override public void onConfigured(CameraCaptureSession configured) {
                if (closed || request != generation) {
                    configured.close();
                    return;
                }
                session = configured;
                try {
                    boolean highSpeed = highSpeedPreviewSize != null
                            && configured instanceof CameraConstrainedHighSpeedCaptureSession;
                    previewRequest = camera.createCaptureRequest(highSpeed
                            ? CameraDevice.TEMPLATE_RECORD : CameraDevice.TEMPLATE_PREVIEW);
                    previewRequest.addTarget(surface);
                    applyRequestValues(previewRequest);
                    if (highSpeed) {
                        CameraConstrainedHighSpeedCaptureSession highSpeedSession =
                                (CameraConstrainedHighSpeedCaptureSession) configured;
                        highSpeedSession.setRepeatingBurst(
                                highSpeedSession.createHighSpeedRequestList(previewRequest.build()),
                                null, worker);
                    } else {
                        configured.setRepeatingRequest(previewRequest.build(), null, worker);
                    }
                    main.post(() -> {
                        if (!closed && request == generation) listener.onStarted();
                    });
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
            CameraCharacteristics characteristics = manager.getCameraCharacteristics(lens.parentId);
            activeArray = characteristics.get(CameraCharacteristics.SENSOR_INFO_ACTIVE_ARRAY_SIZE);
            Integer afRegions = characteristics.get(CameraCharacteristics.CONTROL_MAX_REGIONS_AF);
            Integer aeRegions = characteristics.get(CameraCharacteristics.CONTROL_MAX_REGIONS_AE);
            maxAfRegions = afRegions == null ? 0 : afRegions;
            maxAeRegions = aeRegions == null ? 0 : aeRegions;
            if (highSpeedPreviewSize != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M
                    && !lens.physical) {
                camera.createConstrainedHighSpeedCaptureSession(
                        Collections.singletonList(surface), callback, worker);
            } else if (lens.physical && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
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

    private void applyRequestValues(CaptureRequest.Builder builder) {
        builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
        builder.set(CaptureRequest.CONTROL_AWB_MODE, awbMode);
        builder.set(CaptureRequest.CONTROL_AF_MODE, afMode);
        builder.set(CaptureRequest.TONEMAP_MODE, tonemapMode);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            builder.set(CaptureRequest.CONTROL_ZOOM_RATIO, zoomRatio);
            builder.set(CaptureRequest.SCALER_CROP_REGION, null);
        } else {
            builder.set(CaptureRequest.SCALER_CROP_REGION, currentCropRegion());
        }

        if (manualIso != null && manualExposureNs != null) {
            builder.set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_OFF);
            builder.set(CaptureRequest.SENSOR_SENSITIVITY, manualIso);
            builder.set(CaptureRequest.SENSOR_EXPOSURE_TIME, manualExposureNs);
            builder.set(CaptureRequest.CONTROL_AE_EXPOSURE_COMPENSATION, null);
        } else {
            builder.set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_ON);
            builder.set(CaptureRequest.SENSOR_SENSITIVITY, null);
            builder.set(CaptureRequest.SENSOR_EXPOSURE_TIME, null);
            builder.set(CaptureRequest.CONTROL_AE_EXPOSURE_COMPENSATION,
                    exposureCompensation);
        }

        builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE,
                manualIso == null ? targetFpsRange : null);
        builder.set(CaptureRequest.LENS_FOCUS_DISTANCE,
                manualFocusDiopters != null && afMode == CaptureRequest.CONTROL_AF_MODE_OFF
                        ? manualFocusDiopters : null);
        builder.set(CaptureRequest.LENS_APERTURE, aperture);
    }

    private void updateRepeatingRequest() {
        worker.post(() -> {
            if (closed || session == null || previewRequest == null) return;
            try {
                applyRequestValues(previewRequest);
                session.setRepeatingRequest(previewRequest.build(), null, worker);
            } catch (CameraAccessException | IllegalStateException | IllegalArgumentException e) {
                Listener listener = activeListener;
                if (listener != null) error(listener, "Camera2 rejected setting: " + e.getMessage());
            }
        });
    }

    void setZoomRatio(float ratio) {
        zoomRatio = Math.max(1f, ratio);
        updateRepeatingRequest();
    }

    private Rect currentCropRegion() {
        if (activeArray == null) return null;
        float ratio = Math.max(1f, zoomRatio);
        int width = Math.max(2, Math.round(activeArray.width() / ratio));
        int height = Math.max(2, Math.round(activeArray.height() / ratio));
        int left = activeArray.centerX() - width / 2;
        int top = activeArray.centerY() - height / 2;
        left = Math.max(activeArray.left, left);
        top = Math.max(activeArray.top, top);
        int right = Math.min(activeArray.right, left + width);
        int bottom = Math.min(activeArray.bottom, top + height);
        return new Rect(left, top, right, bottom);
    }

    void setWhiteBalanceMode(int mode) {
        awbMode = mode;
        updateRepeatingRequest();
    }

    void setTonemapMode(int mode) {
        tonemapMode = mode;
        updateRepeatingRequest();
    }

    void setExposureCompensation(int index) {
        manualIso = null;
        manualExposureNs = null;
        exposureCompensation = index;
        updateRepeatingRequest();
    }

    void setManualExposure(int iso, long exposureTimeNs) {
        manualIso = iso;
        manualExposureNs = exposureTimeNs;
        exposureCompensation = null;
        updateRepeatingRequest();
    }

    void setAutoExposure() {
        manualIso = null;
        manualExposureNs = null;
        exposureCompensation = 0;
        updateRepeatingRequest();
    }

    void setAutoFocusMode(int mode) {
        afMode = mode;
        manualFocusDiopters = null;
        updateRepeatingRequest();
    }

    void setManualFocus(float diopters) {
        afMode = CaptureRequest.CONTROL_AF_MODE_OFF;
        manualFocusDiopters = Math.max(0f, diopters);
        updateRepeatingRequest();
    }

    void setAperture(float fNumber) {
        aperture = fNumber;
        updateRepeatingRequest();
    }

    void clearAperture() {
        aperture = null;
        updateRepeatingRequest();
    }

    void focusAt(float x, float y, int viewWidth, int viewHeight) {
        worker.post(() -> {
            if (closed || session == null || device == null || previewRequest == null
                    || activeArray == null || maxAfRegions <= 0
                    || viewWidth <= 0 || viewHeight <= 0) return;
            Rect visibleSensorRegion = currentCropRegion();
            if (visibleSensorRegion == null) return;
            int sensorX = visibleSensorRegion.left
                    + Math.round((x / viewWidth) * visibleSensorRegion.width());
            int sensorY = visibleSensorRegion.top
                    + Math.round((y / viewHeight) * visibleSensorRegion.height());
            int halfWidth = Math.max(32, activeArray.width() / 12);
            int halfHeight = Math.max(32, activeArray.height() / 12);
            int left = Math.max(activeArray.left, sensorX - halfWidth);
            int top = Math.max(activeArray.top, sensorY - halfHeight);
            int right = Math.min(activeArray.right, sensorX + halfWidth);
            int bottom = Math.min(activeArray.bottom, sensorY + halfHeight);
            if (right <= left || bottom <= top) return;

            MeteringRectangle region = new MeteringRectangle(
                    new Rect(left, top, right, bottom), MeteringRectangle.METERING_WEIGHT_MAX);
            try {
                previewRequest.set(CaptureRequest.CONTROL_AF_MODE,
                        CaptureRequest.CONTROL_AF_MODE_AUTO);
                previewRequest.set(CaptureRequest.CONTROL_AF_REGIONS,
                        new MeteringRectangle[]{region});
                if (maxAeRegions > 0) {
                    previewRequest.set(CaptureRequest.CONTROL_AE_REGIONS,
                            new MeteringRectangle[]{region});
                }
                CaptureRequest.Builder trigger = device.createCaptureRequest(
                        CameraDevice.TEMPLATE_PREVIEW);
                trigger.addTarget(surface);
                applyRequestValues(trigger);
                trigger.set(CaptureRequest.CONTROL_AF_MODE, CaptureRequest.CONTROL_AF_MODE_AUTO);
                trigger.set(CaptureRequest.CONTROL_AF_REGIONS, new MeteringRectangle[]{region});
                if (maxAeRegions > 0) {
                    trigger.set(CaptureRequest.CONTROL_AE_REGIONS,
                            new MeteringRectangle[]{region});
                }
                trigger.set(CaptureRequest.CONTROL_AF_TRIGGER,
                        CaptureRequest.CONTROL_AF_TRIGGER_START);
                session.capture(trigger.build(), null, worker);
                worker.postDelayed(() -> {
                    if (closed || session == null || previewRequest == null) return;
                    try {
                        previewRequest.set(CaptureRequest.CONTROL_AF_TRIGGER,
                                CaptureRequest.CONTROL_AF_TRIGGER_IDLE);
                        session.setRepeatingRequest(previewRequest.build(), null, worker);
                    } catch (CameraAccessException | IllegalStateException ignored) {}
                }, 180L);
            } catch (CameraAccessException | IllegalStateException | IllegalArgumentException e) {
                Listener listener = activeListener;
                if (listener != null) error(listener, "Touch focus failed: " + e.getMessage());
            }
        });
    }

    void clearFocus() {
        worker.post(() -> {
            if (closed || session == null || previewRequest == null) return;
            try {
                previewRequest.set(CaptureRequest.CONTROL_AF_MODE, afMode);
                previewRequest.set(CaptureRequest.CONTROL_AF_REGIONS, null);
                previewRequest.set(CaptureRequest.CONTROL_AE_REGIONS, null);
                previewRequest.set(CaptureRequest.CONTROL_AF_TRIGGER,
                        CaptureRequest.CONTROL_AF_TRIGGER_IDLE);
                session.setRepeatingRequest(previewRequest.build(), null, worker);
            } catch (CameraAccessException | IllegalStateException | IllegalArgumentException ignored) {}
        });
    }

    void stopPreview(Runnable onStopped) {
        generation++;
        worker.post(() -> {
            releaseCamera();
            if (onStopped != null) main.post(onStopped);
        });
    }

    void stopPreview() {
        generation++;
        worker.post(this::releaseCamera);
    }

    void setTargetFpsRange(Range<Integer> range) {
        boolean wasHighSpeed = highSpeedPreviewSize != null;
        highSpeedPreviewSize = null;
        targetFpsRange = range;
        if (wasHighSpeed) restartPreview(); else updateRepeatingRequest();
    }

    void setHighSpeedMode(Size size, Range<Integer> range) {
        highSpeedPreviewSize = size;
        requestedPreviewSize = size;
        targetFpsRange = range;
        restartPreview();
    }

    void setPreviewSize(Size size) {
        requestedPreviewSize = size;
        highSpeedPreviewSize = null;
        restartPreview();
    }

    private void restartPreview() {
        CameraController.LensCandidate lens = activeLens;
        TextureView view = activeView;
        Listener listener = activeListener;
        if (lens != null && view != null && listener != null && view.isAvailable()) {
            start(lens, view, listener);
        }
    }

    private static Size chooseSize(Size[] sizes, Size requested) {
        if (sizes == null || sizes.length == 0) return null;
        if (requested != null) {
            for (Size size : sizes) {
                if (size.equals(requested)) return size;
            }
        }

        double targetRatio = requested == null ? 16d / 9d
                : requested.getWidth() / (double) requested.getHeight();
        long targetArea = requested == null ? 1920L * 1080L
                : (long) requested.getWidth() * requested.getHeight();

        Size best = null;
        double bestRatioError = Double.MAX_VALUE;
        long bestAreaError = Long.MAX_VALUE;
        for (Size size : sizes) {
            if (size.getWidth() < 320 || size.getHeight() < 240) continue;
            double ratio = size.getWidth() / (double) size.getHeight();
            double ratioError = Math.abs(ratio - targetRatio);
            long area = (long) size.getWidth() * size.getHeight();
            long areaError = Math.abs(area - targetArea);

            // Preserve the selected framing ratio before optimizing resolution.
            if (ratioError < bestRatioError - 0.000001d
                    || (Math.abs(ratioError - bestRatioError) <= 0.000001d
                    && areaError < bestAreaError)) {
                best = size;
                bestRatioError = ratioError;
                bestAreaError = areaError;
            }
        }
        return best;
    }

    private void error(Listener listener, String message) {
        main.post(() -> {
            if (!closed && listener != null) listener.onError(message);
        });
    }

    private void releaseCamera() {
        previewRequest = null;
        activeArray = null;
        maxAfRegions = 0;
        maxAeRegions = 0;
        if (session != null) {
            try { session.stopRepeating(); } catch (Exception ignored) {}
            session.close();
            session = null;
        }
        if (device != null) {
            device.close();
            device = null;
        }
        if (surface != null) {
            surface.release();
            surface = null;
        }
    }

    @Override public void close() {
        closed = true;
        generation++;
        worker.post(this::releaseCamera);
        thread.quitSafely();
    }
}
