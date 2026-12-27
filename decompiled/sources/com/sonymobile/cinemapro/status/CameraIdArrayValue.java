package com.sonymobile.cinemapro.status;

import android.content.ContentValues;
import com.sonymobile.cinemapro.device.CameraInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class CameraIdArrayValue implements CameraStatusValue {
    private static final String INVALID_VALUE = "N/A";
    private static final char SEPARATOR = ',';
    protected final CameraInfo.CameraId[] mValues;

    public CameraIdArrayValue(CameraInfo.CameraId... cameraIdArr) {
        this.mValues = cameraIdArr;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public void putInto(ContentValues contentValues, String str) {
        contentValues.put(str + getKey(), getValue());
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getValueForDebug() {
        return getValue();
    }

    private String getValue() {
        if (this.mValues.length > 0) {
            StringBuilder sb = new StringBuilder();
            for (int i = 0; i < this.mValues.length; i++) {
                if (i != 0) {
                    sb.append(SEPARATOR);
                }
                sb.append(this.mValues[i].getCameraDeviceId());
            }
            return sb.toString();
        }
        return INVALID_VALUE;
    }
}
