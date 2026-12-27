package com.sonymobile.cinemapro.common.util;

import android.app.Activity;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.PermissionGroupInfo;
import android.text.TextUtils;
import androidx.core.app.ActivityCompat;
import androidx.core.content.ContextCompat;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class PermissionUtils {
    public static final int REQUEST_GRANT_STORAGE_PERMISSION = 101;
    private static final String[] STORAGE_PERMISSIONS;
    private static final HashMap<String, String> mPermissionsGroupMap;

    static {
        HashMap<String, String> map = new HashMap<>();
        mPermissionsGroupMap = map;
        map.put("android.permission.WRITE_EXTERNAL_STORAGE", "android.permission-group.STORAGE");
        map.put("android.permission.READ_EXTERNAL_STORAGE", "android.permission-group.STORAGE");
        map.put("android.permission.READ_MEDIA_IMAGES", "android.permission-group.STORAGE");
        map.put("android.permission.READ_MEDIA_VIDEO", "android.permission-group.STORAGE");
        map.put("android.permission.POST_NOTIFICATIONS", "android.permission-group.NOTIFICATIONS");
        STORAGE_PERMISSIONS = getStoragePermissions();
    }

    private static String[] getStoragePermissions() {
        return new String[]{"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    }

    public static boolean hasStoragePermission(Context context) {
        for (String str : STORAGE_PERMISSIONS) {
            if (ContextCompat.checkSelfPermission(context, str) != 0) {
                return false;
            }
        }
        return true;
    }

    public static void requestStoragePermission(Activity activity, int i) {
        ActivityCompat.requestPermissions(activity, STORAGE_PERMISSIONS, i);
    }

    public static boolean hasNotificationPermission(Context context) {
        return ContextCompat.checkSelfPermission(context, "android.permission.POST_NOTIFICATIONS") == 0;
    }

    public static void requestNotificationPermission(Activity activity, int i) {
        ActivityCompat.requestPermissions(activity, new String[]{"android.permission.POST_NOTIFICATIONS"}, i);
    }

    public static String getStoragePermissionName(Context context, String str) {
        String str2 = mPermissionsGroupMap.get(str);
        PackageManager packageManager = context.getPackageManager();
        try {
            PermissionGroupInfo permissionGroupInfo = packageManager.getPermissionGroupInfo(str2, 128);
            if (permissionGroupInfo == null) {
                return "";
            }
            CharSequence charSequenceLoadLabel = permissionGroupInfo.loadLabel(packageManager);
            if (TextUtils.isEmpty(charSequenceLoadLabel)) {
                return "";
            }
            return charSequenceLoadLabel.toString();
        } catch (PackageManager.NameNotFoundException e) {
            CamLog.m79e("getStoragePermissionName(): " + e);
            return "";
        }
    }
}
