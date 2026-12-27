package com.sonymobile.cinemapro.device;

import android.os.Handler;
import com.sonymobile.camera.device.SomcCaptureResultKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class WbStatusChecker extends CaptureResultCheckerBase {
    private CaptureResultNotifier.WbStateChangedCallback mCallback;
    private boolean mIsTemperatureSupported;
    private int mStatus;

    public WbStatusChecker(Handler handler, CaptureResultNotifier.WbStateChangedCallback wbStateChangedCallback, CameraInfo.CameraId cameraId) {
        super(handler);
        this.mCallback = wbStateChangedCallback;
        this.mIsTemperatureSupported = PlatformCapability.isWbTemperatureSupported(cameraId);
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        final float f;
        final float f2;
        if (CamLog.VERBOSE) {
            CamLog.m77d("check() E");
        }
        int iIntValue = ((Integer) captureResultHolder.getLatestValue(SomcCaptureResultKeys.SONYMOBILE_CONTROL_WB_CUSTOM_STATE)).intValue();
        if (this.mStatus == iIntValue) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("same to previous value of CONTROL_WB_CUSTOM_STATE");
                return;
            }
            return;
        }
        this.mStatus = iIntValue;
        final int[] iArr = (int[]) captureResultHolder.getLatestValue(SomcCaptureResultKeys.SONYMOBILE_CONTROL_WB_CUSTOM_RATIO);
        if (this.mIsTemperatureSupported) {
            float[] fArr = (float[]) captureResultHolder.getLatestValue(SomcCaptureResultKeys.SONYMOBILE_CONTROL_WB_CUSTOM_TEMPERATURE);
            f = fArr[0];
            f2 = fArr[1];
        } else {
            f = 5500.0f;
            f2 = 0.0f;
        }
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.WbStatusChecker.1
            @Override // java.lang.Runnable
            public void run() {
                if (WbStatusChecker.this.mCallback != null) {
                    WbStatusChecker.this.mCallback.onStatusChanged(new CaptureResultNotifier.WbCustomStatusResult(CaptureResultNotifier.WbCustomStatus.getStatus(WbStatusChecker.this.mStatus), iArr, f, f2));
                }
            }
        });
    }
}
