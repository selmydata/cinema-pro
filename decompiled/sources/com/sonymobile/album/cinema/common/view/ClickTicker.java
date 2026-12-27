package com.sonymobile.album.cinema.common.view;

import android.os.Handler;
import android.os.Looper;
import android.os.Message;

/* JADX INFO: loaded from: classes.dex */
public class ClickTicker {
    private static final long RATIO = 500;
    private static boolean sDisallow = false;
    private static final Handler sHandler = new Handler(Looper.getMainLooper()) { // from class: com.sonymobile.album.cinema.common.view.ClickTicker.1
        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            ClickTicker.sDisallow = false;
        }
    };

    public static boolean tick() {
        boolean z = sDisallow;
        if (!z) {
            sDisallow = true;
            sHandler.sendEmptyMessageDelayed(0, RATIO);
        }
        return z;
    }
}
