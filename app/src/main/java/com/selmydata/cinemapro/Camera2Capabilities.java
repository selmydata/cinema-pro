package com.selmydata.cinemapro;

import android.content.Context;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaRecorder;
import android.util.Range;
import android.util.Size;
import android.os.Build;
import android.graphics.SurfaceTexture;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Immutable Camera2 capability snapshot for the currently selected Sony-style lens tile. */
final class Camera2Capabilities {
    static final class HighSpeedOption {
        final Size size;
        final Range<Integer> fpsRange;
        HighSpeedOption(Size size, Range<Integer> fpsRange) {
            this.size = size;
            this.fpsRange = fpsRange;
        }
        @Override public boolean equals(Object other) {
            if (!(other instanceof HighSpeedOption)) return false;
            HighSpeedOption option = (HighSpeedOption) other;
            return size.equals(option.size) && fpsRange.equals(option.fpsRange);
        }
        @Override public int hashCode() { return size.hashCode() * 31 + fpsRange.hashCode(); }
    }

    final String cameraId;
    final Range<Integer> sensitivityRange;
    final Range<Long> exposureTimeRange;
    final Range<Integer> exposureCompensationRange;
    final Range<Integer>[] fpsRanges;
    final int[] awbModes;
    final int[] afModes;
    final int[] tonemapModes;
    final List<HighSpeedOption> highSpeedOptions;
    final float[] apertures;
    final float minimumFocusDistance;
    final Size[] previewSizes;
    final Size[] videoSizes;
    final Map<Size, Long> videoMinFrameDurationsNs;
    final boolean manualSensor;
    final boolean manualPostProcessing;
    final boolean awbLockAvailable;
    final boolean opticalStabilization;
    final boolean videoStabilization;
    final float minZoomRatio;
    final float maxZoomRatio;

    private Camera2Capabilities(String cameraId,
            Range<Integer> sensitivityRange,
            Range<Long> exposureTimeRange,
            Range<Integer> exposureCompensationRange,
            Range<Integer>[] fpsRanges,
            int[] awbModes, int[] afModes, int[] tonemapModes,
            List<HighSpeedOption> highSpeedOptions, float[] apertures,
            float minimumFocusDistance, Size[] previewSizes, Size[] videoSizes,
            Map<Size, Long> videoMinFrameDurationsNs,
            boolean manualSensor, boolean manualPostProcessing,
            boolean awbLockAvailable, boolean opticalStabilization, boolean videoStabilization,
            float minZoomRatio, float maxZoomRatio) {
        this.cameraId = cameraId;
        this.sensitivityRange = sensitivityRange;
        this.exposureTimeRange = exposureTimeRange;
        this.exposureCompensationRange = exposureCompensationRange;
        this.fpsRanges = fpsRanges == null ? new Range[0] : fpsRanges.clone();
        this.awbModes = awbModes == null ? new int[0] : awbModes.clone();
        this.afModes = afModes == null ? new int[0] : afModes.clone();
        this.tonemapModes = tonemapModes == null ? new int[0] : tonemapModes.clone();
        this.highSpeedOptions = highSpeedOptions == null
                ? Collections.emptyList() : Collections.unmodifiableList(new ArrayList<>(highSpeedOptions));
        this.apertures = apertures == null ? new float[0] : apertures.clone();
        this.minimumFocusDistance = minimumFocusDistance;
        this.previewSizes = previewSizes == null ? new Size[0] : previewSizes.clone();
        this.videoSizes = videoSizes == null ? new Size[0] : videoSizes.clone();
        this.videoMinFrameDurationsNs = videoMinFrameDurationsNs == null
                ? Collections.emptyMap()
                : Collections.unmodifiableMap(new HashMap<>(videoMinFrameDurationsNs));
        this.manualSensor = manualSensor;
        this.manualPostProcessing = manualPostProcessing;
        this.awbLockAvailable = awbLockAvailable;
        this.opticalStabilization = opticalStabilization;
        this.videoStabilization = videoStabilization;
        this.minZoomRatio = minZoomRatio;
        this.maxZoomRatio = Math.max(minZoomRatio, maxZoomRatio);
    }

