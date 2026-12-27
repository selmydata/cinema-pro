package com.sonyericsson.cameracommon.storage.updater;

import com.sonyericsson.cameracommon.storage.CameraStorageManager;
import com.sonyericsson.cameracommon.storage.SavingTaskInquiry;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.concurrent.Callable;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public abstract class StorageUpdateTask implements Callable {
    private final OnTaskFinishCallback mCallback;
    private final SavingTaskInquiry mInquiry;
    private final CameraStorageManager.UpdateRequestReason mRequestReason;
    private final Semaphore mStorageAccessSemaphore;
    private final CameraStorageManager mStorageManager;
    private final StorageType mStorageType;

    public interface OnTaskFinishCallback {
        void onFinish(StorageType storageType, int i);
    }

    public StorageUpdateTask(StorageType storageType, CameraStorageManager cameraStorageManager, SavingTaskInquiry savingTaskInquiry, Semaphore semaphore, OnTaskFinishCallback onTaskFinishCallback, CameraStorageManager.UpdateRequestReason updateRequestReason) {
        this.mStorageType = storageType;
        this.mStorageManager = cameraStorageManager;
        this.mInquiry = savingTaskInquiry;
        this.mStorageAccessSemaphore = semaphore;
        this.mCallback = onTaskFinishCallback;
        this.mRequestReason = updateRequestReason;
    }

    protected StorageType getType() {
        return this.mStorageType;
    }

    protected CameraStorageManager getStorageManager() {
        return this.mStorageManager;
    }

    protected SavingTaskInquiry getInquiry() {
        return this.mInquiry;
    }

    protected CameraStorageManager.UpdateRequestReason getRequestReason() {
        return this.mRequestReason;
    }

    protected boolean acquire() {
        InterruptedException e;
        boolean zTryAcquire;
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke: id: " + hashCode());
        }
        try {
            zTryAcquire = this.mStorageAccessSemaphore.tryAcquire(4000L, TimeUnit.MILLISECONDS);
            try {
                if (CamLog.DEBUG) {
                    CamLog.m77d("Semaphore acquired.");
                }
            } catch (InterruptedException e2) {
                e = e2;
                CamLog.m78e("Unintended interrupt occurred.", e);
            }
        } catch (InterruptedException e3) {
            e = e3;
            zTryAcquire = false;
        }
        if (zTryAcquire) {
            return true;
        }
        RuntimeException runtimeException = new RuntimeException("Semaphore could not be acquired due to timeout");
        runtimeException.fillInStackTrace();
        throw runtimeException;
    }

    protected boolean tryAcquire() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke: id: " + hashCode());
        }
        return this.mStorageAccessSemaphore.tryAcquire();
    }

    protected void release() {
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke: id: " + hashCode());
        }
        this.mStorageAccessSemaphore.release();
    }

    protected void notifyFinished() {
        OnTaskFinishCallback onTaskFinishCallback = this.mCallback;
        if (onTaskFinishCallback != null) {
            onTaskFinishCallback.onFinish(this.mStorageType, hashCode());
        }
    }
}
