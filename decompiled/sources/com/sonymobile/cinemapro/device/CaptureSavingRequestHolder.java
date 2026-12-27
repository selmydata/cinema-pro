package com.sonymobile.cinemapro.device;

import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonymobile.cinemapro.CameraAccessor;

/* JADX INFO: loaded from: classes.dex */
public class CaptureSavingRequestHolder {
    private CameraAccessor.CaptureCallback mCallback;
    private TakenStatusCommon mCommon;

    public CaptureSavingRequestHolder() {
    }

    public CaptureSavingRequestHolder(TakenStatusCommon takenStatusCommon, CameraAccessor.CaptureCallback captureCallback) {
        this.mCommon = takenStatusCommon;
        this.mCallback = captureCallback;
    }

    public TakenStatusCommon getTakenStatusCommon() {
        return this.mCommon;
    }

    public CameraAccessor.CaptureCallback getCaptureCallback() {
        return this.mCallback;
    }

    void copy(CaptureSavingRequestHolder captureSavingRequestHolder) {
        this.mCommon = captureSavingRequestHolder.mCommon;
        this.mCallback = captureSavingRequestHolder.mCallback;
    }
}
