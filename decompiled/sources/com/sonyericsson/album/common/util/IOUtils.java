package com.sonyericsson.album.common.util;

import android.util.Log;
import java.io.Closeable;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class IOUtils {
    private static final String LOG_TAG = "IOUtils";

    private IOUtils() {
    }

    public static void closeSilently(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException e) {
                Log.d(LOG_TAG, "Close silently failed. " + e.getMessage());
            }
        }
    }
}
