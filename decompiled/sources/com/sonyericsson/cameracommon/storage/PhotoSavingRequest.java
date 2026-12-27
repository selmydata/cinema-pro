package com.sonyericsson.cameracommon.storage;

import android.graphics.Bitmap;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class PhotoSavingRequest extends SavingRequest {
    public static final String TAG = "PhotoSavingRequest";
    private Bitmap mBitmap;

    PhotoSavingRequest(TakenStatusCommon takenStatusCommon) {
        super(takenStatusCommon);
        if (CamLog.VERBOSE) {
            CamLog.m77d("PhotoSavingRequest: at created.");
        }
        log();
    }

    Bitmap getImageData() {
        return this.mBitmap;
    }

    void setImageData(Bitmap bitmap) {
        this.mBitmap = bitmap;
    }

    boolean hasImageSource() {
        return this.mBitmap != null;
    }

    int getCalculatedFileSize() {
        return this.mBitmap.getByteCount();
    }
}
