package com.sonyericsson.cameracommon.storage.updater;

import com.sonyericsson.cameracommon.storage.CameraStorageManager;
import com.sonyericsson.cameracommon.storage.SavingTaskInquiry;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes.dex */
public class WriteCheckTask extends StorageUpdateTask {
    public WriteCheckTask(StorageType storageType, CameraStorageManager cameraStorageManager, SavingTaskInquiry savingTaskInquiry, Semaphore semaphore, StorageUpdateTask.OnTaskFinishCallback onTaskFinishCallback, CameraStorageManager.UpdateRequestReason updateRequestReason) {
        super(storageType, cameraStorageManager, savingTaskInquiry, semaphore, onTaskFinishCallback, updateRequestReason);
    }

    @Override // java.util.concurrent.Callable
    public Object call() throws Exception {
        StorageType type = getType();
        if (acquire()) {
            try {
                getStorageManager().updateStorageStateByWriting(type, getRequestReason());
                getStorageManager().checkAndNotifyStateChanged(type);
                release();
            } catch (Throwable th) {
                try {
                    CamLog.m78e("occurred exception", th);
                    throw th;
                } catch (Throwable th2) {
                    RuntimeException runtimeException = new RuntimeException("trace no semaphore release");
                    runtimeException.fillInStackTrace();
                    CamLog.m78e("Semaphore could not be released.", runtimeException);
                    throw th2;
                }
            }
        }
        notifyFinished();
        return null;
    }
}
