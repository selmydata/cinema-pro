package com.sonyericsson.cameracommon.storage;

import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class StorageWriteNotifierImpl implements Storage.StorageWriteNotifier {
    private static final String TAG = "StorageWriteNotifierImpl";
    private long mMaxIntervalCount;
    private int mProgressCount = 0;
    private final Storage mStorage;
    private final StorageController mStorageController;
    private final StorageType mStorageType;

    public StorageWriteNotifierImpl(Storage storage, StorageType storageType, int i, StorageController storageController) {
        this.mStorage = storage;
        this.mStorageType = storageType;
        this.mMaxIntervalCount = i;
        this.mStorageController = storageController;
    }

    @Override // com.sonyericsson.cameracommon.storage.Storage.StorageWriteNotifier
    public void notifyWriteStorage() {
        long availableStorageSize = this.mStorageController.getAvailableStorageSize(this.mStorageType);
        if (this.mProgressCount == 0 || availableStorageSize < CommonConstants.STORAGE_REMAIN_MIN) {
            ((StorageImpl) this.mStorage).onWriteStorage(this.mStorageType);
        }
        int i = this.mProgressCount;
        if (i >= this.mMaxIntervalCount) {
            this.mProgressCount = 0;
        } else {
            this.mProgressCount = i + 1;
            CamLog.m77d("mProgressCount is " + this.mProgressCount);
        }
    }
}
