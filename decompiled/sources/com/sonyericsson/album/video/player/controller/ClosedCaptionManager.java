package com.sonyericsson.album.video.player.controller;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
class ClosedCaptionManager extends SettingManager {
    private static final String CLOSED_CAPTION_ENABLE_PREFS = "closed_caption_enable_prefs";

    ClosedCaptionManager(Context context) {
        super(context);
    }

    boolean isClosedCaptionEnabled() {
        return getSharedPreference().getBoolean(CLOSED_CAPTION_ENABLE_PREFS, false);
    }

    void setClosedCaptionEnabled(boolean z) {
        getSharedPreference().edit().putBoolean(CLOSED_CAPTION_ENABLE_PREFS, z).apply();
    }
}
