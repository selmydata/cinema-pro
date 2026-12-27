package com.sonyericsson.album.video.common;

import android.app.Activity;
import android.database.Cursor;
import android.text.TextUtils;
import com.sonyericsson.album.common.util.preferences.Preferences;

/* JADX INFO: loaded from: classes.dex */
public class RemotePlaybackChecker {
    private static final String ALBUM_PREFS_AUTHORITY = ".util.preferences.AlbumPreferencesProvider";
    private static final String KEY_CAST_SELECTED_DEVICE = "cast_selected_device";

    private RemotePlaybackChecker() {
    }

    public static boolean isRemotePlayback(Activity activity) {
        Cursor cursorQuery = null;
        try {
            cursorQuery = activity.getContentResolver().query(Preferences.getContentUri(activity.getPackageName() + ALBUM_PREFS_AUTHORITY, KEY_CAST_SELECTED_DEVICE, Preferences.Type.STRING), null, null, null, null);
            boolean z = false;
            if (cursorQuery != null && cursorQuery.moveToFirst()) {
                z = !TextUtils.isEmpty(cursorQuery.getString(0));
            }
            return z;
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
    }
}