    static Camera2Capabilities inspect(Context context,
            CameraController.LensCandidate lens) throws CameraAccessException {
        CameraManager manager = (CameraManager) context.getSystemService(Context.CAMERA_SERVICE);
        CameraCharacteristics c = manager.getCameraCharacteristics(lens.parentId);
        StreamConfigurationMap map = c.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);

        int[] capabilities = c.get(CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES);
        boolean manualSensor = contains(capabilities,
                CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES_MANUAL_SENSOR);
        boolean manualPost = contains(capabilities,
                CameraCharacteristics.REQUEST_AVAILABLE_CAPABILITIES_MANUAL_POST_PROCESSING);

        int[] stabilization = c.get(CameraCharacteristics.LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION);
        int[] videoStab = c.get(CameraCharacteristics.CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES);

        Size[] sizes = map == null ? null : map.getOutputSizes(SurfaceTexture.class);
        Size[] recorderSizes = null;
        if (map != null) {
            try {
                recorderSizes = map.getOutputSizes(MediaRecorder.class);
            } catch (RuntimeException ignored) {
                // Unsupported MediaRecorder stream metadata falls back to preview sizes.
            }
        }
        Map<Size, Long> minFrameDurations = new HashMap<>();
        if (map != null && recorderSizes != null) {
            for (Size size : recorderSizes) {
                try {
                    long duration = map.getOutputMinFrameDuration(MediaRecorder.class, size);
                    if (duration > 0L) minFrameDurations.put(size, duration);
                } catch (IllegalArgumentException | UnsupportedOperationException ignored) {
                    // Some vendor stream maps omit duration metadata for individual formats.
                }
            }
        }
        List<HighSpeedOption> highSpeedOptions = new ArrayList<>();
        if (map != null && !lens.physical && Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            Size[] highSpeedSizes = map.getHighSpeedVideoSizes();
            if (highSpeedSizes != null) {
                for (Size highSpeedSize : highSpeedSizes) {
                    Range<Integer>[] ranges = map.getHighSpeedVideoFpsRangesFor(highSpeedSize);
                    if (ranges == null) continue;
                    for (Range<Integer> range : ranges) {
                        if (range.getUpper() > 30
                                && VideoEncoderCapabilities.supportsSizeAndRate(
                                        highSpeedSize, range.getUpper())) {
                            highSpeedOptions.add(new HighSpeedOption(highSpeedSize, range));
                        }
                    }
                }
            }
        }
        if (sizes != null) {
            Arrays.sort(sizes, Comparator.comparingLong(
                    s -> (long) s.getWidth() * s.getHeight()));
        }
        if (recorderSizes != null) {
            Arrays.sort(recorderSizes, Comparator.comparingLong(
                    s -> (long) s.getWidth() * s.getHeight()));
        }

