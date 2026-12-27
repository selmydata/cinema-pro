package com.sonymobile.cinemapro.device;

import com.sonyericsson.cameracommon.device.CommonPlatformDependencyResolver;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PlatformDependencyResolver extends CommonPlatformDependencyResolver {
    public static final String TAG = "PlatformDependencyResolver";

    public static String getDefaultFocusModeForVideo(CameraParameters cameraParameters, CameraInfo.CameraId cameraId) {
        List<String> supportedFocusModes = PlatformCapability.getSupportedFocusModes(cameraId);
        if (supportedFocusModes != null) {
            if (supportedFocusModes.contains(CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO)) {
                return CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO;
            }
            if (supportedFocusModes.contains("auto")) {
                return "auto";
            }
        }
        return cameraParameters.getFocusMode();
    }
}
