package com.sonymobile.cinemapro.device;

import android.os.Handler;
import android.os.SystemClock;
import com.sonymobile.camera.device.SomcCaptureResultKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class HistogramChecker extends CaptureResultCheckerBase {
    private static final int HISTOGRAM_CHANNEL_NUM = 3;
    private static final int MINIMUM_INTERVAL_MILLIS = 200;
    private CaptureResultNotifier.HistogramResultCallback mCallback;
    private int mHistogramBucketCount;
    private CaptureResultNotifier.HistogramResult mHistogramResult;
    private int mMaxHistogramCount;
    private long mPreviousHistogramResultTime;

    public HistogramChecker(Handler handler, CaptureResultNotifier.HistogramResultCallback histogramResultCallback, CameraInfo.CameraId cameraId) {
        super(handler);
        this.mPreviousHistogramResultTime = 0L;
        this.mCallback = histogramResultCallback;
        this.mHistogramResult = new CaptureResultNotifier.HistogramResult();
        this.mHistogramBucketCount = PlatformCapability.getHistogramBucketCount(cameraId);
        this.mMaxHistogramCount = PlatformCapability.getMaxHistogramCount(cameraId);
    }

    @Override // com.sonymobile.cinemapro.device.CaptureResultCheckerBase
    public void check(CaptureResultHolder captureResultHolder) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("check() E");
        }
        long jUptimeMillis = SystemClock.uptimeMillis();
        if (jUptimeMillis - this.mPreviousHistogramResultTime < 200) {
            return;
        }
        this.mPreviousHistogramResultTime = jUptimeMillis;
        int[] iArr = (int[]) captureResultHolder.getLatestValue(SomcCaptureResultKeys.SONYMOBILE_STATISTICS_HISTOGRAM);
        if (iArr != null) {
            int length = iArr.length;
            int i = this.mHistogramBucketCount;
            if (length < i * 3) {
                return;
            }
            int[] iArr2 = new int[i];
            for (int i2 = 0; i2 < this.mHistogramBucketCount; i2++) {
                iArr2[i2] = iArr[i2 * 3];
            }
            final CaptureResultNotifier.HistogramResult histogramResult = new CaptureResultNotifier.HistogramResult(iArr2, this.mHistogramBucketCount, this.mMaxHistogramCount);
            if (Arrays.equals(this.mHistogramResult.getHistogram(), iArr2)) {
                return;
            }
            this.mHistogramResult = histogramResult;
            this.mHandler.post(new Runnable() { // from class: com.sonymobile.cinemapro.device.HistogramChecker.1
                @Override // java.lang.Runnable
                public void run() {
                    if (HistogramChecker.this.mCallback != null) {
                        HistogramChecker.this.mCallback.onHistogramChanged(histogramResult);
                    }
                }
            });
        }
    }
}
