package com.sonymobile.cinemapro.device;

import android.os.Handler;
import com.sonymobile.camera.device.SomcCaptureResultKeys;

/* JADX INFO: loaded from: classes.dex */
public class ProperExposureGapResultChecker extends CaptureResultCheckerBase {
    private static final boolean TRACE = false;
    private int mPrevProperExposureGap;
    private final CaptureResultNotifier.ProperExposureGapChangedCallback mProperExposureGapChangedCallback;

    public ProperExposureGapResultChecker(Handler handler, CaptureResultNotifier.ProperExposureGapChangedCallback properExposureGapChangedCallback) {
        super(handler);
        this.mProperExposureGapChangedCallback = properExposureGapChangedCallback;
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        final int iIntValue = ((Integer) captureResultHolder.getLatestValue(SomcCaptureResultKeys.SONYMOBILE_SENSOR_PROPER_EXPOSURE_GAP)).intValue();
        if (this.mPrevProperExposureGap == iIntValue) {
            return;
        }
        this.mPrevProperExposureGap = iIntValue;
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.ProperExposureGapResultChecker.1
            @Override // java.lang.Runnable
            public void run() {
                ProperExposureGapResultChecker.this.mProperExposureGapChangedCallback.onProperExposureGapChanged(new CaptureResultNotifier.ProperExposureGapResult(iIntValue));
            }
        });
    }
}
