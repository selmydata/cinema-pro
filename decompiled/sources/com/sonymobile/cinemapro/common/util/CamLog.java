package com.sonymobile.cinemapro.common.util;

import android.os.Build;
import android.util.Log;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public class CamLog {
    public static final boolean DEBUG;
    private static final String GLOBAL_TAG = "CinemaPro";
    public static final boolean IS_TIME_DEBUG = false;
    public static final boolean VERBOSE;

    static {
        boolean zEquals = Build.TYPE.equals("userdebug");
        DEBUG = zEquals;
        VERBOSE = zEquals && Log.isLoggable(GLOBAL_TAG, 2);
    }

    /* JADX INFO: renamed from: v */
    public static void m83v(String... strArr) {
        if (VERBOSE) {
            Log.v(GLOBAL_TAG, makeLogStringWithLongInfo(strArr));
        }
    }

    /* JADX INFO: renamed from: v */
    public static void m82v(String str, Throwable th) {
        if (VERBOSE) {
            Log.v(GLOBAL_TAG, makeLogStringWithLongInfo(str), th);
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m77d(String... strArr) {
        if (DEBUG || Log.isLoggable(GLOBAL_TAG, 3)) {
            Log.d(GLOBAL_TAG, makeLogStringWithLongInfo(strArr));
        }
    }

    /* JADX INFO: renamed from: d */
    public static void m76d(String str, Throwable th) {
        if (DEBUG || Log.isLoggable(GLOBAL_TAG, 3)) {
            Log.d(GLOBAL_TAG, makeLogStringWithLongInfo(str), th);
        }
    }

    /* JADX INFO: renamed from: i */
    public static void m81i(String... strArr) {
        Log.i(GLOBAL_TAG, makeLogStringWithShortInfo(strArr));
    }

    /* JADX INFO: renamed from: i */
    public static void m80i(String str, Throwable th) {
        Log.i(GLOBAL_TAG, makeLogStringWithShortInfo(str), th);
    }

    /* JADX INFO: renamed from: w */
    public static void m85w(String... strArr) {
        Log.w(GLOBAL_TAG, makeLogStringWithShortInfo(strArr));
    }

    /* JADX INFO: renamed from: w */
    public static void m84w(String str, Throwable th) {
        Log.w(GLOBAL_TAG, makeLogStringWithShortInfo(str), th);
    }

    /* JADX INFO: renamed from: e */
    public static void m79e(String... strArr) {
        Log.e(GLOBAL_TAG, makeLogStringWithShortInfo(strArr));
    }

    /* JADX INFO: renamed from: e */
    public static void m78e(String str, Throwable th) {
        Log.e(GLOBAL_TAG, makeLogStringWithShortInfo(str), th);
    }

    private static String makeLogStringWithLongInfo(String... strArr) {
        StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[4];
        StringBuilder sb = new StringBuilder();
        appendTag(sb, stackTraceElement);
        appendTraceInfo(sb, stackTraceElement);
        for (String str : strArr) {
            sb.append(str);
        }
        return sb.toString();
    }

    private static String makeLogStringWithShortInfo(String... strArr) {
        StackTraceElement stackTraceElement = Thread.currentThread().getStackTrace()[4];
        StringBuilder sb = new StringBuilder();
        appendTag(sb, stackTraceElement);
        for (String str : strArr) {
            sb.append(str);
        }
        return sb.toString();
    }

    private static void appendTag(StringBuilder sb, StackTraceElement stackTraceElement) {
        sb.append('[');
        sb.append(suppressFileExtension(stackTraceElement.getFileName()));
        sb.append("] ");
    }

    private static void appendTraceInfo(StringBuilder sb, StackTraceElement stackTraceElement) {
        sb.append(stackTraceElement.getMethodName());
        sb.append(StorageUtil.COLON_CHAR);
        sb.append(stackTraceElement.getLineNumber());
        sb.append(" ");
    }

    private static String suppressFileExtension(String str) {
        int iLastIndexOf = str.lastIndexOf(46);
        return (iLastIndexOf <= 0 || iLastIndexOf >= str.length()) ? str : str.substring(0, iLastIndexOf);
    }
}
