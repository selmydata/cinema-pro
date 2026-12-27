package com.sonyericsson.cameracommon.storage;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.storage.StorageVolume;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.Semaphore;

/* JADX INFO: loaded from: classes.dex */
public class StorageImpl implements Storage, CinemaProApplication.Pausable {
    private static final int DATA_LOAD_TASK_SIZE = 1;
    private static final int MULTI_STORAGE_ACCESS_PERMIT_NUM = 2;
    static final long NO_INTERVAL_REMAIN_THRESHOLD = 300000;
    private static final int SINGLE_STORAGE_ACCESS_PERMIT_NUM = 1;
    private static final String TAG = "StrorageImpl";
    private static final String THREAD_NAME_DATE_LOADER_TASK = "DataLoaderTask";
    private Context mContext;
    private ExecutorService mDataLoadExecutor;
    private LinkedBlockingDeque<Future<Integer>> mDataLoaderTaskQueue;
    private SavingTaskManager mSavingTaskManager;
    private StorageController mStorageController;
    private CameraStorageManager mCameraStorageManager = null;
    private StorageBroadcastReceiver mStorageBroadcastReceiver = new StorageBroadcastReceiver();
    private Map<StorageType, Semaphore> mStorageAccessSemaphoreMap = new HashMap();
    private final Object mRequestLock = new Object();
    private final CopyOnWriteArrayList<Storage.OnStoreCompletedListener> mStoreCompletedListeners = new CopyOnWriteArrayList<>();

    private class StorageBroadcastReceiver extends BroadcastReceiver {
        private StorageBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            StorageType storageTypeFromVolumeName;
            String action = intent.getAction();
            String path = intent.getData().getPath();
            StorageVolume storageVolume = (StorageVolume) intent.getParcelableExtra("android.os.storage.extra.STORAGE_VOLUME", StorageVolume.class);
            if (storageVolume == null) {
                storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumePath(context, path);
            } else {
                storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumeName(storageVolume.getMediaStoreVolumeName());
            }
            CamLog.m81i("Action = " + action + ", Type = " + storageTypeFromVolumeName + ", Path = " + path);
            if (action.equals("android.intent.action.MEDIA_MOUNTED")) {
                notifyStorageStatusChanged(storageTypeFromVolumeName, action, path);
                return;
            }
            if (action.equals("android.intent.action.MEDIA_UNMOUNTED")) {
                notifyStorageStatusChanged(storageTypeFromVolumeName, action, path);
            } else if (action.equals("android.intent.action.MEDIA_EJECT")) {
                notifyStorageStatusChanged(storageTypeFromVolumeName, action, path);
            } else if (action.equals("android.intent.action.MEDIA_SCANNER_FINISHED")) {
                notifyStorageStatusChanged(storageTypeFromVolumeName, action, path);
            }
        }

