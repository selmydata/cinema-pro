package com.sonyericsson.album.video.player.engine;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class PerformanceLog {
    private final String mTag = "SemcVideoPlayerPerformance";
    private final long mStartTime = System.currentTimeMillis();

    PerformanceLog() {
    }

    void write(String str) {
        Log.d(this.mTag, String.valueOf(this.mStartTime) + "#" + str);
    }
}
