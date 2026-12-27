package com.sonyericsson.cameracommon.utility;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import com.sonyericsson.cameracommon.activity.RequestPermissionActivity;
import com.sonyericsson.cameracommon.intent.IntentConstants;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PermissionsUtil {
    private static final String[] REQUESTED_STARTUP_PERMISSIONS = {"android.permission.CAMERA", "android.permission.RECORD_AUDIO", "android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    public static final String TAG = "PermissionsUtil";

    public static boolean checkAndRequestSelfPermissions(Activity activity, int i, int i2, String[] strArr) {
        if (strArr != null && strArr.length != 0) {
            ArrayList<String> arrayList = new ArrayList<>();
            getSelfPermissions(activity, strArr, null, arrayList);
            if (arrayList.size() > 0) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("start RequestPermissionActivity");
                }
                Intent intent = new Intent(activity, (Class<?>) RequestPermissionActivity.class);
                intent.putStringArrayListExtra(IntentConstants.EXTRA_PERMISSIONS_LIST, arrayList);
                intent.putExtra(IntentConstants.EXTRA_PERMISSIONS_THEME_RES_ID, i);
                activity.startActivityForResult(intent, i2);
                return true;
            }
        }
        return false;
    }

    public static boolean checkAndRequestSelfPermissions(Activity activity, int i, String[] strArr) {
        return checkAndRequestSelfPermissions(activity, 0, i, strArr);
    }

    private static void getSelfPermissions(Context context, String[] strArr, List<String> list, List<String> list2) {
        for (String str : strArr) {
            if (context.checkSelfPermission(str) != 0) {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("permission denied:" + str);
                }
                if (list2 != null) {
                    list2.add(str);
                }
            } else {
                if (CamLog.VERBOSE) {
                    CamLog.m77d("permission allowed:" + str);
                }
                if (list != null) {
                    list.add(str);
                }
            }
        }
    }

    public static boolean arePermissionsGranted(Context context, String[] strArr) {
        for (String str : strArr) {
            if (context.checkSelfPermission(str) != 0) {
                return false;
            }
        }
        return true;
    }

    public static boolean arePermissionsGranted(Context context) {
        return arePermissionsGranted(context, REQUESTED_STARTUP_PERMISSIONS);
    }
}
