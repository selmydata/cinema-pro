package com.sonyericsson.cameracommon.mediasaving.takenstatus;

import android.location.Location;
import com.sonyericsson.cameracommon.storage.SavingTaskManager;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TakenStatusCommon {
    public static final String TAG = "TakenStatusCommon";
    public final boolean addToMediaStore;
    public final String cropValue;
    public final String fileExtension;
    public final int height;
    public final Location location;
    public List<WeakReference<Storage.OnStoreCompletedListener>> mCallbacks;
    public long mDateTaken;
    public String mRelativeFilePath;
    public int mRequestId;
    public StorageType mStorageType;
    public final String mimeType;
    public int orientation;
    public final SavingTaskManager.SavedFileType savedFileType;
    public final int width;

    public TakenStatusCommon(long j, int i, Location location, int i2, int i3, String str, String str2, SavingTaskManager.SavedFileType savedFileType, StorageType storageType, String str3, String str4, boolean z) {
        this.mRequestId = -1;
        this.mDateTaken = 0L;
        this.mCallbacks = new ArrayList();
        this.mDateTaken = j;
        this.orientation = i;
        this.location = location;
        this.width = i2;
        this.height = i3;
        this.mimeType = str;
        this.fileExtension = str2;
        this.savedFileType = savedFileType;
        this.mStorageType = storageType;
        this.mRelativeFilePath = str3;
        this.cropValue = str4;
        this.addToMediaStore = z;
    }

    public TakenStatusCommon(TakenStatusCommon takenStatusCommon) {
        this.mRequestId = -1;
        this.mDateTaken = 0L;
        this.mCallbacks = new ArrayList();
        this.mRequestId = takenStatusCommon.mRequestId;
        this.mDateTaken = takenStatusCommon.mDateTaken;
        this.orientation = takenStatusCommon.orientation;
        this.location = takenStatusCommon.location;
        this.width = takenStatusCommon.width;
        this.height = takenStatusCommon.height;
        this.mimeType = takenStatusCommon.mimeType;
        this.fileExtension = takenStatusCommon.fileExtension;
        this.savedFileType = takenStatusCommon.savedFileType;
        this.mStorageType = takenStatusCommon.mStorageType;
        this.mRelativeFilePath = takenStatusCommon.mRelativeFilePath;
        this.mCallbacks = takenStatusCommon.mCallbacks;
        this.cropValue = takenStatusCommon.cropValue;
        this.addToMediaStore = takenStatusCommon.addToMediaStore;
    }

    public void log() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("RequestId          : " + this.mRequestId);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("DateTaken          : " + this.mDateTaken);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Orientation        : " + this.orientation);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Location           : " + this.location);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Width, Height      : " + this.width + ", " + this.height);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("MimeType           : " + this.mimeType);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("FileExtension      : " + this.fileExtension);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("StorageType        : " + this.mStorageType);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("FilePath           : " + this.mRelativeFilePath);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("Callbacks          : " + this.mCallbacks);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("SavedFileType      : " + this.savedFileType);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("CropValue          : " + this.cropValue);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("AddToMediaStore    : " + this.addToMediaStore);
        }
    }
}
