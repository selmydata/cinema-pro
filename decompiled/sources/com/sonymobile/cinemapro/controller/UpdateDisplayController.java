package com.sonymobile.cinemapro.controller;

import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public class UpdateDisplayController implements Runnable {
    private static final int UPDATE_DURATION = 66;
    private Handler mHandler = new Handler(Looper.getMainLooper());
    private UpdateDisplayControlListener mListener;

    public interface UpdateDisplayControlListener {
        void onNotifyUpdateDisplay();
    }

    public UpdateDisplayController(UpdateDisplayControlListener updateDisplayControlListener) {
        this.mListener = updateDisplayControlListener;
    }

    @Override // java.lang.Runnable
    public void run() {
        UpdateDisplayControlListener updateDisplayControlListener = this.mListener;
        if (updateDisplayControlListener != null) {
            updateDisplayControlListener.onNotifyUpdateDisplay();
        }
        this.mHandler.postDelayed(this, 66L);
    }

    public void start() {
        this.mHandler.post(this);
    }

    public void stop() {
        this.mHandler.removeCallbacks(this);
    }
}
