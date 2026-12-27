package com.sonymobile.cinemapro.status.global;

import com.sonymobile.cinemapro.status.GlobalCameraStatusValue;
import com.sonymobile.cinemapro.status.IntegerValue;

/* JADX INFO: loaded from: classes.dex */
public class RemovableCameraClients extends IntegerValue implements GlobalCameraStatusValue {
    public static final int DEFAULT_VALUE = 0;
    public static final String KEY = "removable_camera_clients";
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public RemovableCameraClients(int i) {
        super(i);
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
