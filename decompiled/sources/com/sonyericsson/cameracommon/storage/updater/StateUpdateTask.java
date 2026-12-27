package com.sonyericsson.cameracommon.storage.updater;

import com.sonyericsson.cameracommon.storage.CameraStorageManager;
import com.sonyericsson.cameracommon.storage.SavingTaskInquiry;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes.dex */
public class StateUpdateTask extends StorageUpdateTask {
    public StateUpdateTask(StorageType storageType, CameraStorageManager cameraStorageManager, SavingTaskInquiry savingTaskInquiry, Semaphore semaphore, StorageUpdateTask.OnTaskFinishCallback onTaskFinishCallback, CameraStorageManager.UpdateRequestReason updateRequestReason) {
        super(storageType, cameraStorageManager, savingTaskInquiry, semaphore, onTaskFinishCallback, updateRequestReason);
    }

    @Override // java.util.concurrent.Callable
    public Object call() throws Exception {
        try {
            _call();
            return null;
        } catch (RuntimeException e) {
            e.printStackTrace();
            return null;
        }
    }

    private void _call() {
        StorageType type = getType();
        long reservedSize = getInquiry().getReservedSize(type);
        CameraStorageManager.UpdateRequestReason requestReason = getRequestReason();
        if (requestReason == CameraStorageManager.UpdateRequestReason.APP_LAUNCH) {
            if (acquire()) {
                try {
                    getStorageManager().updateStateByVolumeInfo(type, reservedSize, requestReason);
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
            } else {
                CamLog.m79e("StateUpdateTask[" + type + "]: One time update failed.");
            }
        } else {
            if (reservedSize == 0 && tryAcquire()) {
                try {
                    getStorageManager().updateStateByVolumeInfo(type, reservedSize, requestReason);
                    getStorageManager().checkAndNotifyStateChanged(type);
                    release();
                } catch (Throwable th3) {
                    RuntimeException runtimeException2 = new RuntimeException("trace");
                    runtimeException2.fillInStackTrace();
                    CamLog.m78e("Semaphore could not be released.", runtimeException2);
                    throw th3;
                }
            } else if (CamLog.DEBUG) {
                CamLog.m77d("StateUpdateTask[" + type + "]: SKIP");
            }
            getStorageManager().requestVolumeCheck(type, getStorageManager().calculateNextPollingInterval(getType()), CameraStorageManager.UpdateRequestReason.PERIODIC_UPDATE);
        }
        notifyFinished();
    }
}
