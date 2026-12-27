package com.sonymobile.album.cinema.receiver;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import com.sonymobile.album.cinema.util.CinemaArchivePreferences;

/* JADX INFO: loaded from: classes.dex */
public class PinShortcutReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        CinemaArchivePreferences.setShouldSuggestShortcut(context, false);
    }
}
