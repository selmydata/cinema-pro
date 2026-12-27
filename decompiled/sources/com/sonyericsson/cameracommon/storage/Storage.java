package com.sonyericsson.cameracommon.storage;

import android.net.Uri;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface Storage {

    public interface OnStoreCompletedListener {
        void onStoreCompleted(Uri uri, SavingRequest savingRequest, StorageType storageType);

        void onStoreFailed(Uri uri, SavingRequest savingRequest, int i);
    }

    public enum StorageReadyState {
        INIT,
        PREPARING,
        ACCESSIBLE,
        SUSPENDED,
        COMPLETED
    }

    public interface StorageReadyStateListener {
        void onStorageReadyStateChanged(StorageType storageType, StorageReadyState storageReadyState);
    }

    public interface StorageStateListener {
        void onStorageSizeChanged(StorageType storageType, long j);

        void onStorageStateChanged(StorageType storageType, StorageState storageState, StorageReadyState storageReadyState);
    }

    public interface StorageWriteNotifier {
        void notifyWriteStorage();
    }

    void addStorageReadyStateListener(StorageReadyStateListener storageReadyStateListener);

    void addStorageStateListener(StorageStateListener storageStateListener);

    boolean canPushStoreRequest(StorageType storageType);

    StorageWriteNotifier createNotifier(StorageType storageType, int i);

    List<StorageType> getAvailableStorage();

    StorageState getCurrentState(StorageType storageType);

    long getRemainStorage(StorageType storageType);

    boolean isStorageActivated();

    boolean isStorageReadable();

    boolean isStorageReadable(StorageType storageType);

    void registerStoreCompletedListener(OnStoreCompletedListener onStoreCompletedListener);

    void removeStorageReadyStateListener(StorageReadyStateListener storageReadyStateListener);

    void removeStorageStateListener(StorageStateListener storageStateListener);

    boolean requestStore(SavingRequest savingRequest, StorageType storageType, OnStoreCompletedListener onStoreCompletedListener);

    void unregisterStoreCompletedListener(OnStoreCompletedListener onStoreCompletedListener);

    public enum StorageState {
        REMOVED(CameraStorageManager.DetailStorageState.MEMORY_NO_MEMORY_CARD),
        AVAILABLE(CameraStorageManager.DetailStorageState.MEMORY_READY),
        AVAILABLE_NEAR_FULL(CameraStorageManager.DetailStorageState.MEMORY_READY_LOW),
        UNAVAILABLE(CameraStorageManager.DetailStorageState.MEMORY_ERR_ACCESS, CameraStorageManager.DetailStorageState.MEMORY_ERR_FORMAT, CameraStorageManager.DetailStorageState.MEMORY_ERR_SHARED, CameraStorageManager.DetailStorageState.MEMORY_NO_DCIM),
        READ_ONLY(CameraStorageManager.DetailStorageState.MEMORY_ERR_READ_ONLY),
        FULL(CameraStorageManager.DetailStorageState.MEMORY_ERR_FULL, CameraStorageManager.DetailStorageState.MEMORY_ERR_FULL_COUNT),
        CORRUPT(CameraStorageManager.DetailStorageState.MEMORY_ERR_TIMED_OUT),
        UNGRANTED(CameraStorageManager.DetailStorageState.MEMORY_UNGRANTED);

        private final List<CameraStorageManager.DetailStorageState> mDetailStateList;

        StorageState(CameraStorageManager.DetailStorageState... detailStorageStateArr) {
            this.mDetailStateList = Collections.unmodifiableList(Arrays.asList(detailStorageStateArr));
        }

        public static StorageState getState(CameraStorageManager.DetailStorageState detailStorageState) {
            for (StorageState storageState : values()) {
                Iterator<CameraStorageManager.DetailStorageState> it = storageState.mDetailStateList.iterator();
                while (it.hasNext()) {
                    if (detailStorageState.equals(it.next())) {
                        return storageState;
                    }
                }
            }
            return UNAVAILABLE;
        }

        public boolean isWritable() {
            return this == AVAILABLE || this == AVAILABLE_NEAR_FULL;
        }
    }
}
