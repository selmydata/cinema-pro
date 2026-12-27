package com.sonyericsson.cameracommon.utility;

import android.content.Context;
import android.os.UserManager;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class RecordingUtil {
    private static final String DISALLOW_RECORD_AUDIO = "no_record_audio";
    public static final String TAG = "RecordingUtil";
    public static final int UPDATE_REMAIN_INTERVAL = 10;
    public static final int VIDEO_PROGRESS_BAR_UPDATE_INTERVAL = 100;
    public static final int VIDEO_REC_TIME_UPDATE_INTERVAL_MILLIS = 50;

    public static long getDurationMillsFromAverage(long j, long j2) {
        long jMax = Math.max(0L, (long) Math.floor((j * 60.0d) / j2));
        long j3 = 1000 * jMax;
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMaxDuration: available storage size[kbyte]: " + j);
            CamLog.m77d("getMaxDuration: current video size average file size[kbyte/min]: " + j2);
            CamLog.m77d("getMaxDuration: calculated max duration sec: " + jMax);
        }
        return j3;
    }

    public static long getRecordableSizeKBytes(Storage storage, StorageType storageType) {
        long remainStorage = storage.getRemainStorage(storageType) - 285000;
        if (remainStorage < 0) {
            return 0L;
        }
        return remainStorage;
    }

    public static boolean isAudioPolicyActive(Context context) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("isAudioPolicyActive: Android N or later");
        }
        UserManager userManager = (UserManager) context.getSystemService(UserManager.class);
        if (userManager == null) {
            return false;
        }
        return userManager.hasUserRestriction(DISALLOW_RECORD_AUDIO);
    }
}
