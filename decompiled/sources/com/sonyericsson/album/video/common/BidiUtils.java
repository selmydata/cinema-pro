package com.sonyericsson.album.video.common;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class BidiUtils {
    public static boolean isRtlLanguage(Context context) {
        if (context != null) {
            return (context.getResources().getConfiguration().screenLayout & 128) != 0;
        }
        throw new IllegalArgumentException("context cannot be null");
    }

    private BidiUtils() {
    }
}
