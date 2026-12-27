package com.sonyericsson.cameracommon.utility;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Rect;
import android.view.MotionEvent;
import android.view.View;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.text.Bidi;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class CommonUtility {
    private static final String CTA_PACKAGE_NAME = "com.sonymobile.cta";
    public static final String TAG = "CommonUtility";
    private static final String WRITE_MEDIA_STORAGE = "android.permission.WRITE_MEDIA_STORAGE";

    public enum ApplicationType {
        SYSTEM,
        UPDATED_SYSTEM_APP,
        OTHER
    }

    public static List<ResolveInfo> removeExcludeItemsFromList(List<ResolveInfo> list, List<String> list2) {
        ArrayList arrayList = new ArrayList(list);
        for (ResolveInfo resolveInfo : list) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("package :" + resolveInfo.activityInfo.packageName);
            }
            Iterator<String> it = list2.iterator();
            while (it.hasNext()) {
                if (it.next().equals(resolveInfo.activityInfo.packageName)) {
                    arrayList.remove(resolveInfo);
                    break;
                }
            }
        }
        return arrayList;
    }

    public static boolean isMirroringRequired(Context context) {
        if (context == null) {
            return false;
        }
        return new Bidi(context.getResources().getString(-1), -2).isRightToLeft();
    }

    public static boolean isActivityAvailable(Context context, Intent intent) {
        if (intent.resolveActivity(context.getPackageManager()) != null) {
            return true;
        }
        CamLog.m85w("isActivityAvailable: false : " + intent);
        return false;
    }

    public static boolean isSystemApp(Context context) {
        return !getApplicationType(context).equals(ApplicationType.OTHER);
    }

    public static boolean isCoreCameraApp(Context context) {
        return "com.sonymobile.cinemapro".equals(context.getPackageName());
    }

    public static boolean isPermissionGranted(Context context, String str) {
        return context.getPackageManager().checkPermission(str, context.getPackageName()) == 0;
    }

    public static boolean shouldStorageForceInternal(Context context) {
        return (isPermissionGranted(context, WRITE_MEDIA_STORAGE) && isSystemApp(context)) ? false : true;
    }

    private static ApplicationType getApplicationType(Context context) {
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                PackageInfo packageInfo = packageManager.getPackageInfo(context.getPackageName(), PackageManager.PackageInfoFlags.of(0L));
                if (packageInfo != null && packageInfo.applicationInfo != null) {
                    int i = packageInfo.applicationInfo.flags;
                    if ((i & 128) != 0) {
                        return ApplicationType.UPDATED_SYSTEM_APP;
                    }
                    if ((i & 1) != 0) {
                        return ApplicationType.SYSTEM;
                    }
                    return ApplicationType.OTHER;
                }
                CamLog.m85w("Can't get packeage info. assume user app.");
                return ApplicationType.OTHER;
            }
            CamLog.m85w("Can't get packeage manager. assume user app.");
            return ApplicationType.OTHER;
        } catch (PackageManager.NameNotFoundException unused) {
            CamLog.m85w("Can't get packeage info. assume user app.");
            return ApplicationType.OTHER;
        }
    }

    public static boolean isEventContainedInView(View view, MotionEvent motionEvent) {
        int[] iArr = new int[2];
        view.getLocationOnScreen(iArr);
        int i = iArr[0];
        return new Rect(i, iArr[1], view.getWidth() + i, iArr[1] + view.getHeight()).contains((int) motionEvent.getRawX(), (int) motionEvent.getRawY());
    }

    public static String removeFileExtension(String str) {
        int iLastIndexOf = str.lastIndexOf(46);
        return (iLastIndexOf == -1 || iLastIndexOf == 0) ? str : str.substring(0, iLastIndexOf);
    }

    public static String getFileExtension(String str) {
        int iLastIndexOf;
        if (str == null || (iLastIndexOf = str.lastIndexOf(46)) == -1 || iLastIndexOf == 0) {
            return null;
        }
        return str.substring(iLastIndexOf);
    }

    public static boolean sameStrings(String str, String str2) {
        if (str == null) {
            return str2 == null;
        }
        return str.equals(str2);
    }

    public static boolean isCtaPackageInstalled(Context context) {
        try {
            PackageManager packageManager = context.getPackageManager();
            if (packageManager != null) {
                packageManager.getPackageInfo(CTA_PACKAGE_NAME, PackageManager.PackageInfoFlags.of(0L));
                return true;
            }
        } catch (PackageManager.NameNotFoundException unused) {
        }
        return false;
    }
}
