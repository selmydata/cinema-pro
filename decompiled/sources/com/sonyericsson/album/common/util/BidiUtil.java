package com.sonyericsson.album.common.util;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class BidiUtil {
    public static boolean isRtlLanguage(Context context) {
        if (context != null) {
            return (context.getResources().getConfiguration().screenLayout & 128) != 0;
        }
        throw new IllegalArgumentException("context cannot be null");
    }
}
