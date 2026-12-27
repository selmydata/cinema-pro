package com.sonymobile.cinemapro.status;

import android.content.ContentValues;
import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.status.CameraStatusValue;
import com.sonymobile.cinemapro.util.CameraExtensionServiceUtil;

/* JADX INFO: loaded from: classes.dex */
public abstract class CameraStatusPublisher<T extends CameraStatusValue> {
    private static final String PACKAGE = "com.sonymobile.cameracommon";
    private static final String TAG = "CameraStatusPublisher";
    private static volatile int sCameraCommonVersion = -1;
    private final ContentValues mContentValues = new ContentValues();
    private final Context mContext;

    public abstract CameraStatusPublisher<T> putDefaultAll();

    CameraStatusPublisher(Context context) {
        this.mContext = context;
        if (sCameraCommonVersion < 0) {
            sCameraCommonVersion = getCameraCommonVersion(context.getPackageManager());
        }
    }

    public CameraStatusPublisher<T> put(T t) {
        if (t != null && getCameraCommonVersion() >= t.minRequiredVersion()) {
            t.putInto(this.mContentValues, keyPrefix());
            if (CamLog.VERBOSE) {
                CamLog.m77d("### ### ### key/value: " + keyPrefix() + t.getKey() + " / " + t.getValueForDebug());
            }
        }
        return this;
    }

    public void publish() {
        publish(this.mContentValues);
    }

    private static void publish(ContentValues contentValues) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("### ### ### publish() start");
        }
        CameraExtensionServiceUtil.getInstance().updateCameraStatus(contentValues);
        if (CamLog.VERBOSE) {
            CamLog.m77d("### ### ### publish() end");
        }
    }

    protected String keyPrefix() {
        return "";
    }

    protected int getCameraCommonVersion() {
        return sCameraCommonVersion;
    }

    private static int getCameraCommonVersion(PackageManager packageManager) {
        try {
            PackageInfo packageInfo = packageManager.getPackageInfo(PACKAGE, 0);
            if (packageInfo != null) {
                return packageInfo.versionCode;
            }
        } catch (PackageManager.NameNotFoundException unused) {
            CamLog.m79e("com.sonymobile.cameracommon package doesn't exist.");
        }
        return 0;
    }
}
