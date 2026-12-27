package com.sonyericsson.cameracommon.storage;

import android.net.Uri;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingResult;
import com.sonyericsson.cameracommon.mediasaving.StoreDataResult;
import com.sonyericsson.cameracommon.mediasaving.takenstatus.TakenStatusCommon;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.lang.ref.WeakReference;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public abstract class SavingRequest {
    public static final String TAG = "SavingRequest";
    public final TakenStatusCommon common;
    private boolean mFinalRequest = true;
    public boolean mIsNecessaryMediaUpload = false;

    public SavingRequest(TakenStatusCommon takenStatusCommon) {
        this.common = takenStatusCommon;
    }

    public SavingRequest(SavingRequest savingRequest) {
        this.common = new TakenStatusCommon(savingRequest.common);
    }

    public void setIsNecessaryMediaUpload(boolean z) {
        this.mIsNecessaryMediaUpload = z;
    }

    public boolean getIsNecessaryMediaUpload() {
        return this.mIsNecessaryMediaUpload;
    }

    public SavingRequest(SavingRequest savingRequest, int i) {
        TakenStatusCommon takenStatusCommon = new TakenStatusCommon(savingRequest.common.mDateTaken, i, savingRequest.common.location, savingRequest.common.width, savingRequest.common.height, savingRequest.common.mimeType, savingRequest.common.fileExtension, savingRequest.common.savedFileType, savingRequest.common.mStorageType, savingRequest.common.mRelativeFilePath, savingRequest.common.cropValue, savingRequest.common.addToMediaStore);
        this.common = takenStatusCommon;
        takenStatusCommon.mCallbacks = savingRequest.common.mCallbacks;
    }

    public void addCallback(Storage.OnStoreCompletedListener onStoreCompletedListener) {
        Iterator<WeakReference<Storage.OnStoreCompletedListener>> it = this.common.mCallbacks.iterator();
        while (it.hasNext()) {
            if (it.next().get() == onStoreCompletedListener) {
                return;
            }
        }
        this.common.mCallbacks.add(new WeakReference<>(onStoreCompletedListener));
    }

    public int getRequestId() {
        return this.common.mRequestId;
    }

    public void setRequestId(int i) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setRequestId: " + i);
        }
        this.common.mRequestId = i;
    }

    void setStorageType(StorageType storageType) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("storageType: " + storageType);
        }
        this.common.mStorageType = storageType;
    }

    public StorageType getStorageType() {
        return this.common.mStorageType;
    }

    public String getRelativeFilePath() {
        return this.common.mRelativeFilePath;
    }

    public void setRelativeFilePath(String str) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("relativeFilePath: " + str);
        }
        this.common.mRelativeFilePath = str;
    }

    public long getDateTaken() {
        return this.common.mDateTaken;
    }

    public void setDateTaken(long j) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getDateTaken: " + j);
        }
        this.common.mDateTaken = j;
    }

    public void setFinalInSavingGroup(boolean z) {
        this.mFinalRequest = z;
    }

    public boolean isFinalInSavingGroup() {
        return this.mFinalRequest;
    }

    public void notifyStoreFailed(MediaSavingResult mediaSavingResult) {
        Storage.OnStoreCompletedListener onStoreCompletedListener;
        StoreDataResult storeDataResult = new StoreDataResult(MediaSavingResult.FAIL, Uri.EMPTY, this);
        Iterator<WeakReference<Storage.OnStoreCompletedListener>> it = this.common.mCallbacks.iterator();
        while (it.hasNext() && (onStoreCompletedListener = it.next().get()) != null) {
            onStoreCompletedListener.onStoreFailed(storeDataResult.uri, storeDataResult.savingRequest, mediaSavingResult.mResultCode);
        }
    }

    public void notifyStoreResult(StoreDataResult storeDataResult) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("notifyStoreResult E");
        }
        Iterator<WeakReference<Storage.OnStoreCompletedListener>> it = this.common.mCallbacks.iterator();
        while (it.hasNext()) {
            Storage.OnStoreCompletedListener onStoreCompletedListener = it.next().get();
            if (onStoreCompletedListener == null) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("notifyStoreResult X - 1");
                    return;
                }
                return;
            } else if (storeDataResult.isSuccess()) {
                onStoreCompletedListener.onStoreCompleted(storeDataResult.uri, storeDataResult.savingRequest, storeDataResult.savingRequest.getStorageType());
            } else {
                onStoreCompletedListener.onStoreFailed(storeDataResult.uri, storeDataResult.savingRequest, storeDataResult.getResultCode());
            }
        }
    }

    public void log() {
        this.common.log();
    }
}
