package com.sonymobile.cinemapro.status.eachcamera;

import android.content.ContentValues;
import android.graphics.Rect;
import com.sonymobile.cinemapro.status.CameraStatusValue;
import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;

/* JADX INFO: loaded from: classes.dex */
public abstract class ResolutionValue implements CameraStatusValue, EachCameraStatusValue {
    private static int REQUIRED_PROVIDER_VERSION = 14;
    private int mHeight;
    private int mWidth;

    public ResolutionValue(int i, int i2) {
        this.mWidth = i;
        this.mHeight = i2;
    }

    public ResolutionValue(Rect rect) {
        this.mWidth = rect.width();
        this.mHeight = rect.height();
    }

    public String toString() {
        return "" + this.mWidth + SharedPrefsTranslator.CONNECTOR_CROSS + this.mHeight;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getValueForDebug() {
        return toString();
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public void putInto(ContentValues contentValues, String str) {
        contentValues.put(str + getKey(), toString());
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public int minRequiredVersion() {
        return REQUIRED_PROVIDER_VERSION;
    }
}
