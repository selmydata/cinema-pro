package com.sonymobile.album.cinema.util;

import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public class PlatformUtils {
    private static final String EDO = "kona";

    public static boolean isSdCardFeatureSupported() {
        return !Build.BOARD.equals(EDO);
    }
}
