package com.sonyericsson.album.common.util;

import android.app.Activity;

/* JADX INFO: loaded from: classes.dex */
public final class SeascapeModeUtil {
    public static boolean isSeascapeModeEnabled() {
        return true;
    }

    public static boolean isInSeascapeMode(Activity activity) {
        return isSeascapeModeEnabled() && activity.getDisplay().getRotation() == 3;
    }
}
