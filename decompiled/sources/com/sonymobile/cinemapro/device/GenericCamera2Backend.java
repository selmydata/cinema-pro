package com.sonymobile.cinemapro.device;

import android.content.Context;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaRecorder;
import android.util.SizeF;
import android.view.SurfaceHolder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Camera2-only device discovery and metadata helpers.
 *
 * The original Cinema Pro code selected camera IDs by matching Sony product
 * codenames and sensor names. This adapter instead discovers available camera
 * IDs and uses public Camera2 characteristics, so no Sony device library or
 * vendor sensor database is required for the basic camera pipeline.
 */
public final class GenericCamera2Backend {
    private static final float FULL_FRAME_DIAGONAL_MM = 43.266615f;

    private GenericCamera2Backend() {
    }

    private static final class Candidate {
        final String id;
        final double equivalentFocalLength;

        Candidate(String id, CameraCharacteristics characteristics) {
            this.id = id;
            this.equivalentFocalLength = getMinimumEquivalentFocalLength(characteristics);
        }
    }

    /**
     * Discovers usable built-in cameras. Rear-facing cameras are assigned in
     * wide-to-tele order to PHYSICAL_1..3. A front camera is only used as a
     * fallback when no rear camera is exposed. External USB cameras remain
     * available through the legacy EXTERNAL slot.
     */
    public static Map<CameraInfo.CameraId, String> discoverCameraIds(CameraManager manager) {
        LinkedHashMap<CameraInfo.CameraId, String> result = new LinkedHashMap<>();
        if (manager == null) {
            return result;
        }

        List<Candidate> rear = new ArrayList<>();
        List<Candidate> front = new ArrayList<>();
        List<Candidate> external = new ArrayList<>();

        try {
            String[] ids = manager.getCameraIdList();
            if (ids == null) {
                return result;
            }
            for (String id : ids) {
                if (id == null) {
                    continue;
                }
                try {
                    CameraCharacteristics characteristics = manager.getCameraCharacteristics(id);
                    Integer facing = characteristics.get(CameraCharacteristics.LENS_FACING);
                    if (facing == null || !hasPreviewOutput(characteristics)) {
                        continue;
                    }
                    Candidate candidate = new Candidate(id, characteristics);
                    if (facing == CameraCharacteristics.LENS_FACING_BACK) {
                        rear.add(candidate);
                    } else if (facing == CameraCharacteristics.LENS_FACING_FRONT) {
                        front.add(candidate);
                    } else if (facing == CameraCharacteristics.LENS_FACING_EXTERNAL) {
                        external.add(candidate);
                    }
                } catch (CameraAccessException | RuntimeException ignored) {
                    // One unavailable or malformed camera must not block the
                    // remaining cameras from being enumerated.
                }
            }
        } catch (CameraAccessException | RuntimeException ignored) {
            return result;
        }

        sortCandidates(rear);
        sortCandidates(front);
        sortCandidates(external);

        List<Candidate> primary = rear.isEmpty() ? front : rear;
        CameraInfo.CameraId[] slots = {
            CameraInfo.CameraId.PHYSICAL_1,
            CameraInfo.CameraId.PHYSICAL_2,
            CameraInfo.CameraId.PHYSICAL_3
        };
        for (int i = 0; i < primary.size() && i < slots.length; i++) {
            result.put(slots[i], primary.get(i).id);
        }
        if (!external.isEmpty()) {
            result.put(CameraInfo.CameraId.EXTERNAL, external.get(0).id);
        }
        return result;
    }

    private static boolean hasPreviewOutput(CameraCharacteristics characteristics) {
        StreamConfigurationMap streams = characteristics.get(
            CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
        if (streams == null) {
            return false;
        }
        try {
            android.util.Size[] preview = streams.getOutputSizes(SurfaceHolder.class);
            if (preview != null && preview.length > 0) {
                return true;
            }
            android.util.Size[] video = streams.getOutputSizes(MediaRecorder.class);
            return video != null && video.length > 0;
        } catch (RuntimeException ignored) {
            return false;
        }
    }

    private static void sortCandidates(List<Candidate> candidates) {
        Collections.sort(candidates, new Comparator<Candidate>() {
            @Override
            public int compare(Candidate left, Candidate right) {
                int focalOrder = Double.compare(
                    left.equivalentFocalLength, right.equivalentFocalLength);
                return focalOrder != 0 ? focalOrder : left.id.compareTo(right.id);
            }
        });
    }

    private static double getMinimumEquivalentFocalLength(
            CameraCharacteristics characteristics) {
        float[] focalLengths = characteristics.get(
            CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS);
        SizeF physicalSize = characteristics.get(
            CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE);
        if (focalLengths == null || focalLengths.length == 0
                || physicalSize == null
                || physicalSize.getWidth() <= 0.0f
                || physicalSize.getHeight() <= 0.0f) {
            return Double.MAX_VALUE;
        }

        double diagonal = Math.hypot(
            physicalSize.getWidth(), physicalSize.getHeight());
        double minimum = Double.MAX_VALUE;
        for (float focalLength : focalLengths) {
            if (focalLength > 0.0f) {
                double equivalent = focalLength * FULL_FRAME_DIAGONAL_MM / diagonal;
                minimum = Math.min(minimum, equivalent);
            }
        }
        return minimum;
    }

    /**
     * Returns a 35 mm-equivalent focal length for a Camera2 lens, or NaN if
     * the device does not publish physical sensor dimensions.
     */
    public static float get35mmEquivalentFocalLength(
            Context context, String cameraId, float focalLength) {
        if (context == null || cameraId == null || focalLength <= 0.0f) {
            return Float.NaN;
        }
        CameraManager manager = (CameraManager) context.getSystemService(
            CameraManager.class);
        if (manager == null) {
            return Float.NaN;
        }
        try {
            CameraCharacteristics characteristics =
                manager.getCameraCharacteristics(cameraId);
            SizeF physicalSize = characteristics.get(
                CameraCharacteristics.SENSOR_INFO_PHYSICAL_SIZE);
            if (physicalSize == null || physicalSize.getWidth() <= 0.0f
                    || physicalSize.getHeight() <= 0.0f) {
                return Float.NaN;
            }
            float diagonal = (float) Math.hypot(
                physicalSize.getWidth(), physicalSize.getHeight());
            return focalLength * FULL_FRAME_DIAGONAL_MM / diagonal;
        } catch (CameraAccessException | RuntimeException ignored) {
            return Float.NaN;
        }
    }
}
