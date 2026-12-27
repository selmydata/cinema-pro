package com.sonymobile.cinemapro.status.global;

import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.status.CameraIdArrayValue;
import com.sonymobile.cinemapro.status.GlobalCameraStatusValue;

/* JADX INFO: loaded from: classes.dex */
public class BuiltInCameraIds extends CameraIdArrayValue implements GlobalCameraStatusValue {
    public static final CameraInfo.CameraId[] DEFAULT_VALUE = new CameraInfo.CameraId[0];
    public static final String KEY = "built_in_camera_ids";
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public BuiltInCameraIds(CameraInfo.CameraId... cameraIdArr) {
        super(cameraIdArr);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getKey() {
        return KEY;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public int minRequiredVersion() {
        return REQUIRED_PROVIDER_VERSION;
    }
}
