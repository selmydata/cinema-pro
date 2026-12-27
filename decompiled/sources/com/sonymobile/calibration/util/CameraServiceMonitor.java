package com.sonymobile.calibration.util;

import android.hardware.camera2.CameraManager;
import android.os.Handler;
import com.sonymobile.calibration.p004ui.SpiritLevelCalibrationActivity;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CameraServiceMonitor extends CameraManager.AvailabilityCallback {
    private static final long TIMEOUT_WAIT_FOR_CAMERA_AVAILABLE_MILLIS = 7000;
    private CameraAvailableTimeoutTask mCameraAvailableTimeoutTask;
    private Handler mCameraMonitorThreadHandler;
    private Runnable mRunnable = null;
    private Runnable mErrorRunnable = null;
    private final Object mLock = new Object();
    private boolean mIsCameraAvailable = false;
    private Map<String, Boolean> mCameraAvailableMap = new HashMap();
    private Handler mUiThreadHandler = SpiritLevelCalibrationActivity.getUiThreadHandler();

    public CameraServiceMonitor(Handler handler, List<String> list) {
        this.mCameraMonitorThreadHandler = null;
        this.mCameraMonitorThreadHandler = handler;
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            this.mCameraAvailableMap.put(it.next(), false);
        }
    }

    @Override // android.hardware.camera2.CameraManager.AvailabilityCallback
    public void onCameraAvailable(String str) {
        Runnable runnable;
        super.onCameraAvailable(str);
        setCameraAvailable(str, true);
        synchronized (this.mLock) {
            runnable = this.mRunnable;
        }
        if (runnable == null || !isCameraAvailable()) {
            return;
        }
        this.mUiThreadHandler.post(runnable);
        cancelCameraAvailableTimeoutTask();
        synchronized (this.mLock) {
            this.mRunnable = null;
        }
    }

    @Override // android.hardware.camera2.CameraManager.AvailabilityCallback
    public void onCameraUnavailable(String str) {
        super.onCameraUnavailable(str);
        setCameraAvailable(str, false);
    }

    public void runAfterCameraAvailable(Runnable runnable) {
        synchronized (this.mLock) {
            this.mRunnable = runnable;
        }
        requestCameraAvailableTimeoutTask();
    }

    public void cancelRunAfterCameraAvailable() {
        synchronized (this.mLock) {
            this.mUiThreadHandler.removeCallbacks(this.mRunnable);
            this.mRunnable = null;
        }
        this.mErrorRunnable = null;
    }

    public void setErrorRunnable(Runnable runnable) {
        this.mErrorRunnable = runnable;
    }

    private synchronized void setCameraAvailable(String str, boolean z) {
        this.mCameraAvailableMap.put(str, Boolean.valueOf(z));
        Iterator<Boolean> it = this.mCameraAvailableMap.values().iterator();
        while (it.hasNext()) {
            if (!it.next().booleanValue()) {
                this.mIsCameraAvailable = false;
                return;
            }
        }
        this.mIsCameraAvailable = true;
    }

    public synchronized boolean isCameraAvailable() {
        return this.mIsCameraAvailable;
    }

    public void cancelDelayedRunnable() {
        cancelCameraAvailableTimeoutTask();
        cancelRunAfterCameraAvailable();
    }

    private class CameraAvailableTimeoutTask implements Runnable {
        boolean mIsOpenCloseCompleted;

        private CameraAvailableTimeoutTask() {
            this.mIsOpenCloseCompleted = false;
        }

        @Override // java.lang.Runnable
        public void run() {
            CameraServiceMonitor.this.mUiThreadHandler.post(CameraServiceMonitor.this.mErrorRunnable);
        }
    }

    private void requestCameraAvailableTimeoutTask() {
        if (this.mCameraAvailableTimeoutTask == null) {
            this.mCameraAvailableTimeoutTask = new CameraAvailableTimeoutTask();
        }
        Handler handler = this.mCameraMonitorThreadHandler;
        if (handler != null) {
            handler.postDelayed(this.mCameraAvailableTimeoutTask, TIMEOUT_WAIT_FOR_CAMERA_AVAILABLE_MILLIS);
        }
    }

    private void cancelCameraAvailableTimeoutTask() {
        Handler handler = this.mCameraMonitorThreadHandler;
        if (handler != null) {
            handler.removeCallbacks(this.mCameraAvailableTimeoutTask);
            this.mCameraAvailableTimeoutTask = null;
        }
    }
}
