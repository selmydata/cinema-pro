package com.sonyericsson.album.video.common;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class Logger {
    public static final String APP_TAG = "SemcVideoPlayer";
    private static final String COLON = ":";
    private static final String DOT_SPACE = ". ";
    private static final int STACK_INDEX = 5;

    private Logger() {
    }

    private static StackTraceElement getCurrentStackElementAt(int i) {
        return Thread.currentThread().getStackTrace()[i];
    }

    private static String makeLogString(String str) {
        StackTraceElement currentStackElementAt = getCurrentStackElementAt(5);
        return currentStackElementAt.getFileName() + ":" + currentStackElementAt.getLineNumber() + DOT_SPACE + str;
    }

    /* JADX INFO: renamed from: i */
    public static void m68i(String str) {
        Log.i(APP_TAG, makeLogString(str));
    }

    /* JADX INFO: renamed from: d */
    public static void m65d(String str) {
        Log.d(APP_TAG, makeLogString(str));
    }

    /* JADX INFO: renamed from: v */
    public static void m69v(String str) {
        Log.v(APP_TAG, makeLogString(str));
    }

    /* JADX INFO: renamed from: w */
    public static void m70w(String str) {
        Log.w(APP_TAG, makeLogString(str));
    }

    /* JADX INFO: renamed from: w */
    public static void m71w(String str, Throwable th) {
        Log.w(APP_TAG, makeLogString(str), th);
    }

    /* JADX INFO: renamed from: e */
    public static void m66e(String str) {
        Log.e(APP_TAG, makeLogString(str));
    }

    /* JADX INFO: renamed from: e */
    public static void m67e(String str, Throwable th) {
        Log.e(APP_TAG, makeLogString(str), th);
    }
}
