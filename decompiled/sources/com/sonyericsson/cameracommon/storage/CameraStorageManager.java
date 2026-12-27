package com.sonyericsson.cameracommon.storage;

import android.content.Context;
import android.net.Uri;
import android.os.StatFs;
import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonyericsson.cameracommon.storage.updater.StorageStateUpdater;
import com.sonyericsson.mediaproxy.content.genie.GenieConvertUtil;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.Callable;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Future;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;

/* JADX INFO: loaded from: classes.dex */
public class CameraStorageManager {
    public static final String TAG = "CameraStorageManager";
    private static final String THREAD_NAME_CHECK_REMAIN = "SM#ChkRemain";
    private static final String THREAD_NAME_CHECK_WRITABLE = "SM#ChkWritable";
    private static final int TIMEOUT_CHECK_WRITABLE = 5000;
    public static final int TIMEOUT_GET_STATFS = 3500;
    public static final int TIMEOUT_SEMAPHORE_ACQUIRE_MS = 4000;
    private Context mContext;
    private Map<StorageType, DetailStorageState> mLastStorageStates;
    private SavingTaskInquiry mSavingTaskInquiry;
    private StorageController mStorageController;
    private Map<StorageType, DetailStorageState> mWritableCheckResult = new ConcurrentHashMap();
    private boolean mIsApplicationForeground = false;
    private final Object mStateLock = new Object();
    private final Object mReadyStateLock = new Object();
    private final Map<StorageType, DcfPathBuilder> mDcfPathBuilderMap = new HashMap();
    private Map<StorageType, StorageStateUpdater> mStorageUpdaterMap = new HashMap();

    public enum DetailStorageState {
        MEMORY_READY,
        MEMORY_READY_LOW,
        MEMORY_ERR_READ_ONLY,
        MEMORY_ERR_SHARED,
        MEMORY_ERR_FORMAT,
        MEMORY_NO_MEMORY_CARD,
        MEMORY_ERR_ACCESS,
        MEMORY_ERR_FULL,
        MEMORY_ERR_TIMED_OUT,
        MEMORY_ERR_FULL_COUNT,
        MEMORY_NO_DCIM,
        MEMORY_CHECKING,
        MEMORY_UNGRANTED
    }

    public enum UpdateRequestReason {
        APP_LAUNCH,
        APP_LAUNCH_WITH_UNTRUSTED,
        APP_CLOSE,
        PERIODIC_UPDATE,
        PHOTO_STORING_COMPLETED,
        VIDEO_STORING_COMPLETED,
        STORING_FAILED,
        RECEIVE_STORAGE_MOUNTED,
        RECEIVE_STORAGE_EJECTED,
        RECEIVE_OTHER_ACTION
    }

    public enum UpdateInterval {
        STOP(-1),
        IMMEDIATE(0),
        LOW_MEMORY(1000),
        NORMAL(GenieConvertUtil.URI_TYPE_EXTRA_AUDIO_INFO);

        private static final long THRESHOLD_LOW_MEMORY = 300000;
        private static final long THRESHOLD_NOT_AVAILABLE = 0;
        private final int intervalSec;

        UpdateInterval(int i) {
            this.intervalSec = i;
        }

        public static UpdateInterval decide(long j) {
            if (j <= 0) {
                return STOP;
            }
            if (j < 300000) {
                return LOW_MEMORY;
            }
            return NORMAL;
        }

        public int getIntervalMillis() {
            return this.intervalSec;
        }
    }

    public CameraStorageManager(Context context, StorageController storageController) {
        this.mLastStorageStates = null;
        this.mContext = context;
        this.mStorageController = storageController;
        this.mLastStorageStates = new HashMap();
    }

