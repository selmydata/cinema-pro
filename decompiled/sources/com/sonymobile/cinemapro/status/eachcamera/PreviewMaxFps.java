package com.sonymobile.cinemapro.status.eachcamera;

import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.status.IntegerValue;

/* JADX INFO: loaded from: classes.dex */
public class PreviewMaxFps extends IntegerValue implements EachCameraStatusValue {
    public static final int DEFAULT_VALUE = 0;
    public static final String KEY = "preview_max_fps";
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public PreviewMaxFps(int i) {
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
