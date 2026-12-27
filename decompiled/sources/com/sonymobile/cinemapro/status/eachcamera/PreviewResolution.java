package com.sonymobile.cinemapro.status.eachcamera;

import android.graphics.Rect;
import com.sonymobile.cinemapro.status.EachCameraStatusValue;

/* JADX INFO: loaded from: classes.dex */
public class PreviewResolution extends ResolutionValue implements EachCameraStatusValue {
    public static final String KEY = "preview_resolution";
    public static final Rect DEFAULT_VALUE = new Rect(0, 0, 0, 0);
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public PreviewResolution(Rect rect) {
        super(rect);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getKey() {
        return KEY;
    }

    @Override // com.sonymobile.cinemapro.status.eachcamera.ResolutionValue, com.sonymobile.cinemapro.status.CameraStatusValue
    public int minRequiredVersion() {
        return REQUIRED_PROVIDER_VERSION;
    }
}
