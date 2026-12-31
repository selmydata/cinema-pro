package com.selmydata.cinemapro;

import android.graphics.Rect;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.ColorSpaceTransform;
import android.hardware.camera2.params.RggbChannelVector;
import android.hardware.camera2.params.TonemapCurve;
import android.os.Build;
import android.util.Rational;
import android.util.Range;

/** Immutable snapshot of the Camera2 parameters currently applied to the viewfinder. */
final class CameraParameters {
    private static final ColorSpaceTransform IDENTITY_COLOR_TRANSFORM =
            new ColorSpaceTransform(new Rational[]{
                    new Rational(1, 1), new Rational(0, 1), new Rational(0, 1),
                    new Rational(0, 1), new Rational(1, 1), new Rational(0, 1),
                    new Rational(0, 1), new Rational(0, 1), new Rational(1, 1)
            });

    final int awbMode;
    final boolean awbLock;
    final boolean awbLockSupported;
    final int tonemapMode;
    final int afMode;
    final Integer exposureCompensation;
    final Integer manualIso;
    final Long manualExposureNs;
    final Float manualFocusDiopters;
    final Float aperture;
    final Range<Integer> targetFpsRange;
    final boolean videoStabilization;
    final RggbChannelVector whiteBalanceGains;
    final float zoomRatio;
    final Rect activeArray;

    CameraParameters(int awbMode, boolean awbLock, boolean awbLockSupported,
            int tonemapMode, int afMode,
            Integer exposureCompensation, Integer manualIso, Long manualExposureNs,
            Float manualFocusDiopters, Float aperture, Range<Integer> targetFpsRange,
            boolean videoStabilization, RggbChannelVector whiteBalanceGains,
            float zoomRatio, Rect activeArray) {
        this.awbMode = awbMode;
        this.awbLock = awbLock;
        this.awbLockSupported = awbLockSupported;
        this.tonemapMode = tonemapMode;
        this.afMode = afMode;
        this.exposureCompensation = exposureCompensation;
        this.manualIso = manualIso;
        this.manualExposureNs = manualExposureNs;
        this.manualFocusDiopters = manualFocusDiopters;
        this.aperture = aperture;
        this.targetFpsRange = targetFpsRange;
        this.videoStabilization = videoStabilization;
        this.whiteBalanceGains = whiteBalanceGains;
        this.zoomRatio = Math.max(0.1f, zoomRatio);
        this.activeArray = activeArray == null ? null : new Rect(activeArray);
    }

