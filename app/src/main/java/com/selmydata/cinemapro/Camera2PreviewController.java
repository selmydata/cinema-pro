package com.selmydata.cinemapro;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.TotalCaptureResult;
import android.hardware.camera2.params.RggbChannelVector;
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
        void onPreviewSizeResolved(Size actualSize, int sensorOrientation, boolean frontFacing);
        void onStarted();
        void onError(String message);
    }

    interface ExposureListener {
        void onExposureResult(long exposureTimeNs, int sensitivity);
    }

    private final CameraManager manager;
    private final Handler main = new Handler(android.os.Looper.getMainLooper());
    private final HandlerThread thread = new HandlerThread("CinemaPro-Camera2Preview");
    private final Handler worker;

    private CameraDevice device;
    private CameraCaptureSession session;
    private CaptureRequest.Builder previewRequest;
    private Surface surface;
    private volatile Rect activeArray;
    private int maxAfRegions;
    private int maxAeRegions;
    private volatile float zoomRatio = 1f;
    private volatile float minZoomRatio = 1f;
    private volatile float maxZoomRatio = 1f;
    private volatile int generation;
    private volatile boolean closed;

    private volatile CameraController.LensCandidate activeLens;
    private volatile TextureView activeView;
    private volatile Listener activeListener;
    private volatile Size requestedPreviewSize;
    private volatile Size highSpeedPreviewSize;

    private volatile int awbMode = CaptureRequest.CONTROL_AWB_MODE_AUTO;
    private volatile boolean awbLock;
    private volatile boolean awbLockAvailable;
    private volatile int tonemapMode = CaptureRequest.TONEMAP_MODE_FAST;
    private volatile int afMode = CaptureRequest.CONTROL_AF_MODE_CONTINUOUS_VIDEO;
    private volatile Integer exposureCompensation = 0;
    private volatile Integer manualIso;
    private volatile Long manualExposureNs;
    private volatile Float manualFocusDiopters;
    private volatile Float aperture;
    private volatile Range<Integer> targetFpsRange;
    private volatile boolean videoStabilization;
    private volatile RggbChannelVector whiteBalanceGains;
    private volatile ExposureListener exposureListener;
    private final CameraCaptureSession.CaptureCallback previewCaptureCallback =
            new CameraCaptureSession.CaptureCallback() {
                @Override public void onCaptureCompleted(CameraCaptureSession session,
                        CaptureRequest request, TotalCaptureResult result) {
                    Long exposure = result.get(CaptureResult.SENSOR_EXPOSURE_TIME);
                    Integer sensitivity = result.get(CaptureResult.SENSOR_SENSITIVITY);
                    ExposureListener listener = exposureListener;
                    if (listener != null && exposure != null && sensitivity != null) {
                        main.post(() -> {
                            ExposureListener current = exposureListener;
                            if (current != null) current.onExposureResult(exposure, sensitivity);
                        });
                    }
                }
            };

    Camera2PreviewController(Context context) {
        manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        thread.start();
        worker = new Handler(thread.getLooper());
    }

    void resetForLens(int whiteBalanceMode, int autofocusMode,
                       Range<Integer> defaultFpsRange, Size defaultPreviewSize) {
        awbMode = whiteBalanceMode;
        awbLock = false;
        awbLockAvailable = false;
        afMode = autofocusMode;
        tonemapMode = CaptureRequest.TONEMAP_MODE_FAST;
        exposureCompensation = 0;
        manualIso = null;
        manualExposureNs = null;
        manualFocusDiopters = null;
        aperture = null;
        whiteBalanceGains = null;
        videoStabilization = false;
        targetFpsRange = defaultFpsRange;
        requestedPreviewSize = defaultPreviewSize;
        highSpeedPreviewSize = null;
        zoomRatio = 1f;
        minZoomRatio = 1f;
        maxZoomRatio = 1f;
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
                awbLockAvailable = Boolean.TRUE.equals(
                        c.get(CameraCharacteristics.CONTROL_AWB_LOCK_AVAILABLE));
                minZoomRatio = 1f;
                Float maxDigitalZoom = c.get(
                        CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM);
                maxZoomRatio = maxDigitalZoom == null ? 1f : maxDigitalZoom;
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                    Range<Float> zoomRange = c.get(CameraCharacteristics.CONTROL_ZOOM_RATIO_RANGE);
                    if (zoomRange != null) {
                        minZoomRatio = Math.max(0.1f, zoomRange.getLower());
                        maxZoomRatio = Math.max(minZoomRatio, zoomRange.getUpper());
                    }
                }
                zoomRatio = Math.max(minZoomRatio, Math.min(maxZoomRatio, zoomRatio));
                Integer sensorOrientationValue = c.get(CameraCharacteristics.SENSOR_ORIENTATION);
                int sensorOrientation = sensorOrientationValue == null
                        ? 0 : sensorOrientationValue;
                Integer facing = c.get(CameraCharacteristics.LENS_FACING);
                boolean frontFacing = facing != null
                        && facing == CameraCharacteristics.LENS_FACING_FRONT;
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
                        listener.onPreviewSizeResolved(size, sensorOrientation, frontFacing);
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
                        if (closed || request != generation) return;
                        releaseCamera();
                        error(listener, "Camera disconnected");
                    }
                    @Override public void onError(CameraDevice camera, int code) {
                        camera.close();
                        if (device == camera) device = null;
                        if (closed || request != generation) return;
                        releaseCamera();
                        error(listener, "Camera open error " + code);
                    }
                }, worker);
            } catch (CameraAccessException | SecurityException | IllegalArgumentException
                     | IllegalStateException e) {
                if (!closed && request == generation) {
                    releaseCamera();
                    error(listener, "Preview open failed: " + e.getMessage());
                }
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
                                previewCaptureCallback, worker);
                    } else {
                        configured.setRepeatingRequest(previewRequest.build(),
                                previewCaptureCallback, worker);
                    }
                    main.post(() -> {
                        if (!closed && request == generation) listener.onStarted();
                    });
                } catch (CameraAccessException | IllegalStateException | IllegalArgumentException e) {
                    releaseCamera();
                    error(listener, "Preview request failed: " + e.getMessage());
                }
            }

            @Override public void onConfigureFailed(CameraCaptureSession failed) {
                failed.close();
                if (closed || request != generation) return;
                releaseCamera();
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

    CameraParameters snapshotParameters() {
        return new CameraParameters(awbMode, awbLock, awbLockAvailable,
                tonemapMode, afMode,
                exposureCompensation, manualIso, manualExposureNs,
                manualFocusDiopters, aperture, targetFpsRange,
                videoStabilization, whiteBalanceGains, zoomRatio, activeArray);
    }

    void restoreParameters(CameraParameters parameters, Size previewSize, Size highSpeedSize) {
        restoreParameters(parameters, previewSize, highSpeedSize, null, false);
    }

    void restoreParameters(CameraParameters parameters, Size previewSize, Size highSpeedSize,
                           Range<Integer> fpsRangeOverride, boolean restart) {
        if (parameters == null) return;
        awbMode = parameters.awbMode;
        awbLock = parameters.awbLock;
        awbLockAvailable = parameters.awbLockSupported;
        tonemapMode = parameters.tonemapMode;
        afMode = parameters.afMode;
        exposureCompensation = parameters.exposureCompensation;
        manualIso = parameters.manualIso;
        manualExposureNs = parameters.manualExposureNs;
        manualFocusDiopters = parameters.manualFocusDiopters;
        aperture = parameters.aperture;
        targetFpsRange = fpsRangeOverride == null
                ? parameters.targetFpsRange : fpsRangeOverride;
        videoStabilization = parameters.videoStabilization;
        whiteBalanceGains = parameters.whiteBalanceGains;
        zoomRatio = parameters.zoomRatio;
        requestedPreviewSize = highSpeedSize == null ? previewSize : highSpeedSize;
        highSpeedPreviewSize = highSpeedSize;
        activeArray = parameters.activeArray == null ? null : new Rect(parameters.activeArray);
        if (restart) restartPreview(); else updateRepeatingRequest();
    }

    private void applyRequestValues(CaptureRequest.Builder builder) {
        if (session instanceof CameraConstrainedHighSpeedCaptureSession) {
            // Constrained high-speed requests support only a restricted key set.
            // Keep setting changes valid instead of applying manual sensor/WB/AF keys.
            builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);
            builder.set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_ON);
            if (targetFpsRange != null) {
                builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, targetFpsRange);
            }
            builder.set(CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE,
                    videoStabilization ? CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE_ON
                            : CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE_OFF);
            builder.set(CaptureRequest.SCALER_CROP_REGION, currentCropRegion());
            return;
        }
        snapshotParameters().applyTo(builder);
    }

    private void applyRepeatingRequest(CaptureRequest request) throws CameraAccessException {
        if (session instanceof CameraConstrainedHighSpeedCaptureSession) {
            CameraConstrainedHighSpeedCaptureSession highSpeed =
                    (CameraConstrainedHighSpeedCaptureSession) session;
            highSpeed.setRepeatingBurst(
                    highSpeed.createHighSpeedRequestList(request), previewCaptureCallback, worker);
        } else {
            session.setRepeatingRequest(request, previewCaptureCallback, worker);
        }
    }

    private void updateRepeatingRequest() {
        worker.post(() -> {
            if (closed || session == null || previewRequest == null) return;
            try {
                applyRequestValues(previewRequest);
                applyRepeatingRequest(previewRequest.build());
            } catch (CameraAccessException | IllegalStateException | IllegalArgumentException e) {
                Listener listener = activeListener;
                if (listener != null) error(listener, "Camera2 rejected setting: " + e.getMessage());
            }
        });
    }

    void setZoomRatio(float ratio) {
        zoomRatio = Math.max(minZoomRatio, Math.min(maxZoomRatio, ratio));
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

    private static Rect centerCropToAspect(Rect source, float targetAspect) {
        if (source == null || source.width() <= 0 || source.height() <= 0
                || targetAspect <= 0f) return source;
        float sourceAspect = source.width() / (float) source.height();
        if (sourceAspect > targetAspect) {
            int croppedWidth = Math.max(2, Math.round(source.height() * targetAspect));
            int left = source.centerX() - croppedWidth / 2;
            return new Rect(left, source.top, left + croppedWidth, source.bottom);
        }
        if (sourceAspect < targetAspect) {
            int croppedHeight = Math.max(2, Math.round(source.width() / targetAspect));
            int top = source.centerY() - croppedHeight / 2;
            return new Rect(source.left, top, source.right, top + croppedHeight);
        }
        return new Rect(source);
    }

    void setExposureListener(ExposureListener listener) {
        exposureListener = listener;
    }

    void setWhiteBalanceMode(int mode) {
        awbMode = mode;
        whiteBalanceGains = null;
        if (mode != CaptureRequest.CONTROL_AWB_MODE_AUTO) awbLock = false;
        updateRepeatingRequest();
    }

    void setAwbLock(boolean enabled) {
        awbLock = enabled
                && awbMode == CaptureRequest.CONTROL_AWB_MODE_AUTO
                && whiteBalanceGains == null;
        updateRepeatingRequest();
    }

    void setCustomWhiteBalance(int kelvin, int tint) {
        float[] rgb = approximateWhiteBalanceRgb(Math.max(2000, Math.min(10000, kelvin)));
        float[] gains = CameraParameters.normalizeWhiteBalanceGains(
                rgb[0], rgb[1], rgb[2], tint);
        whiteBalanceGains = new RggbChannelVector(gains[0], gains[1], gains[1], gains[2]);
        awbMode = CaptureRequest.CONTROL_AWB_MODE_OFF;
        awbLock = false;
        updateRepeatingRequest();
    }

    private static float[] approximateWhiteBalanceRgb(int kelvin) {
        double temperature = kelvin / 100.0;
        double red;
        double green;
        double blue;
        if (temperature <= 66.0) {
            red = 255.0;
            green = 99.4708025861 * Math.log(temperature) - 161.1195681661;
            blue = temperature <= 19.0 ? 0.0
                    : 138.5177312231 * Math.log(temperature - 10.0) - 305.0447927307;
        } else {
            red = 329.698727446 * Math.pow(temperature - 60.0, -0.1332047592);
            green = 288.1221695283 * Math.pow(temperature - 60.0, -0.0755148492);
            blue = 255.0;
        }
        return new float[]{
                (float) Math.max(1.0, Math.min(255.0, red)),
                (float) Math.max(1.0, Math.min(255.0, green)),
                (float) Math.max(1.0, Math.min(255.0, blue))
        };
    }

    void setVideoStabilization(boolean enabled) {
        videoStabilization = enabled;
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
            if (closed || session == null
                    || session instanceof CameraConstrainedHighSpeedCaptureSession
                    || device == null || previewRequest == null
                    || activeArray == null || maxAfRegions <= 0
                    || viewWidth <= 0 || viewHeight <= 0) return;
            Rect visibleSensorRegion = currentCropRegion();
            if (visibleSensorRegion == null) return;
            visibleSensorRegion = centerCropToAspect(visibleSensorRegion,
                    viewWidth / (float) viewHeight);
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
                        applyRepeatingRequest(previewRequest.build());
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
                applyRepeatingRequest(previewRequest.build());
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

    static Size chooseSize(Size[] sizes, Size requested) {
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
