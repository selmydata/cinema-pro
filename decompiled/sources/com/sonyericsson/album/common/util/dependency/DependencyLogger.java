package com.sonyericsson.album.common.util.dependency;

import com.sonyericsson.album.common.logging.Log;

/* JADX INFO: loaded from: classes.dex */
public class DependencyLogger {
    private static final String TAG = "Dependency";
    public static boolean sLogEnabled;

    /* JADX INFO: renamed from: d */
    public static void m59d(String str) {
    }

    /* JADX INFO: renamed from: d */
    public static void m60d(String str, Throwable th) {
    }

    private DependencyLogger() {
    }

    public static void setLogEnabled(boolean z) {
        sLogEnabled = z;
    }

    /* JADX INFO: renamed from: e */
    public static void m61e(String str) {
        Log.m48e(TAG, str);
    }

    /* JADX INFO: renamed from: e */
    public static void m62e(String str, Throwable th) {
        Log.m50e(TAG, str, th);
    }
}