    void applyTo(CaptureRequest.Builder builder) {
        builder.set(CaptureRequest.CONTROL_MODE, CaptureRequest.CONTROL_MODE_AUTO);

        if (whiteBalanceGains != null) {
            builder.set(CaptureRequest.CONTROL_AWB_MODE, CaptureRequest.CONTROL_AWB_MODE_OFF);
            builder.set(CaptureRequest.COLOR_CORRECTION_MODE,
                    CaptureRequest.COLOR_CORRECTION_MODE_TRANSFORM_MATRIX);
            builder.set(CaptureRequest.COLOR_CORRECTION_TRANSFORM, IDENTITY_COLOR_TRANSFORM);
            builder.set(CaptureRequest.COLOR_CORRECTION_GAINS, whiteBalanceGains);
        } else {
            builder.set(CaptureRequest.CONTROL_AWB_MODE, awbMode);
            if (awbLockSupported) {
                builder.set(CaptureRequest.CONTROL_AWB_LOCK, awbLock);
            }
            builder.set(CaptureRequest.COLOR_CORRECTION_MODE,
                    CaptureRequest.COLOR_CORRECTION_MODE_FAST);
            builder.set(CaptureRequest.COLOR_CORRECTION_TRANSFORM, null);
            builder.set(CaptureRequest.COLOR_CORRECTION_GAINS, null);
        }

        builder.set(CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE,
                videoStabilization ? CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE_ON
                        : CaptureRequest.CONTROL_VIDEO_STABILIZATION_MODE_OFF);
        builder.set(CaptureRequest.CONTROL_AF_MODE, afMode);
        builder.set(CaptureRequest.TONEMAP_MODE, tonemapMode);
        if (tonemapMode == CaptureRequest.TONEMAP_MODE_PRESET_CURVE) {
            builder.set(CaptureRequest.TONEMAP_PRESET_CURVE,
                    CaptureRequest.TONEMAP_PRESET_CURVE_REC709);
            builder.set(CaptureRequest.TONEMAP_CURVE, null);
        } else if (tonemapMode == CaptureRequest.TONEMAP_MODE_CONTRAST_CURVE) {
            builder.set(CaptureRequest.TONEMAP_PRESET_CURVE, null);
            builder.set(CaptureRequest.TONEMAP_CURVE, createContrastCurve());
        } else {
            builder.set(CaptureRequest.TONEMAP_PRESET_CURVE, null);
            builder.set(CaptureRequest.TONEMAP_CURVE, null);
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            builder.set(CaptureRequest.CONTROL_ZOOM_RATIO, zoomRatio);
            builder.set(CaptureRequest.SCALER_CROP_REGION, null);
        } else {
            builder.set(CaptureRequest.SCALER_CROP_REGION, cropRegion(activeArray, zoomRatio));
        }

        if (manualIso != null && manualExposureNs != null) {
            builder.set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_OFF);
            builder.set(CaptureRequest.SENSOR_SENSITIVITY, manualIso);
            builder.set(CaptureRequest.SENSOR_EXPOSURE_TIME, manualExposureNs);
            builder.set(CaptureRequest.SENSOR_FRAME_DURATION,
                    frameDurationNs(manualExposureNs, targetFpsRange));
            builder.set(CaptureRequest.CONTROL_AE_EXPOSURE_COMPENSATION, null);
            builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, null);
        } else {
            builder.set(CaptureRequest.CONTROL_AE_MODE, CaptureRequest.CONTROL_AE_MODE_ON);
            builder.set(CaptureRequest.SENSOR_SENSITIVITY, null);
            builder.set(CaptureRequest.SENSOR_EXPOSURE_TIME, null);
            builder.set(CaptureRequest.SENSOR_FRAME_DURATION, null);
            builder.set(CaptureRequest.CONTROL_AE_EXPOSURE_COMPENSATION, exposureCompensation);
            builder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, targetFpsRange);
        }

        builder.set(CaptureRequest.LENS_FOCUS_DISTANCE,
                manualFocusDiopters != null && afMode == CaptureRequest.CONTROL_AF_MODE_OFF
                        ? manualFocusDiopters : null);
        builder.set(CaptureRequest.LENS_APERTURE, aperture);
    }

    private static TonemapCurve createContrastCurve() {
        float[] channel = {
                0f, 0f,
                0.25f, 0.16f,
                0.75f, 0.84f,
                1f, 1f
        };
        return new TonemapCurve(channel, channel, channel);
    }

    /**
     * Approximate RGGB white-balance gains relative to a neutral 5600K reference.
     * Positive tint moves toward magenta by raising red and blue together;
     * negative tint moves toward green. The minimum gain is normalized to 1,
     * matching Camera2 RggbChannelVector's supported lower bound.
     */
    static float[] whiteBalanceGainsForKelvin(int kelvin, int tint) {
        float[] reference = approximateTemperatureRgb(5600);
        float[] target = approximateTemperatureRgb(Math.max(2000, Math.min(10000, kelvin)));

        float red = reference[0] / target[0];
        float green = reference[1] / target[1];
        float blue = reference[2] / target[2];

        int boundedTint = Math.max(-100, Math.min(100, tint));
        float tintScale = (float) Math.pow(2.0, boundedTint / 200.0);
        red *= tintScale;
        blue *= tintScale;

        float minimum = Math.min(red, Math.min(green, blue));
        if (!Float.isFinite(minimum) || minimum <= 0f) {
            return new float[]{1f, 1f, 1f};
        }
        red /= minimum;
        green /= minimum;
        blue /= minimum;
        return new float[]{
                clampCameraGain(red),
                clampCameraGain(green),
                clampCameraGain(blue)
        };
    }

    private static float[] approximateTemperatureRgb(int kelvin) {
        double temperature = Math.max(20, Math.min(100, kelvin / 100.0));
        double red;
        double green;
        double blue;
        if (temperature <= 66.0) {
            red = 255.0;
            green = 99.4708025861 * Math.log(temperature) - 161.1195681661;
            blue = temperature <= 19.0 ? 1.0
                    : 138.5177312231 * Math.log(temperature - 10.0) - 305.0447927307;
        } else {
            red = 329.698727446 * Math.pow(temperature - 60.0, -0.1332047592);
            green = 288.1221695283 * Math.pow(temperature - 60.0, -0.0755148492);
            blue = 255.0;
        }
        return new float[]{
                clampRgb(red),
                clampRgb(green),
                clampRgb(blue)
        };
    }

    private static float clampRgb(double value) {
        if (!Double.isFinite(value)) return 1f;
        return (float) Math.max(1.0, Math.min(255.0, value));
    }

    private static float clampCameraGain(float value) {
        if (!Float.isFinite(value)) return 1f;
        return Math.max(1f, Math.min(8f, value));
    }

    static long frameDurationNs(long exposureTimeNs, Range<Integer> fpsRange) {
        return frameDurationNs(exposureTimeNs,
                fpsRange == null ? 30 : fpsRange.getUpper());
    }

    static long frameDurationNs(long exposureTimeNs, int framesPerSecond) {
        int fps = Math.max(1, framesPerSecond);
        long framePeriodNs = (1_000_000_000L + fps - 1L) / fps;
        return Math.max(Math.max(1L, exposureTimeNs), framePeriodNs);
    }

    private static Rect cropRegion(Rect activeArray, float zoomRatio) {
        if (activeArray == null || activeArray.width() <= 0 || activeArray.height() <= 0) {
            return null;
        }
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
}
