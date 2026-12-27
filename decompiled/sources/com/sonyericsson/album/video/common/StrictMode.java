package com.sonyericsson.album.video.common;

/* JADX INFO: loaded from: classes.dex */
public final class StrictMode {
    private StrictMode() {
    }

    public static void setPolicy() {
        android.os.StrictMode.setThreadPolicy(new android.os.StrictMode.ThreadPolicy.Builder().detectDiskReads().detectDiskWrites().detectNetwork().penaltyLog().build());
        android.os.StrictMode.setVmPolicy(new android.os.StrictMode.VmPolicy.Builder().detectLeakedSqlLiteObjects().penaltyLog().penaltyDeath().build());
        Logger.m65d("StrictMode ON");
    }
}