    void initialize(SavingTaskInquiry savingTaskInquiry, Map<StorageType, Semaphore> map) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("CameraStorageManager initialize");
        }
        PerfLog.STORAGE_MANAGER_SETUP.begin();
        this.mStorageController.setAvailableStorageSize(StorageType.INTERNAL, 0L);
        this.mStorageController.setAvailableStorageSize(StorageType.EXTERNAL_CARD, 0L);
        this.mLastStorageStates = new HashMap();
        this.mSavingTaskInquiry = savingTaskInquiry;
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            this.mStorageUpdaterMap.put(storageType, new StorageStateUpdater(storageType, this, savingTaskInquiry, map.get(storageType)));
            synchronized (this.mReadyStateLock) {
                changeReadyStateTo(storageType, Storage.StorageReadyState.PREPARING, UpdateRequestReason.APP_LAUNCH);
            }
        }
        PerfLog.STORAGE_MANAGER_SETUP.end();
    }

    void updateStorageStateByAction(String str, StorageType storageType) {
        UpdateRequestReason updateRequestReason;
        Semaphore accessSemaphore = this.mStorageUpdaterMap.get(storageType).getAccessSemaphore();
        try {
            accessSemaphore.acquire();
            if (str.equals("android.intent.action.MEDIA_MOUNTED")) {
                updateRequestReason = UpdateRequestReason.RECEIVE_STORAGE_MOUNTED;
            } else if (str.equals("android.intent.action.MEDIA_EJECT")) {
                updateRequestReason = UpdateRequestReason.RECEIVE_STORAGE_EJECTED;
            } else {
                updateRequestReason = UpdateRequestReason.RECEIVE_OTHER_ACTION;
            }
            updateStorageState(storageType, updateRequestReason);
            this.mStorageController.checkAndNotifyStateChanged(storageType, false);
            accessSemaphore.release();
        } catch (InterruptedException unused) {
            CamLog.m79e("Failed to acquire of storage access permit.");
        }
    }

    public void requestVolumeCheck(StorageType storageType, UpdateInterval updateInterval, UpdateRequestReason updateRequestReason) {
        this.mStorageUpdaterMap.get(storageType).requestVolumeCheck(updateInterval, updateRequestReason);
    }

    public void requestWriteCheck(StorageType storageType, UpdateRequestReason updateRequestReason) {
        this.mStorageUpdaterMap.get(storageType).requestWriteCheck(updateRequestReason);
    }

    public void updateStorageState(StorageType storageType, UpdateRequestReason updateRequestReason) {
        long reservedSize;
        if (updateRequestReason == UpdateRequestReason.RECEIVE_STORAGE_MOUNTED) {
            synchronized (this.mReadyStateLock) {
                changeReadyStateTo(storageType, Storage.StorageReadyState.PREPARING, updateRequestReason);
            }
        }
        SavingTaskInquiry savingTaskInquiry = this.mSavingTaskInquiry;
        if (savingTaskInquiry != null) {
            reservedSize = savingTaskInquiry.getReservedSize(storageType);
        } else {
            CamLog.m85w("called before initializing.");
            reservedSize = 0;
        }
        updateStateByVolumeInfo(storageType, reservedSize, updateRequestReason);
        updateStorageStateByWriting(storageType, updateRequestReason);
    }

    public synchronized void updateStorageStateByWriting(StorageType storageType, UpdateRequestReason updateRequestReason) {
        if (CamLog.DEBUG) {
            CamLog.m77d("updateStorageStateByWriting StorageType = " + storageType + ", reason = " + updateRequestReason);
        }
        synchronized (this.mStateLock) {
            DetailStorageState lastStorageState = getLastStorageState(storageType);
            boolean zIsWritableCheckNeeded = isWritableCheckNeeded(storageType);
            if (CamLog.DEBUG) {
                CamLog.m77d("isWritable: " + zIsWritableCheckNeeded);
            }
            if (zIsWritableCheckNeeded) {
                if (decideForceFsWritingCheck(updateRequestReason)) {
                    this.mWritableCheckResult.remove(storageType);
                }
                DetailStorageState nextStateFromWritable = getNextStateFromWritable(storageType);
                if (nextStateFromWritable != DetailStorageState.MEMORY_READY) {
                    lastStorageState = nextStateFromWritable;
                }
                setLastStorageState(storageType, lastStorageState);
            }
        }
        synchronized (this.mReadyStateLock) {
            if (this.mIsApplicationForeground) {
                if (changeReadyStateTo(storageType, Storage.StorageReadyState.COMPLETED, updateRequestReason)) {
                    this.mStorageController.checkAndNotifyStateChanged(storageType, true);
                }
            } else {
                changeReadyStateTo(storageType, Storage.StorageReadyState.SUSPENDED, updateRequestReason);
            }
        }
        Storage.StorageState storageState = this.mStorageController.getStorageState(storageType);
        if (storageState != Storage.StorageState.REMOVED && storageState != Storage.StorageState.CORRUPT && storageState != Storage.StorageState.UNAVAILABLE) {
            updateDcfPath(storageType);
        }
    }

    public synchronized DetailStorageState updateStateByVolumeInfo(StorageType storageType, long j, UpdateRequestReason updateRequestReason) {
        DetailStorageState lastStorageState;
        long jUpdateAvailableStorageSize;
        if (CamLog.DEBUG) {
            CamLog.m77d("invoke: type = " + storageType + ", reservedSize = " + j + ", reason = " + updateRequestReason);
        }
        synchronized (this.mStateLock) {
            lastStorageState = getLastStorageState(storageType);
            if (CamLog.DEBUG) {
                CamLog.m77d("lastState = " + lastStorageState);
            }
            if (lastStorageState == null || lastStorageState == DetailStorageState.MEMORY_READY || lastStorageState == DetailStorageState.MEMORY_READY_LOW || lastStorageState == DetailStorageState.MEMORY_ERR_FULL) {
                lastStorageState = null;
            } else {
                int i = C08121.f144x72c51c46[updateRequestReason.ordinal()];
                if (i != 1) {
                    if (i == 2 || i == 3 || i == 4) {
                    }
                } else if (lastStorageState == DetailStorageState.MEMORY_NO_DCIM || lastStorageState == DetailStorageState.MEMORY_ERR_READ_ONLY || lastStorageState == DetailStorageState.MEMORY_ERR_TIMED_OUT || lastStorageState == DetailStorageState.MEMORY_UNGRANTED) {
                    updateRequestReason = UpdateRequestReason.APP_LAUNCH_WITH_UNTRUSTED;
                }
                lastStorageState = null;
            }
            if (lastStorageState == null) {
                DetailStorageState nextStateFromVolume = getNextStateFromVolume(storageType);
                if (updateRequestReason == UpdateRequestReason.RECEIVE_STORAGE_EJECTED) {
                    if (nextStateFromVolume.equals(DetailStorageState.MEMORY_NO_MEMORY_CARD)) {
                        nextStateFromVolume = DetailStorageState.MEMORY_NO_MEMORY_CARD;
                    } else {
                        nextStateFromVolume = DetailStorageState.MEMORY_ERR_SHARED;
                    }
                }
                if (nextStateFromVolume == DetailStorageState.MEMORY_READY || nextStateFromVolume == DetailStorageState.MEMORY_READY_LOW) {
                    jUpdateAvailableStorageSize = updateAvailableStorageSize(storageType, j);
                    nextStateFromVolume = getNextStateFromRemain(jUpdateAvailableStorageSize);
                } else {
                    jUpdateAvailableStorageSize = 0;
                }
                lastStorageState = nextStateFromVolume;
                this.mStorageController.setAvailableStorageSize(storageType, jUpdateAvailableStorageSize);
            }
            setLastStorageState(storageType, lastStorageState);
            synchronized (this.mReadyStateLock) {
                if (this.mIsApplicationForeground) {
                    changeReadyStateTo(storageType, Storage.StorageReadyState.ACCESSIBLE, updateRequestReason);
                } else {
                    changeReadyStateTo(storageType, Storage.StorageReadyState.SUSPENDED, updateRequestReason);
                }
            }
            if (updateRequestReason == UpdateRequestReason.RECEIVE_STORAGE_MOUNTED) {
                requestVolumeCheck(storageType, calculateNextPollingInterval(storageType), UpdateRequestReason.PERIODIC_UPDATE);
            }
        }
        return lastStorageState;
    }

    private DetailStorageState getNextStateFromVolume(StorageType storageType) {
        String volumeState = StorageUtil.getVolumeState(this.mContext, storageType);
        if (CamLog.VERBOSE) {
            CamLog.m77d("getNextStateFromVolume() storage = " + storageType + " , volume state = " + volumeState);
        }
        if ("bad_removal".equals(volumeState)) {
            return DetailStorageState.MEMORY_NO_MEMORY_CARD;
        }
        if ("mounted_ro".equals(volumeState)) {
            return DetailStorageState.MEMORY_ERR_READ_ONLY;
        }
        if ("removed".equals(volumeState)) {
            return DetailStorageState.MEMORY_NO_MEMORY_CARD;
        }
        if ("shared".equals(volumeState)) {
            return DetailStorageState.MEMORY_ERR_SHARED;
        }
        if ("unmountable".equals(volumeState)) {
            return DetailStorageState.MEMORY_ERR_FORMAT;
        }
        if ("unmounted".equals(volumeState)) {
            return DetailStorageState.MEMORY_NO_MEMORY_CARD;
        }
        if ("checking".equals(volumeState)) {
            return DetailStorageState.MEMORY_CHECKING;
        }
        if ("mounted".equals(volumeState)) {
            if (StorageUtil.getPathFromType(this.mContext, storageType) != null) {
                return DetailStorageState.MEMORY_READY;
            }
            return DetailStorageState.MEMORY_NO_MEMORY_CARD;
        }
        if ("ejecting".equals(volumeState)) {
            return DetailStorageState.MEMORY_NO_MEMORY_CARD;
        }
        return DetailStorageState.MEMORY_ERR_ACCESS;
    }

    private boolean decideForceFsWritingCheck(UpdateRequestReason updateRequestReason) {
        int i = C08121.f144x72c51c46[updateRequestReason.ordinal()];
        return i == 2 || i == 3 || i == 5;
    }

    private DetailStorageState getNextStateFromWritable(StorageType storageType) {
        DetailStorageState detailStorageState;
        ExecutorService executorServiceBuildExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME_CHECK_WRITABLE);
        Future futureSubmit = executorServiceBuildExecutor.submit(new CheckFsDirectoryTask(this.mContext, storageType));
        try {
            try {
                if (storageType == StorageType.INTERNAL) {
                    detailStorageState = (DetailStorageState) futureSubmit.get();
                } else {
                    detailStorageState = (DetailStorageState) futureSubmit.get(5000L, TimeUnit.MILLISECONDS);
                }
            } catch (InterruptedException | ExecutionException | TimeoutException e) {
                CamLog.m78e("getNextStateFromWritable: timed out or fatal error, type = " + storageType, e);
                detailStorageState = DetailStorageState.MEMORY_ERR_TIMED_OUT;
            }
            return detailStorageState;
        } finally {
            futureSubmit.cancel(true);
            executorServiceBuildExecutor.shutdown();
        }
    }

    private class CheckFsDirectoryTask implements Callable<DetailStorageState> {
        private final Context context;
        private final StorageType storageType;

        public CheckFsDirectoryTask(Context context, StorageType storageType) {
            this.storageType = storageType;
            this.context = context;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.concurrent.Callable
        public DetailStorageState call() throws Exception {
            DetailStorageState detailStorageState = DetailStorageState.MEMORY_READY;
            if (CameraStorageManager.this.mWritableCheckResult.containsKey(this.storageType)) {
                return (DetailStorageState) CameraStorageManager.this.mWritableCheckResult.get(this.storageType);
            }
            CamLog.m81i("CheckFsDirectoryTask [" + this.storageType + "] write check : E");
            Uri documentUri = FileUtils.getDocumentUri(CameraStorageManager.this.mContext, this.storageType, "");
            if (documentUri == null) {
                detailStorageState = DetailStorageState.MEMORY_UNGRANTED;
            } else if (!FileUtils.isDirectory(this.context, documentUri)) {
                detailStorageState = DetailStorageState.MEMORY_NO_DCIM;
            } else if (!DcfPathBuilder.checkWritable(this.context, documentUri)) {
                detailStorageState = DetailStorageState.MEMORY_ERR_READ_ONLY;
            }
            CameraStorageManager.this.mWritableCheckResult.put(this.storageType, detailStorageState);
            CamLog.m81i("CheckFsDirectoryTask [" + this.storageType + "] write check : X");
            return detailStorageState;
        }
    }

    private DetailStorageState getNextStateFromRemain(long j) {
        DetailStorageState detailStorageState;
        if (j > CommonConstants.STORAGE_REMAIN_ENOUGH) {
            detailStorageState = DetailStorageState.MEMORY_READY;
        } else if (j > CommonConstants.STORAGE_REMAIN_MIN) {
            detailStorageState = DetailStorageState.MEMORY_READY_LOW;
        } else {
            detailStorageState = DetailStorageState.MEMORY_ERR_FULL;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getNextStateFromRemain() newState = " + detailStorageState);
        }
        return detailStorageState;
    }

    private void setLastStorageState(StorageType storageType, DetailStorageState detailStorageState) {
        if (CamLog.DEBUG) {
            CamLog.m77d("updateLastStorageState storage: " + storageType + " state: " + detailStorageState);
        }
        this.mLastStorageStates.put(storageType, detailStorageState);
        if (CamLog.VERBOSE) {
            logStorageState();
        }
        this.mStorageController.setStorageState(storageType, detailStorageState);
    }

    private void logStorageState() {
        if (CamLog.VERBOSE) {
            StringBuilder sb = new StringBuilder();
            Iterator<StorageType> it = this.mLastStorageStates.keySet().iterator();
            int i = 0;
            while (it.hasNext()) {
                sb.append(i + StorageUtil.COLON_CHAR + this.mLastStorageStates.get(it.next()) + " ");
                i++;
            }
            CamLog.m83v("logStorageState " + ((Object) sb));
        }
    }

    public long checkRemain(boolean z, StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("checkRemain: storage: " + storageType);
        }
        this.mStorageController.checkAndNotifyStateChanged(storageType, z);
        return this.mStorageController.getAvailableStorageSize(storageType);
    }

    public void checkAndNotifyStateChanged(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("checkAndNotifyStateChanged : " + storageType);
        }
        this.mStorageController.checkAndNotifyStateChanged(storageType, false);
    }

    private DetailStorageState getLastStorageState(StorageType storageType) {
        return this.mLastStorageStates.get(storageType);
    }

    private void updateDcfPath(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("updateDcfPath : targetStorage = " + storageType);
        }
        if (storageType != StorageType.UNKNOWN) {
            if (!this.mDcfPathBuilderMap.containsKey(storageType)) {
                this.mDcfPathBuilderMap.put(storageType, new DcfPathBuilder());
            }
            this.mDcfPathBuilderMap.get(storageType).startScan(this.mContext, storageType);
        }
    }

    public StatFs getStatFs(String str) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getStatFs: " + str);
        }
        ExecutorService executorServiceBuildExecutor = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), THREAD_NAME_CHECK_REMAIN);
        Future futureSubmit = executorServiceBuildExecutor.submit(new StorageUtil.GetStatFsTask(str));
        try {
            try {
                try {
                    try {
                        StatFs statFs = (StatFs) futureSubmit.get(3500L, TimeUnit.MILLISECONDS);
                        futureSubmit.cancel(true);
                        executorServiceBuildExecutor.shutdown();
                        return statFs;
                    } catch (ExecutionException e) {
                        CamLog.m78e("GetStatFsTask failed.", e);
                        futureSubmit.cancel(true);
                        executorServiceBuildExecutor.shutdown();
                        return null;
                    }
                } catch (TimeoutException e2) {
                    CamLog.m78e("GetStatFsTask failed.", e2);
                    futureSubmit.cancel(true);
                    executorServiceBuildExecutor.shutdown();
                    return null;
                }
            } catch (InterruptedException e3) {
                CamLog.m78e("GetStatFsTask has been interrupted.", e3);
                futureSubmit.cancel(true);
                executorServiceBuildExecutor.shutdown();
                return null;
            }
        } catch (Throwable th) {
            futureSubmit.cancel(true);
            executorServiceBuildExecutor.shutdown();
            throw th;
        }
    }

    public long updateAvailableStorageSize(StorageType storageType, long j) {
        String pathFromType = StorageUtil.getPathFromType(this.mContext, storageType);
        if (pathFromType == null) {
            CamLog.m79e("Storage is not mounted. : " + storageType);
            return 0L;
        }
        StatFs statFs = getStatFs(pathFromType);
        if (statFs == null) {
            CamLog.m79e("Failed to get StatFs: " + pathFromType);
            return 0L;
        }
        if (!StorageUtil.getVolumeState(this.mContext, storageType).equals("mounted")) {
            return 0L;
        }
        long blockSizeLong = statFs.getBlockSizeLong();
        long availableBlocksLong = statFs.getAvailableBlocksLong();
        if (CamLog.VERBOSE) {
            CamLog.m77d("getAvailableSize size: " + blockSizeLong);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getAvailableSize num: " + availableBlocksLong);
        }
        long jMax = Math.max(0L, ((blockSizeLong * availableBlocksLong) - j) / 1000);
        if (CamLog.VERBOSE) {
            CamLog.m77d("getAvailableSize total[KB]: " + jMax);
        }
        return jMax;
    }

    private boolean isReadable(StorageType storageType) {
        if (storageType == null) {
            return false;
        }
        int i = C08121.f143x71cf896b[this.mLastStorageStates.get(storageType).ordinal()];
        return i == 1 || i == 2 || i == 3 || i == 4 || i == 5;
    }

    private boolean isWritableCheckNeeded(StorageType storageType) {
        if (storageType == null) {
            return false;
        }
        int i = C08121.f143x71cf896b[this.mLastStorageStates.get(storageType).ordinal()];
        return i == 1 || i == 2 || i == 3 || i == 4;
    }

    public void release() {
        Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
        while (it.hasNext()) {
            this.mStorageUpdaterMap.get(it.next()).release();
        }
        this.mStorageController.release();
    }

    public UpdateInterval calculateNextPollingInterval(StorageType storageType) {
        return UpdateInterval.decide(this.mStorageController.getAvailableStorageSize(storageType));
    }

    public synchronized void doResume() {
        synchronized (this.mReadyStateLock) {
            this.mIsApplicationForeground = true;
        }
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            synchronized (this.mReadyStateLock) {
                if (this.mStorageController.getStorageReadyState(storageType) == Storage.StorageReadyState.SUSPENDED) {
                    changeReadyStateTo(storageType, Storage.StorageReadyState.PREPARING, UpdateRequestReason.APP_LAUNCH);
                }
            }
            this.mStorageUpdaterMap.get(storageType).setAutoUpdateEnabled(true);
        }
    }

    public synchronized void doPause() {
        synchronized (this.mReadyStateLock) {
            this.mIsApplicationForeground = false;
        }
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            synchronized (this.mReadyStateLock) {
                if (this.mStorageController.getStorageReadyState(storageType) == Storage.StorageReadyState.COMPLETED) {
                    changeReadyStateTo(storageType, Storage.StorageReadyState.SUSPENDED, UpdateRequestReason.APP_CLOSE);
                }
            }
        }
    }

    private boolean changeReadyStateTo(StorageType storageType, Storage.StorageReadyState storageReadyState, UpdateRequestReason updateRequestReason) {
        Storage.StorageReadyState storageReadyState2 = this.mStorageController.getStorageReadyState(storageType);
        if (CamLog.DEBUG) {
            CamLog.m77d("changeReadyStateTo: type = " + storageType + ", from = " + storageReadyState2 + ", to = " + storageReadyState + ", Reason = " + updateRequestReason);
        }
        int i = C08121.f145x390b18b7[storageReadyState2.ordinal()];
        boolean z = false;
        if (i != 1) {
            if (i != 2) {
                if (i == 3) {
                    if (storageReadyState == Storage.StorageReadyState.SUSPENDED) {
                        this.mStorageUpdaterMap.get(storageType).setAutoUpdateEnabled(false);
                    } else if (storageReadyState == Storage.StorageReadyState.ACCESSIBLE) {
                        requestWriteCheck(storageType, updateRequestReason);
                    }
                    z = true;
                } else if (i == 4) {
                    if (storageReadyState == Storage.StorageReadyState.SUSPENDED) {
                        this.mStorageUpdaterMap.get(storageType).setAutoUpdateEnabled(false);
                    } else if (storageReadyState == Storage.StorageReadyState.COMPLETED) {
                    }
                    z = true;
                } else if (i == 5) {
                    if (storageReadyState == Storage.StorageReadyState.SUSPENDED) {
                        this.mStorageUpdaterMap.get(storageType).setAutoUpdateEnabled(false);
                    } else if (storageReadyState == Storage.StorageReadyState.PREPARING) {
                    }
                    z = true;
                } else {
                    CamLog.m79e(storageReadyState2 + " is not supported.");
                }
            } else if (storageReadyState == Storage.StorageReadyState.PREPARING) {
                this.mStorageUpdaterMap.get(storageType).requestVolumeCheck(UpdateInterval.IMMEDIATE, updateRequestReason);
                z = true;
            }
        } else if (storageReadyState == Storage.StorageReadyState.PREPARING) {
            this.mStorageUpdaterMap.get(storageType).requestVolumeCheck(UpdateInterval.IMMEDIATE, updateRequestReason);
            z = true;
        } else if (CamLog.DEBUG) {
            throw new IllegalStateException("Incorrect state : " + storageReadyState);
        }
        if (z) {
            this.mStorageController.setStorageReadyState(storageType, storageReadyState);
            this.mStorageController.checkAndNotifyReadyStateChanged(storageType);
        }
        return z;
    }

    /* JADX INFO: renamed from: com.sonyericsson.cameracommon.storage.CameraStorageManager$1 */
    static /* synthetic */ class C08121 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$storage$CameraStorageManager$DetailStorageState */
        static final /* synthetic */ int[] f143x71cf896b;

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$storage$CameraStorageManager$UpdateRequestReason */
        static final /* synthetic */ int[] f144x72c51c46;

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$storage$Storage$StorageReadyState */
        static final /* synthetic */ int[] f145x390b18b7;

        static {
            int[] iArr = new int[Storage.StorageReadyState.values().length];
            f145x390b18b7 = iArr;
            try {
                iArr[Storage.StorageReadyState.INIT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f145x390b18b7[Storage.StorageReadyState.SUSPENDED.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f145x390b18b7[Storage.StorageReadyState.PREPARING.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f145x390b18b7[Storage.StorageReadyState.ACCESSIBLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f145x390b18b7[Storage.StorageReadyState.COMPLETED.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            int[] iArr2 = new int[DetailStorageState.values().length];
            f143x71cf896b = iArr2;
            try {
                iArr2[DetailStorageState.MEMORY_READY.ordinal()] = 1;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f143x71cf896b[DetailStorageState.MEMORY_READY_LOW.ordinal()] = 2;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f143x71cf896b[DetailStorageState.MEMORY_ERR_FULL.ordinal()] = 3;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f143x71cf896b[DetailStorageState.MEMORY_ERR_FULL_COUNT.ordinal()] = 4;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f143x71cf896b[DetailStorageState.MEMORY_ERR_READ_ONLY.ordinal()] = 5;
            } catch (NoSuchFieldError unused10) {
            }
            int[] iArr3 = new int[UpdateRequestReason.values().length];
            f144x72c51c46 = iArr3;
            try {
                iArr3[UpdateRequestReason.APP_LAUNCH.ordinal()] = 1;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f144x72c51c46[UpdateRequestReason.APP_LAUNCH_WITH_UNTRUSTED.ordinal()] = 2;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f144x72c51c46[UpdateRequestReason.RECEIVE_STORAGE_MOUNTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f144x72c51c46[UpdateRequestReason.RECEIVE_STORAGE_EJECTED.ordinal()] = 4;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f144x72c51c46[UpdateRequestReason.STORING_FAILED.ordinal()] = 5;
            } catch (NoSuchFieldError unused15) {
            }
        }
    }
}
