package com.selmydata.cinemapro;

import android.content.Context;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CameraManager;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaCodec;
import android.media.MediaRecorder;
import android.util.Size;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Camera inventory for the production camera UI.
 *
 * CameraManager.getCameraIdList() is the authoritative first pass, but some
 * device HALs omit additional camera IDs from that list while still returning
 * CameraCharacteristics and stream configurations for those IDs. We include
 * such IDs when Android can describe a usable video output.
 *
 * Discovery is metadata-only: it never opens the camera, creates a preview
 * session, waits for a frame, or exposes diagnostic progress to the user.
 */
public final class CameraController {
    private static final int LAST_FALLBACK_CAMERA_ID = 15;

    private final CameraManager cameraManager;

    public CameraController(Context context) {
        Context appContext = context.getApplicationContext();
        cameraManager = (CameraManager) appContext.getSystemService(Context.CAMERA_SERVICE);
    }

    /**
     * Returns framework-listed camera IDs followed by any additional
     * describeable numeric IDs in the inclusive range 0..15.
     */
    public List<String> getAvailableLensIds() {
        Set<String> available = new LinkedHashSet<>();

        try {
            Collections.addAll(available, cameraManager.getCameraIdList());
        } catch (CameraAccessException | SecurityException | IllegalStateException e) {
            // Continue with the bounded fallback scan. Each candidate is
            // independently guarded by canDescribeCamera().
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
     * Checks whether the HAL exposes a video-capable stream configuration for
     * an ID that was not present in getCameraIdList(). No camera is opened.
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
            if (streams == null) return false;

            Size[] recorderSizes = streams.getOutputSizes(MediaRecorder.class);
            if (hasUsableVideoSize(recorderSizes)) return true;

            // Some HALs publish encoder-compatible sizes through MediaCodec
            // but omit the MediaRecorder class mapping.
            Size[] codecSizes = streams.getOutputSizes(MediaCodec.class);
            return hasUsableVideoSize(codecSizes);
        } catch (CameraAccessException | IllegalArgumentException
                 | SecurityException | IllegalStateException e) {
            return false;
        }
    }

    private static boolean hasUsableVideoSize(Size[] sizes) {
        if (sizes == null) return false;
        for (Size size : sizes) {
            if (size != null && size.getWidth() >= 320 && size.getHeight() >= 240) {
                return true;
            }
        }
        return false;
    }
}
