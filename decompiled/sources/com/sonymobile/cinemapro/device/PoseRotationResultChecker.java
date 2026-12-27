package com.sonymobile.cinemapro.device;

import android.hardware.camera2.CaptureResult;
import android.os.Handler;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class PoseRotationResultChecker extends CaptureResultCheckerBase {
    private CaptureResultNotifier.PoseRotationCallback mPoseRotationCallback;
    private CaptureResultNotifier.PoseRotationResult mPoseRotationResult;

    public PoseRotationResultChecker(Handler handler, CaptureResultNotifier.PoseRotationCallback poseRotationCallback) {
        super(handler);
        this.mPoseRotationCallback = poseRotationCallback;
        this.mPoseRotationResult = new CaptureResultNotifier.PoseRotationResult();
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        float[] fArr = (float[]) captureResultHolder.getLatestValue(CaptureResult.LENS_POSE_ROTATION);
        if (fArr == null) {
            return;
        }
        final CaptureResultNotifier.PoseRotationResult poseRotationResult = new CaptureResultNotifier.PoseRotationResult(fArr);
        if (Arrays.equals(this.mPoseRotationResult.getPoseRotation(), fArr)) {
            return;
        }
        this.mPoseRotationResult = poseRotationResult;
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.PoseRotationResultChecker.1
            @Override // java.lang.Runnable
            public void run() {
                if (PoseRotationResultChecker.this.mPoseRotationCallback != null) {
                    PoseRotationResultChecker.this.mPoseRotationCallback.onPoseRotationChanged(poseRotationResult);
                }
            }
        });
    }
}