        float minZoomRatio = 1f;
        float maxZoomRatio = valueOr(c.get(CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM), 1f);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            Range<Float> ratioRange = c.get(CameraCharacteristics.CONTROL_ZOOM_RATIO_RANGE);
            if (ratioRange != null) {
                minZoomRatio = ratioRange.getLower();
                maxZoomRatio = ratioRange.getUpper();
            }
        }

        return new Camera2Capabilities(lens.id,
                c.get(CameraCharacteristics.SENSOR_INFO_SENSITIVITY_RANGE),
                c.get(CameraCharacteristics.SENSOR_INFO_EXPOSURE_TIME_RANGE),
                c.get(CameraCharacteristics.CONTROL_AE_COMPENSATION_RANGE),
                c.get(CameraCharacteristics.CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES),
                c.get(CameraCharacteristics.CONTROL_AWB_AVAILABLE_MODES),
                c.get(CameraCharacteristics.CONTROL_AF_AVAILABLE_MODES),
                c.get(CameraCharacteristics.TONEMAP_AVAILABLE_TONE_MAP_MODES),
                highSpeedOptions,
                c.get(CameraCharacteristics.LENS_INFO_AVAILABLE_APERTURES),
                valueOr(c.get(CameraCharacteristics.LENS_INFO_MINIMUM_FOCUS_DISTANCE), 0f),
                sizes, recorderSizes, minFrameDurations, manualSensor, manualPost,
                Boolean.TRUE.equals(c.get(CameraCharacteristics.CONTROL_AWB_LOCK_AVAILABLE)),
                contains(stabilization, CameraCharacteristics.LENS_OPTICAL_STABILIZATION_MODE_ON),
                contains(videoStab, CameraCharacteristics.CONTROL_VIDEO_STABILIZATION_MODE_ON),
                minZoomRatio, maxZoomRatio);
    }

    boolean supportsAwbMode(int mode) { return contains(awbModes, mode); }
    boolean supportsAfMode(int mode) { return contains(afModes, mode); }
    boolean supportsTonemapMode(int mode) { return contains(tonemapModes, mode); }
    boolean supportsAperture() { return manualSensor && apertures.length > 1; }
    boolean supportsManualFocus() {
        return minimumFocusDistance > 0f && supportsAfMode(
                android.hardware.camera2.CaptureRequest.CONTROL_AF_MODE_OFF);
    }
    boolean supportsManualExposure() {
        return manualSensor && sensitivityRange != null && exposureTimeRange != null;
    }
    boolean supportsExposureCompensation() {
        return exposureCompensationRange != null
                && exposureCompensationRange.getLower() != exposureCompensationRange.getUpper();
    }

    List<Range<Integer>> normalFpsRanges() {
        List<Range<Integer>> result = new ArrayList<>();
        for (Range<Integer> r : fpsRanges) {
            if (r.getUpper() <= 60) result.add(r);
        }
        result.sort(Comparator.comparingInt(r -> r.getUpper()));
        return Collections.unmodifiableList(result);
    }

    List<Size> usefulPreviewSizes() {
        List<Size> result = new ArrayList<>();
        for (Size size : previewSizes) {
            if (size.getWidth() >= 640 && size.getHeight() >= 360) result.add(size);
        }
        result.sort((a, b) -> Long.compare(
                (long) a.getWidth() * a.getHeight(),
                (long) b.getWidth() * b.getHeight()));
        return Collections.unmodifiableList(result);
    }

    /**
     * Resolutions offered by the recorder rather than preview-only surfaces.
     * Preview sizes remain a fallback only when the HAL exposes no MediaRecorder
     * stream list at all.
     */
    List<Size> usefulVideoSizes() {
        List<Size> result = new ArrayList<>();
        if (videoSizes.length == 0) {
            result.addAll(usefulPreviewSizes());
        } else {
            for (Size size : videoSizes) {
                if (size.getWidth() < 640 || size.getHeight() < 360) continue;
                if (VideoEncoderCapabilities.supportsSize(size)) result.add(size);
            }
        }
        result.sort((a, b) -> Long.compare(
                (long) a.getWidth() * a.getHeight(),
                (long) b.getWidth() * b.getHeight()));
        return Collections.unmodifiableList(result);
    }

    /**
     * Filters normal project-FPS ranges for the selected recorder output size.
     * The camera stream duration and the active AVC encoder must both sustain
     * the upper end of the advertised AE target range.
     */
    List<Range<Integer>> supportedFpsRangesFor(Size size) {
        List<Range<Integer>> base = normalFpsRanges();
        if (size == null) return base;
        Long minimumDuration = videoMinFrameDurationsNs.get(size);
        long durationLimit = minimumDuration != null && minimumDuration > 0L
                ? 1_000_000_000L / minimumDuration : Long.MAX_VALUE;
        List<Range<Integer>> supported = new ArrayList<>();
        for (Range<Integer> range : base) {
            int upper = range.getUpper();
            if (upper <= durationLimit
                    && VideoEncoderCapabilities.supportsSizeAndRate(size, upper)) {
                supported.add(range);
            }
        }
        return Collections.unmodifiableList(supported);
    }

    private static boolean contains(int[] values, int target) {
        if (values == null) return false;
        for (int value : values) if (value == target) return true;
        return false;
    }

    private static float valueOr(Float value, float fallback) {
        return value == null ? fallback : value;
    }
}
