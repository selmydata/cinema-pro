package com.sonyericsson.cameracommon.storage;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class StorageController {
    public static final String TAG = "StorageController";
    protected Map<StorageType, Storage.StorageReadyState> mLatestCheckedStorageReadyState;
    protected Map<StorageType, Storage.StorageState> mLatestCheckedStorageState;
    protected Map<StorageType, Storage.StorageReadyState> mStorageReadyStateMap;
    protected Map<StorageType, Storage.StorageState> mStorageStatus;
    protected Map<StorageType, Long> mAvailableSizeList = new ConcurrentHashMap();
    private final List<Storage.StorageStateListener> mStateListeners = Collections.synchronizedList(new LinkedList());
    private final List<Storage.StorageReadyStateListener> mReadyStateListeners = Collections.synchronizedList(new LinkedList());

    public StorageController() {
        this.mStorageStatus = null;
        this.mStorageReadyStateMap = null;
        this.mLatestCheckedStorageState = null;
        this.mLatestCheckedStorageReadyState = null;
        this.mLatestCheckedStorageReadyState = new ConcurrentHashMap();
        this.mLatestCheckedStorageState = new ConcurrentHashMap();
        this.mStorageReadyStateMap = new ConcurrentHashMap();
        Iterator<StorageType> it = StorageUtil.getMountableStorageTypes().iterator();
        while (it.hasNext()) {
            setStorageReadyState(it.next(), Storage.StorageReadyState.INIT);
        }
        this.mStorageStatus = new ConcurrentHashMap();
    }

    public void addStorageListener(Storage.StorageStateListener storageStateListener) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("addStorageListener: " + storageStateListener.getClass().getSimpleName());
        }
        if (this.mStateListeners.contains(storageStateListener)) {
            return;
        }
        this.mStateListeners.add(storageStateListener);
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            storageStateListener.onStorageStateChanged(storageType, getStorageState(storageType), this.mStorageReadyStateMap.get(storageType));
            storageStateListener.onStorageSizeChanged(storageType, this.mAvailableSizeList.get(storageType).longValue());
        }
    }

    public void removeStorageListener(Storage.StorageStateListener storageStateListener) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("removeStorageListener: " + storageStateListener.getClass().getSimpleName());
        }
        if (this.mStateListeners.contains(storageStateListener)) {
            this.mStateListeners.remove(storageStateListener);
        }
    }

    public void addStorageReadyStateListener(Storage.StorageReadyStateListener storageReadyStateListener) {
        if (CamLog.DEBUG) {
            CamLog.m77d("addStorageReadyStateListener: " + storageReadyStateListener.getClass().getSimpleName());
        }
        if (this.mReadyStateListeners.contains(storageReadyStateListener)) {
            return;
        }
        this.mReadyStateListeners.add(storageReadyStateListener);
        for (StorageType storageType : StorageUtil.getMountableStorageTypes()) {
            storageReadyStateListener.onStorageReadyStateChanged(storageType, this.mStorageReadyStateMap.get(storageType));
        }
    }

    public void removeStorageReadyStateListener(Storage.StorageReadyStateListener storageReadyStateListener) {
        if (CamLog.DEBUG) {
            CamLog.m77d("removeStorageReadyStateListener: " + storageReadyStateListener.getClass().getSimpleName());
        }
        if (this.mReadyStateListeners.contains(storageReadyStateListener)) {
            this.mReadyStateListeners.remove(storageReadyStateListener);
        }
    }

    public void setStorageState(StorageType storageType, CameraStorageManager.DetailStorageState detailStorageState) {
        if (StorageUtil.getMountableStorageTypes().contains(storageType)) {
            Storage.StorageState state = Storage.StorageState.getState(detailStorageState);
            if (CamLog.VERBOSE) {
                CamLog.m77d("update storage: " + storageType + ", " + state + ", detail:" + detailStorageState);
            }
            this.mStorageStatus.put(storageType, state);
        }
    }

    public void setStorageReadyState(StorageType storageType, Storage.StorageReadyState storageReadyState) {
        if (CamLog.DEBUG) {
            CamLog.m77d("setStorageReadyState[" + storageType + "] From " + getStorageReadyState(storageType) + " to " + storageReadyState);
        }
        this.mStorageReadyStateMap.put(storageType, storageReadyState);
    }

    public void checkAndNotifyStateChanged(StorageType storageType, boolean z) {
        Storage.StorageState storageState = this.mStorageStatus.get(storageType);
        if (storageState != null && (this.mLatestCheckedStorageState.get(storageType) != storageState || z)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("checked: " + storageType + ", before: " + this.mLatestCheckedStorageState.get(storageType) + ", after: " + storageState + ", forceUpdate: " + z);
            }
            this.mLatestCheckedStorageState.put(storageType, storageState);
            notifyStateChanged(storageType);
        }
        notifyAvailableSize(storageType, this.mAvailableSizeList.get(storageType).longValue());
    }

    public void checkAndNotifyReadyStateChanged(StorageType storageType) {
        Storage.StorageReadyState storageReadyState = this.mStorageReadyStateMap.get(storageType);
        if (this.mLatestCheckedStorageReadyState.get(storageType) != storageReadyState) {
            this.mLatestCheckedStorageReadyState.put(storageType, storageReadyState);
            notifyReadyStateChanged(storageType, storageReadyState);
        }
    }

    private void notifyStateChanged(StorageType storageType) {
        Storage.StorageState storageState = getStorageState(storageType);
        Storage.StorageReadyState storageReadyState = getStorageReadyState(storageType);
        if (CamLog.DEBUG) {
            CamLog.m77d("notifyStateChanged: storageType = " + storageType + ", State = " + storageState + ", readyState = " + storageReadyState);
        }
        if (storageReadyState.compareTo(Storage.StorageReadyState.ACCESSIBLE) < 0) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Storage is not checked yet");
            }
        } else {
            for (int i = 0; i < this.mStateListeners.size(); i++) {
                Storage.StorageStateListener storageStateListener = this.mStateListeners.get(i);
                if (storageStateListener != null) {
                    storageStateListener.onStorageStateChanged(storageType, storageState, storageReadyState);
                }
            }
        }
    }

    private void notifyAvailableSize(StorageType storageType, long j) {
        for (int i = 0; i < this.mStateListeners.size(); i++) {
            Storage.StorageStateListener storageStateListener = this.mStateListeners.get(i);
            if (storageStateListener != null) {
                storageStateListener.onStorageSizeChanged(storageType, j);
            }
        }
    }

    private void notifyReadyStateChanged(StorageType storageType, Storage.StorageReadyState storageReadyState) {
        if (CamLog.DEBUG) {
            CamLog.m77d("notifyReadyStateChanged storageType = " + storageType + ", State = " + storageReadyState);
        }
        for (int i = 0; i < this.mReadyStateListeners.size(); i++) {
            Storage.StorageReadyStateListener storageReadyStateListener = this.mReadyStateListeners.get(i);
            if (storageReadyStateListener != null) {
                storageReadyStateListener.onStorageReadyStateChanged(storageType, storageReadyState);
            }
        }
    }

    public void release() {
        this.mStateListeners.clear();
        if (CamLog.DEBUG) {
            CamLog.m77d("Notify to listener to be uninitialized Storage!!!");
        }
        this.mReadyStateListeners.clear();
    }

    public Storage.StorageState getStorageState(StorageType storageType) {
        return this.mStorageStatus.get(storageType);
    }

    Storage.StorageReadyState getStorageReadyState(StorageType storageType) {
        return this.mStorageReadyStateMap.get(storageType);
    }

    public void setAvailableStorageSize(StorageType storageType, long j) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setAvailableStorageSize: size = " + j + " type : " + storageType);
        }
        this.mAvailableSizeList.put(storageType, Long.valueOf(j));
    }

    public long getAvailableStorageSize(StorageType storageType) {
        if (this.mAvailableSizeList.containsKey(storageType)) {
            return this.mAvailableSizeList.get(storageType).longValue();
        }
        return 0L;
    }
}
