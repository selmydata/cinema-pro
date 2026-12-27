package com.sonyericsson.album.video.common;

import android.content.Context;
import android.os.PowerManager;

/* JADX INFO: loaded from: classes.dex */
public final class ScreenStatusChecker {
    private ScreenStatusChecker() {
    }

    public static boolean isScreenOn(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Context should not be null.");
        }
        return ((PowerManager) context.getSystemService("power")).isInteractive();
    }
}
