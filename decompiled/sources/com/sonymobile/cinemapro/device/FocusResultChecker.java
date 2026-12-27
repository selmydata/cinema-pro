package com.sonymobile.cinemapro.device;

import android.hardware.camera2.CaptureResult;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public class FocusResultChecker extends CaptureResultCheckerBase {
    private static final boolean TRACE = false;
    private int mAfState;
    private CaptureResultNotifier.FocusCallback mFocusCallback;
    private boolean mStart;

    public FocusResultChecker(Handler handler, CaptureResultNotifier.FocusCallback focusCallback) {
        super(handler);
        this.mStart = false;
        this.mFocusCallback = focusCallback;
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        int iIntValue = ((Integer) captureResultHolder.getLatestValue(CaptureResult.CONTROL_AF_TRIGGER)).intValue();
        if (!this.mStart) {
            if (iIntValue == 1) {
                this.mStart = true;
                return;
            }
            return;
        }
        int iIntValue2 = ((Integer) captureResultHolder.getLatestValue(CaptureResult.CONTROL_AF_STATE)).intValue();
        if (this.mAfState == iIntValue2) {
            return;
        }
        this.mAfState = iIntValue2;
        final float fFloatValue = ((Float) captureResultHolder.getLatestValue(CaptureResult.LENS_FOCUS_DISTANCE)).floatValue();
        int i = this.mAfState;
        if (i == 4) {
            this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.FocusResultChecker.1
                @Override // java.lang.Runnable
                public void run() {
                    if (FocusResultChecker.this.mFocusCallback != null) {
                        FocusResultChecker.this.mFocusCallback.onFocusRangeChanged(new CaptureResultNotifier.FocusRangeResult(fFloatValue, true));
                    }
                }
            });
            this.mStart = false;
        } else {
            if (i != 5) {
                return;
            }
            this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.FocusResultChecker.2
                @Override // java.lang.Runnable
                public void run() {
                    if (FocusResultChecker.this.mFocusCallback != null) {
                        FocusResultChecker.this.mFocusCallback.onFocusRangeChanged(new CaptureResultNotifier.FocusRangeResult(-1.0f, false));
                    }
                }
            });
            this.mStart = false;
        }
    }

    private String afStateToString(int i) {
        switch (i) {
            case 0:
                return "CONTROL_AF_STATE_INACTIVE";
            case 1:
                return "CONTROL_AF_STATE_PASSIVE_SCAN";
            case 2:
                return "CONTROL_AF_STATE_PASSIVE_FOCUSED";
            case 3:
                return "CONTROL_AF_STATE_ACTIVE_SCAN";
            case 4:
                return "CONTROL_AF_STATE_FOCUSED_LOCKED";
            case 5:
                return "CONTROL_AF_STATE_NOT_FOCUSED_LOCKED";
            case 6:
                return "CONTROL_AF_STATE_PASSIVE_UNFOCUSED";
            default:
                return "unknown";
        }
    }
}
