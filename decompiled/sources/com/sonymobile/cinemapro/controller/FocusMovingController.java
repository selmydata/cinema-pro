package com.sonymobile.cinemapro.controller;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.SystemClock;
import java.math.BigDecimal;

/* JADX INFO: loaded from: classes.dex */
public class FocusMovingController {
    private static final int MICRO_ADJUSTMENT_VELOCITY = 2;
    private static final int UPDATE_INTERVAL_DIVISOR = 2;
    private int mCurrentFocus;
    private long mCurrentTimeMillis;
    private boolean mIsCanceled;
    private int mMarkerValue;
    private int mMovePosition;
    private long mPostTimeMillis;
    private float mPullFocusSpeed;
    private long mRequestTimeMillis;
    private int mUpdateDurationMillis;
    private final Handler mCallBackHandler = new Handler(Looper.getMainLooper()) { // from class: com.sonymobile.cinemapro.controller.FocusMovingController.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            if (FocusMovingController.this.mIsCanceled) {
                return;
            }
            FocusMovingController.this.mCurrentTimeMillis = SystemClock.uptimeMillis();
            long j = FocusMovingController.this.mCurrentTimeMillis - FocusMovingController.this.mPostTimeMillis;
            FocusMovingController focusMovingController = FocusMovingController.this;
            focusMovingController.mPostTimeMillis = focusMovingController.mCurrentTimeMillis;
            long j2 = FocusMovingController.this.mRequestTimeMillis + ((long) (FocusMovingController.this.mPullFocusSpeed * 1000.0f));
            FocusMovingControlListener focusMovingControlListener = (FocusMovingControlListener) message.obj;
            if (FocusMovingController.this.mCurrentTimeMillis <= j2) {
                focusMovingControlListener.onFocusMoved(message.arg1);
                FocusMovingController.this.mHandler.postDelayed(FocusMovingController.this.new FocusMovingTask(focusMovingControlListener), j == ((long) FocusMovingController.this.mUpdateDurationMillis) ? FocusMovingController.this.mUpdateDurationMillis : j % ((long) FocusMovingController.this.mUpdateDurationMillis));
            } else {
                focusMovingControlListener.onFocusMoved(FocusMovingController.this.mMarkerValue);
            }
        }
    };
    private final Handler mHandler = new Handler(Looper.getMainLooper());

    public interface FocusMovingControlListener {
        void onFocusMoved(int i);
    }

    public void startMoveFocus(int i, int i2, float f, int i3, FocusMovingControlListener focusMovingControlListener) {
        cancel();
        this.mCurrentFocus = i;
        this.mMovePosition = i2;
        this.mPullFocusSpeed = f;
        this.mUpdateDurationMillis = (1000 / i3) / 2;
        this.mMarkerValue = i2;
        long jUptimeMillis = SystemClock.uptimeMillis();
        this.mRequestTimeMillis = jUptimeMillis;
        this.mPostTimeMillis = jUptimeMillis;
        this.mIsCanceled = false;
        this.mHandler.postDelayed(new FocusMovingTask(focusMovingControlListener), this.mUpdateDurationMillis);
    }

    public void startMicroAdjustment(int i, int i2, int i3, FocusMovingControlListener focusMovingControlListener) {
        startMicroAdjustment(i, i2, i3, 2, focusMovingControlListener);
    }

    public void startMicroAdjustment(int i, int i2, int i3, int i4, FocusMovingControlListener focusMovingControlListener) {
        cancel();
        this.mUpdateDurationMillis = (1000 / i3) / 2;
        this.mIsCanceled = false;
        this.mHandler.postDelayed(new MicroAdjustmentTask(i, i2, i4, false, focusMovingControlListener), this.mUpdateDurationMillis);
    }

    public void requestMicroAdjustment(int i, int i2, int i3, FocusMovingControlListener focusMovingControlListener) {
        requestMicroAdjustment(i, i2, i3, 2, focusMovingControlListener);
    }

    public void requestMicroAdjustment(int i, int i2, int i3, int i4, FocusMovingControlListener focusMovingControlListener) {
        cancel();
        this.mUpdateDurationMillis = (1000 / i3) / 2;
        this.mIsCanceled = false;
        this.mHandler.postDelayed(new MicroAdjustmentTask(i, i2, i4, true, focusMovingControlListener), this.mUpdateDurationMillis);
    }

    public void cancel() {
        this.mIsCanceled = true;
        this.mHandler.removeCallbacksAndMessages(null);
    }

    private class FocusMovingTask implements Runnable {
        private FocusMovingControlListener mListener;

        FocusMovingTask(FocusMovingControlListener focusMovingControlListener) {
            this.mListener = focusMovingControlListener;
        }

        @Override // java.lang.Runnable
        public void run() {
            int i;
            int i2;
            boolean z = FocusMovingController.this.mMarkerValue > FocusMovingController.this.mCurrentFocus;
            if (z) {
                i = FocusMovingController.this.mMarkerValue;
                i2 = FocusMovingController.this.mCurrentFocus;
            } else {
                i = FocusMovingController.this.mCurrentFocus;
                i2 = FocusMovingController.this.mMarkerValue;
            }
            int i3 = i - i2;
            double d = (FocusMovingController.this.mPullFocusSpeed * 1000.0f) / FocusMovingController.this.mUpdateDurationMillis;
            double dCeil = Math.ceil((FocusMovingController.this.mCurrentTimeMillis - FocusMovingController.this.mRequestTimeMillis > 0 ? FocusMovingController.this.mCurrentTimeMillis - FocusMovingController.this.mRequestTimeMillis : FocusMovingController.this.mUpdateDurationMillis) / ((double) FocusMovingController.this.mUpdateDurationMillis));
            BigDecimal scale = new BigDecimal(((double) i3) / d).setScale(2, 4);
            Message message = new Message();
            BigDecimal scale2 = scale.multiply(new BigDecimal(dCeil)).setScale(0, 4);
            if (z) {
                message.arg1 = FocusMovingController.this.mCurrentFocus + scale2.intValue();
            } else {
                message.arg1 = FocusMovingController.this.mCurrentFocus - scale2.intValue();
            }
            message.obj = this.mListener;
            FocusMovingController.this.mCallBackHandler.sendMessage(message);
        }
    }

    private class MicroAdjustmentTask implements Runnable {
        private int mCurrentValue;
        private boolean mIsExecuteOnce;
        private FocusMovingControlListener mListener;
        private final int mMoveFrom;
        private final int mMoveTo;
        private final int mVelocity;

        MicroAdjustmentTask(int i, int i2, int i3, boolean z, FocusMovingControlListener focusMovingControlListener) {
            this.mMoveFrom = i;
            this.mMoveTo = i2;
            this.mVelocity = i3;
            this.mCurrentValue = i;
            this.mIsExecuteOnce = z;
            this.mListener = focusMovingControlListener;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (FocusMovingController.this.mIsCanceled) {
                return;
            }
            int i = this.mMoveTo;
            if (i > this.mMoveFrom) {
                this.mCurrentValue = Math.min(this.mCurrentValue + this.mVelocity, i);
            } else {
                this.mCurrentValue = Math.max(this.mCurrentValue - this.mVelocity, i);
            }
            if (this.mCurrentValue != this.mMoveTo && !this.mIsExecuteOnce) {
                FocusMovingController.this.mHandler.postDelayed(this, FocusMovingController.this.mUpdateDurationMillis);
            }
            this.mListener.onFocusMoved(this.mCurrentValue);
        }
    }
}
