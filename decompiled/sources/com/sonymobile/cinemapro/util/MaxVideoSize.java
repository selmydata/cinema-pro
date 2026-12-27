package com.sonymobile.cinemapro.util;

import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.utility.RecordingUtil;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class MaxVideoSize {
    private static final long MAX_FILE_SIZE_BYTES = 256000000000L;
    private static final long MAX_RECORDING_DURATION_IN_MILLIS = 21600000;
    public static final String TAG = "MaxVideoSize";
    private long mMaxDurationMillis;
    private long mMaxFileSizeBytes;

    public int getMaxDuration() {
        return (int) this.mMaxDurationMillis;
    }

    public long getMaxFileSize() {
        return this.mMaxFileSizeBytes;
    }

    private void setMaxDurationMillis(long j) {
        if (j > 2147483647L) {
            j = 2147483647L;
        }
        this.mMaxDurationMillis = j;
    }

    private void setMaxFileSizeBytes(long j) {
        this.mMaxFileSizeBytes = j;
    }

    public static MaxVideoSize create(Storage storage, StorageType storageType) {
        long jMin = Math.min(RecordingUtil.getRecordableSizeKBytes(storage, storageType), 256000000L);
        MaxVideoSize maxVideoSizeCreateMaxVideoSize = createMaxVideoSize(jMin);
        if (CamLog.VERBOSE) {
            CamLog.m77d("Recordable storage size(kbytes): " + jMin);
            CamLog.m77d("Modified max size(bytes): " + maxVideoSizeCreateMaxVideoSize.mMaxFileSizeBytes);
            CamLog.m77d("Modified max duration(millisecs): " + maxVideoSizeCreateMaxVideoSize.mMaxDurationMillis);
        }
        return maxVideoSizeCreateMaxVideoSize;
    }

    private static MaxVideoSize createMaxVideoSize(long j) {
        MaxVideoSize maxVideoSize = new MaxVideoSize();
        maxVideoSize.setMaxDurationMillis(MAX_RECORDING_DURATION_IN_MILLIS);
        maxVideoSize.setMaxFileSizeBytes(j * 1000);
        return maxVideoSize;
    }
}
