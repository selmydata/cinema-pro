package com.selmydata.cinemapro;

import android.content.Context;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaCodec;
import android.media.MediaRecorder;
import android.util.Size;
import android.util.SizeF;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Production camera inventory and metadata access.
 *
 * Some HALs omit valid numeric camera IDs from getCameraIdList() while still
 * answering getCameraCharacteristics() for those IDs. Discovery therefore
 * starts with the framework list, then checks every unlisted ID from 0 to 15
 * for an encoder-compatible video stream configuration.
 *
 * This class never opens a camera or starts a preview to discover lenses.
 */
public final class CameraController {
    private static final int LAST_FALLBACK_CAMERA_ID = 15;

    public static final class LensCandidate {
        public final String id;
        public final String parentId;
        public final boolean physical;
        public final int width;
        public final int height;
        public final int facing;
        public final int hardwareLevel;
        public final float focalLengthMm;
        public final int equivalentFocalLengthMm;
        public final float sensorWidthMm;
        public final float sensorHeightMm;
        public final float minimumFocusDistance;
        public final float maxDigitalZoom;

        LensCandidate(String id, Size size, CameraCharacteristics characteristics) {
            this.id = id;
            this.parentId = id;
            this.physical = false;
            this.width = size == null ? 0 : size.getWidth();
            this.height = size == null ? 0 : size.getHeight();

            Integer cameraFacing = characteristics.get(CameraCharacteristics.LENS_FACING);
            Integer cameraLevel = characteristics.get(
                    CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL);
            this.facing = cameraFacing == null ? -1 : cameraFacing;
            this.hardwareLevel = cameraLevel == null ? -1 : cameraLevel;

            float[] focalLengths = characteristics.get(
                    CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS);
            this.focalLengthMm = focalLengths == null || focalLengths.length == 0
                    ? 0f : focalLengths[0];

            SizeF physicalSize = characteristics.get(
                    CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE);
            this.sensorWidthMm = physicalSize == null ? 0f : physicalSize.getWidth();
            this.sensorHeightMm = physicalSize == null ? 0f : physicalSize.getHeight();

            float sensorDiagonal = (float) Math.hypot(sensorWidthMm, sensorHeightMm);
            this.equivalentFocalLengthMm = focalLengthMm > 0f && sensorDiagonal > 0f
                    ? Math.round(focalLengthMm * 43.2666f / sensorDiagonal) : 0;

            Float minimumFocus = characteristics.get(
                    CameraCharacteristics.LENS_INFO_MINIMUM_FOCUS_DISTANCE);
            Float zoom = characteristics.get(
                    CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM);
            this.minimumFocusDistance = minimumFocus == null ? 0f : minimumFocus;
            this.maxDigitalZoom = zoom == null ? 1f : Math.max(1f, zoom);
        }

        public String displayLabel() {
            if (equivalentFocalLengthMm > 0) return equivalentFocalLengthMm + "mm";
            if (facing == CameraCharacteristics.LENS_FACING_BACK) return "Main";
            if (facing == CameraCharacteristics.LENS_FACING_FRONT) return "Front";
            if (facing == CameraCharacteristics.LENS_FACING_EXTERNAL) return "External";
            return "Camera";
        }

        public String facingLabel() {
            if (facing == CameraCharacteristics.LENS_FACING_BACK) return "Back";
            if (facing == CameraCharacteristics.LENS_FACING_FRONT) return "Front";
            if (facing == CameraCharacteristics.LENS_FACING_EXTERNAL) return "External";
            return "Unknown";
        }

        public String hardwareLevelLabel() {
            switch (hardwareLevel) {
                case CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LEGACY:
                    return "LEGACY";
                case CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_LIMITED:
                    return "LIMITED";
                case CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_FULL:
                    return "FULL";
                case CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_3:
                    return "LEVEL_3";
                case CameraCharacteristics.INFO_SUPPORTED_HARDWARE_LEVEL_EXTERNAL:
                    return "EXTERNAL";
                default:
                    return "Unknown";
            }
        }

        String routeLabel() {
            return "standalone";
        }
    }

    private final CameraManager cameraManager;

    public CameraController(Context context) {
        Context appContext = context.getApplicationContext();
        cameraManager = (CameraManager) appContext.getSystemService(Context.CAMERA_SERVICE);
    }

    /**
     * Returns framework-listed IDs, followed by any additional IDs from 0..15
     * for which Camera2 exposes usable video output metadata.
     */
    public List<String> getAvailableLensIds() {
        if (cameraManager == null) return Collections.emptyList();
        Set<String> available = new LinkedHashSet<>();

        try {
            Collections.addAll(available, cameraManager.getCameraIdList());
        } catch (CameraAccessException | SecurityException | IllegalStateException e) {
            // Keep scanning the bounded fallback range. Each ID is checked
            // independently and failures are treated as unavailable.
        }

        for (int candidate = 0; candidate <= LAST_FALLBACK_CAMERA_ID; candidate++) {
            String id = Integer.toString(candidate);
            if (!available.contains(id) && canDescribeCamera(id)) {
                available.add(id);
            }
        }

        return Collections.unmodifiableList(new ArrayList<>(available));
    }

    /**
     * Lightweight metadata-only validation for an ID omitted by
     * getCameraIdList(). No openCamera(), capture session, or first-frame test.
     */
    boolean canDescribeCamera(String cameraId) {
        if (cameraId == null || cameraId.isEmpty() || cameraManager == null) {
            return false;
        }

        try {
            CameraCharacteristics characteristics =
                    cameraManager.getCameraCharacteristics(cameraId);
            if (characteristics == null) return false;

            StreamConfigurationMap streams = characteristics.get(
                    CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
            return hasUsableVideoSize(videoOutputSizes(streams));
        } catch (CameraAccessException | IllegalArgumentException
                 | SecurityException | IllegalStateException e) {
            return false;
        }
    }

    LensCandidate describeLens(String cameraId) throws CameraAccessException {
        CameraCharacteristics characteristics =
                cameraManager.getCameraCharacteristics(cameraId);
        StreamConfigurationMap streams = characteristics.get(
                CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
        Size[] sizes = videoOutputSizes(streams);
        return new LensCandidate(cameraId, chooseRepresentativeVideoSize(sizes),
                characteristics);
    }

    private static Size[] videoOutputSizes(StreamConfigurationMap streams) {
        if (streams == null) return null;
        Size[] sizes = streams.getOutputSizes(MediaRecorder.class);
        if (hasUsableVideoSize(sizes)) return sizes;
        return streams.getOutputSizes(MediaCodec.class);
    }

    private static boolean hasUsableVideoSize(Size[] sizes) {
        if (sizes == null) return false;
        for (Size size : sizes) {
            if (size != null && size.getWidth() > 0 && size.getHeight() > 0) {
                return true;
            }
        }
        return false;
    }

    private static Size chooseRepresentativeVideoSize(Size[] sizes) {
        if (sizes == null || sizes.length == 0) return null;
        List<Size> usable = new ArrayList<>();
        for (Size size : sizes) {
            if (size != null && size.getWidth() > 0 && size.getHeight() > 0) {
                usable.add(size);
            }
        }
        if (usable.isEmpty()) return sizes[0];
        usable.sort(Comparator.comparingLong(
                size -> Math.abs((long) size.getWidth() * size.getHeight() - 1920L * 1080L)));
        return usable.get(0);
    }
}