        private void notifyStorageStatusChanged(StorageType storageType, String str, String str2) {
            Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
            while (it.hasNext()) {
                if (it.next() == storageType) {
                    if (StorageImpl.this.isStorageReadable()) {
                        if (str.equals("android.intent.action.MEDIA_SCANNER_FINISHED")) {
                            StorageImpl.this.mStorageController.checkAndNotifyStateChanged(storageType, true);
                        }
                        if (StorageImpl.this.mCameraStorageManager != null) {
                            StorageImpl.this.mCameraStorageManager.updateStorageStateByAction(str, storageType);
                            return;
                        }
                        return;
                    }
                    CamLog.m81i("onReceive: storage is not activated.");
                    return;
                }
            }
            CamLog.m81i("StorageType is not mountable. action = " + str + " path=" + str2);
        }
    }

    private class StorageInitializeThread extends Thread {
        private static final String THREAD_NAME_STORAGE_INITIALIZE = "SM#initTask";

        public StorageInitializeThread() {
            setName(THREAD_NAME_STORAGE_INITIALIZE);
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            super.run();
            StorageImpl.this.initialize();
        }
    }

    CameraStorageManager getCameraStorageManager() {
        return this.mCameraStorageManager;
    }

    public void open(Context context) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl open");
        }
        this.mContext = context;
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            if (storageType == StorageType.INTERNAL) {
                this.mStorageAccessSemaphoreMap.put(storageType, new Semaphore(2, true));
            } else {
                this.mStorageAccessSemaphoreMap.put(storageType, new Semaphore(1, true));
            }
        }
        this.mStorageController = new StorageController();
        this.mCameraStorageManager = new CameraStorageManager(context, this.mStorageController);
        this.mSavingTaskManager = new SavingTaskManager(context, this.mCameraStorageManager, this.mStorageAccessSemaphoreMap);
        prepareReceiver();
        this.mDataLoaderTaskQueue = new LinkedBlockingDeque<>(1);
        this.mDataLoadExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME_DATE_LOADER_TASK);
        new StorageInitializeThread().start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void initialize() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl initialize");
        }
        this.mCameraStorageManager.initialize(this.mSavingTaskManager.getInquiry(), this.mStorageAccessSemaphoreMap);
    }

    private void prepareReceiver() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl prepareReceiver");
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addDataScheme(VideoTypeChecker.SCHEME_FILE);
        intentFilter.addAction("android.intent.action.MEDIA_MOUNTED");
        intentFilter.addAction("android.intent.action.MEDIA_UNMOUNTED");
        intentFilter.addAction("android.intent.action.MEDIA_EJECT");
        this.mContext.registerReceiver(this.mStorageBroadcastReceiver, intentFilter);
        this.mContext.registerReceiver(this.mStorageBroadcastReceiver, new IntentFilter("android.intent.action.MEDIA_SCANNER_FINISHED"), 2);
    }

    public void close() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl close");
        }
        release();
    }

    private void releaseReceiver() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl releaseReceiver");
        }
        this.mContext.unregisterReceiver(this.mStorageBroadcastReceiver);
    }

    private void release() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl release");
        }
        ExecutorService executorService = this.mDataLoadExecutor;
        if (executorService != null) {
            executorService.shutdownNow();
            this.mDataLoadExecutor = null;
        }
        if (this.mDataLoaderTaskQueue != null) {
            synchronized (this.mRequestLock) {
                this.mDataLoaderTaskQueue.clear();
            }
            this.mDataLoaderTaskQueue = null;
        }
        releaseReceiver();
        this.mStorageController.release();
        this.mStorageController = null;
        this.mCameraStorageManager.release();
        this.mCameraStorageManager = null;
        this.mSavingTaskManager.release();
        this.mSavingTaskManager = null;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public boolean requestStore(SavingRequest savingRequest, StorageType storageType, Storage.OnStoreCompletedListener onStoreCompletedListener) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("requestStore");
        }
        if (!this.mSavingTaskManager.canPushStoreTask(storageType)) {
            return false;
        }
        savingRequest.addCallback(onStoreCompletedListener);
        Iterator<Storage.OnStoreCompletedListener> it = this.mStoreCompletedListeners.iterator();
        while (it.hasNext()) {
            savingRequest.addCallback(it.next());
        }
        if (savingRequest instanceof VideoSavingRequest) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("StorageImpl storeVideo");
            }
            this.mSavingTaskManager.storeVideo((VideoSavingRequest) savingRequest);
            return true;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl Photo");
        }
        this.mSavingTaskManager.storePicture((PhotoSavingRequest) savingRequest);
        return true;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void addStorageStateListener(Storage.StorageStateListener storageStateListener) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl addStorageStateListener");
        }
        this.mStorageController.addStorageListener(storageStateListener);
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void removeStorageStateListener(Storage.StorageStateListener storageStateListener) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl removeStorageStateListener");
        }
        this.mStorageController.removeStorageListener(storageStateListener);
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public Storage.StorageState getCurrentState(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl getCurrentState");
        }
        return this.mStorageController.getStorageState(storageType);
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public long getRemainStorage(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageImpl getRemainStorage");
        }
        this.mCameraStorageManager.checkRemain(false, storageType);
        return this.mStorageController.getAvailableStorageSize(storageType);
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public boolean canPushStoreRequest(StorageType storageType) {
        if (isStorageActivated() && getAvailableStorage().contains(storageType)) {
            return this.mSavingTaskManager.canPushStoreTask(storageType);
        }
        return false;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public List<StorageType> getAvailableStorage() {
        ArrayList arrayList = new ArrayList(StorageType.values().length);
        for (StorageType storageType : StorageType.values()) {
            if (checkStorageState(storageType, Storage.StorageState.AVAILABLE_NEAR_FULL, Storage.StorageState.AVAILABLE)) {
                arrayList.add(storageType);
            }
        }
        return arrayList;
    }

    private boolean checkStorageState(StorageType storageType, Storage.StorageState... storageStateArr) {
        Storage.StorageState currentState = getCurrentState(storageType);
        for (Storage.StorageState storageState : storageStateArr) {
            if (currentState == storageState) {
                return true;
            }
        }
        return false;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public boolean isStorageReadable() {
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            if (!isStorageReadable(storageType)) {
                if (!CamLog.DEBUG) {
                    return false;
                }
                CamLog.m77d("type = " + storageType + ", readyState = " + this.mStorageController.getStorageReadyState(storageType));
                return false;
            }
        }
        return true;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public boolean isStorageReadable(StorageType storageType) {
        return this.mStorageController.getStorageReadyState(storageType).compareTo(Storage.StorageReadyState.ACCESSIBLE) >= 0;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public boolean isStorageActivated() {
        Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
        while (it.hasNext()) {
            if (this.mStorageController.getStorageReadyState(it.next()) != Storage.StorageReadyState.COMPLETED) {
                return false;
            }
        }
        return true;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void addStorageReadyStateListener(Storage.StorageReadyStateListener storageReadyStateListener) {
        if (storageReadyStateListener != null) {
            this.mStorageController.addStorageReadyStateListener(storageReadyStateListener);
        }
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void removeStorageReadyStateListener(Storage.StorageReadyStateListener storageReadyStateListener) {
        if (storageReadyStateListener != null) {
            this.mStorageController.removeStorageReadyStateListener(storageReadyStateListener);
        }
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public Storage.StorageWriteNotifier createNotifier(StorageType storageType, int i) {
        return new StorageWriteNotifierImpl(this, storageType, i, this.mStorageController);
    }

    public void onWriteStorage(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onWriteStorage : " + storageType);
        }
        this.mCameraStorageManager.requestVolumeCheck(storageType, CameraStorageManager.UpdateInterval.IMMEDIATE, CameraStorageManager.UpdateRequestReason.PERIODIC_UPDATE);
    }

    @Override // com.sonymobile.cinemapro.CinemaProApplication.Pausable
    public void resume() {
        if (CamLog.DEBUG) {
            CamLog.m77d("resume()");
        }
        this.mCameraStorageManager.doResume();
    }

    @Override // com.sonymobile.cinemapro.CinemaProApplication.Pausable
    public void pause() {
        if (CamLog.DEBUG) {
            CamLog.m77d("pause()");
        }
        this.mCameraStorageManager.doPause();
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void registerStoreCompletedListener(Storage.OnStoreCompletedListener onStoreCompletedListener) {
        this.mStoreCompletedListeners.addIfAbsent(onStoreCompletedListener);
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage
    public void unregisterStoreCompletedListener(Storage.OnStoreCompletedListener onStoreCompletedListener) {
        this.mStoreCompletedListeners.remove(onStoreCompletedListener);
    }
}
