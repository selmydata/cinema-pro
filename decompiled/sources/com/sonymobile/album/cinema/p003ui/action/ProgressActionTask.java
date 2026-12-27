package com.sonymobile.album.cinema.p003ui.action;

import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public abstract class ProgressActionTask implements Runnable {
    private int mMax;
    private int mProgress;
    private ProgressObserver mProgressObserver;
    private Status mStatus = Status.PENDING;
    private Handler mHandler = new Handler(Looper.getMainLooper());

    public interface ProgressObserver {
        void onProgress(Status status, int i, int i2);
    }

    public enum Status {
        PENDING,
        RUNNING,
        FINISHED
    }

    protected abstract void doInBackground();

    protected void publishProgress(final Integer... numArr) {
        runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.ProgressActionTask.1
            @Override // java.lang.Runnable
            public void run() {
                ProgressActionTask.this.mProgress = numArr[0].intValue();
                ProgressActionTask.this.mMax = numArr[1].intValue();
                if (ProgressActionTask.this.mProgressObserver != null) {
                    ProgressActionTask.this.mProgressObserver.onProgress(Status.RUNNING, ProgressActionTask.this.mProgress, ProgressActionTask.this.mMax);
                }
            }
        });
    }

    @Override // java.lang.Runnable
    public void run() {
        this.mStatus = Status.RUNNING;
        runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.ProgressActionTask.2
            @Override // java.lang.Runnable
            public void run() {
                if (ProgressActionTask.this.mProgressObserver != null) {
                    ProgressActionTask.this.mProgressObserver.onProgress(Status.RUNNING, ProgressActionTask.this.mProgress, ProgressActionTask.this.mMax);
                }
            }
        });
        doInBackground();
        this.mStatus = Status.FINISHED;
        runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.ProgressActionTask.3
            @Override // java.lang.Runnable
            public void run() {
                if (ProgressActionTask.this.mProgressObserver != null) {
                    ProgressActionTask.this.mProgressObserver.onProgress(Status.FINISHED, ProgressActionTask.this.mProgress, ProgressActionTask.this.mMax);
                    ProgressActionTask.this.mProgressObserver = null;
                }
            }
        });
    }

    public void registerProgressObserver(ProgressObserver progressObserver) {
        Status status = getStatus();
        if (progressObserver != null) {
            progressObserver.onProgress(status, this.mProgress, this.mMax);
        }
        if (status != Status.FINISHED) {
            this.mProgressObserver = progressObserver;
        }
    }

    public void unregisterProgressObserver() {
        this.mProgressObserver = null;
    }

    private void runOnUiThread(Runnable runnable) {
        this.mHandler.post(runnable);
    }

    private final Status getStatus() {
        return this.mStatus;
    }
}
