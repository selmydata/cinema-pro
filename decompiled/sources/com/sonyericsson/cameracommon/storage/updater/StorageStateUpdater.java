package com.sonyericsson.cameracommon.storage.updater;

import com.sonyericsson.cameracommon.storage.CameraStorageManager;
import com.sonyericsson.cameracommon.storage.SavingTaskInquiry;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Queue;
import java.util.concurrent.Future;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public class StorageStateUpdater {
    private static final String THREAD_NAME = "SM#State:";
    private Future mAutoUpdateTask;
    private final ScheduledExecutorService mBackgroundUpdater;
    private final SavingTaskInquiry mInquiry;
    private boolean mIsAutoUpdateEnabled;
    private final Semaphore mSemaphore;
    private final CameraStorageManager mStorageManager;
    private final StorageType mType;
    private final Queue<Future> mStackedTask = new LinkedList();
    private final StorageUpdateTask.OnTaskFinishCallback mCallback = new StorageUpdateTask.OnTaskFinishCallback() { // from class: com.sonyericsson.cameracommon.storage.updater.StorageStateUpdater.1
        @Override // com.sonyericsson.cameracommon.storage.updater.StorageUpdateTask.OnTaskFinishCallback
        public void onFinish(StorageType storageType, int i) {
            synchronized (StorageStateUpdater.this.mStackedTask) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("type: " + storageType + ", id: " + i);
                }
                StorageStateUpdater.this.mStackedTask.poll();
            }
        }
    };

    public StorageStateUpdater(StorageType storageType, CameraStorageManager cameraStorageManager, SavingTaskInquiry savingTaskInquiry, Semaphore semaphore) {
        this.mType = storageType;
        this.mStorageManager = cameraStorageManager;
        this.mInquiry = savingTaskInquiry;
        this.mSemaphore = semaphore;
        this.mBackgroundUpdater = ThreadUtil.buildScheduledExecutor(THREAD_NAME + storageType);
    }

    public void release() {
        this.mBackgroundUpdater.shutdownNow();
        clearStorageUpdateTask();
    }

    public void requestVolumeCheck(CameraStorageManager.UpdateInterval updateInterval, CameraStorageManager.UpdateRequestReason updateRequestReason) {
        if (updateRequestReason == CameraStorageManager.UpdateRequestReason.APP_LAUNCH) {
            StateUpdateTask stateUpdateTask = new StateUpdateTask(this.mType, this.mStorageManager, this.mInquiry, this.mSemaphore, this.mCallback, updateRequestReason);
            synchronized (this.mStackedTask) {
                if (CamLog.DEBUG) {
                    CamLog.m77d("submit StateUpdateTask.");
                }
                this.mStackedTask.add(this.mBackgroundUpdater.submit(stateUpdateTask));
            }
            return;
        }
        if (this.mIsAutoUpdateEnabled) {
            Future future = this.mAutoUpdateTask;
            if (future != null) {
                future.cancel(false);
                this.mAutoUpdateTask = null;
            }
            if (this.mBackgroundUpdater == null || updateInterval == CameraStorageManager.UpdateInterval.STOP) {
                return;
            }
            this.mAutoUpdateTask = this.mBackgroundUpdater.schedule(new StateUpdateTask(this.mType, this.mStorageManager, this.mInquiry, this.mSemaphore, null, updateRequestReason), updateInterval.getIntervalMillis(), TimeUnit.MILLISECONDS);
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("Rejected the update for storage state.");
        }
    }

    public synchronized void requestWriteCheck(CameraStorageManager.UpdateRequestReason updateRequestReason) {
        WriteCheckTask writeCheckTask = new WriteCheckTask(this.mType, this.mStorageManager, this.mInquiry, this.mSemaphore, this.mCallback, updateRequestReason);
        synchronized (this.mStackedTask) {
            if (CamLog.DEBUG) {
                CamLog.m77d("submit WriteCheckTask.");
            }
            this.mStackedTask.add(this.mBackgroundUpdater.submit(writeCheckTask));
        }
    }

    public void setAutoUpdateEnabled(boolean z) {
        this.mIsAutoUpdateEnabled = z;
        if (z) {
            requestVolumeCheck(this.mStorageManager.calculateNextPollingInterval(this.mType), CameraStorageManager.UpdateRequestReason.PERIODIC_UPDATE);
        } else {
            clearStorageUpdateTask();
        }
    }

    public final Semaphore getAccessSemaphore() {
        return this.mSemaphore;
    }

    private void clearStorageUpdateTask() {
        Future future = this.mAutoUpdateTask;
        if (future != null) {
            future.cancel(false);
            this.mAutoUpdateTask = null;
        }
        synchronized (this.mStackedTask) {
            if (CamLog.DEBUG) {
                CamLog.m77d("cancel " + this.mStackedTask.size() + " tasks");
            }
            Iterator<Future> it = this.mStackedTask.iterator();
            while (it.hasNext()) {
                it.next().cancel(false);
            }
            this.mStackedTask.clear();
        }
    }
}
