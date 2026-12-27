package com.sonymobile.cinemapro.device;

import android.hardware.camera2.CaptureResult;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public class ZoomRatioChecker extends CaptureResultCheckerBase {
    private final CaptureResultNotifier.ZoomRatioCallback mZoomCallback;

    public ZoomRatioChecker(Handler handler, CaptureResultNotifier.ZoomRatioCallback zoomRatioCallback) {
        super(handler);
        this.mZoomCallback = zoomRatioCallback;
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        final float fFloatValue = ((Float) captureResultHolder.getLatestValue(CaptureResult.CONTROL_ZOOM_RATIO)).floatValue();
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.ZoomRatioChecker.1
            @Override // java.lang.Runnable
            public void run() {
                ZoomRatioChecker.this.mZoomCallback.onZoomRatioChanged(fFloatValue);
            }
        });
    }
}
