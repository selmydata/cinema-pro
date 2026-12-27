package com.sonymobile.album.cinema.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.SharedPreferences;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class CinemaArchivePreferences {
    private static final String PREFERENCES_NAME = "com.sonymobile.album.cinema_preferences";
    private static final String SET_LATEST_SEND_ACTION_DESTINATION = "latest_send_action_destination";
    private static final String SHOULD_SUGGEST_SHORTCUT = "should_suggest_shortcut";

    public static void setShouldSuggestShortcut(Context context, boolean z) {
        getPreferences(context).edit().putBoolean(SHOULD_SUGGEST_SHORTCUT, z).apply();
    }

    public static boolean getShouldSuggestShortcut(Context context) {
        return getPreferences(context).getBoolean(SHOULD_SUGGEST_SHORTCUT, true);
    }

    public static void setLatestSendActionDestination(Context context, ComponentName componentName) {
        getPreferences(context).edit().putString(SET_LATEST_SEND_ACTION_DESTINATION, componentName != null ? componentName.flattenToString() : null).apply();
    }

    public static ComponentName getLatestSendActionDestination(Context context) {
        String string = getPreferences(context).getString(SET_LATEST_SEND_ACTION_DESTINATION, null);
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        return ComponentName.unflattenFromString(string);
    }

    private static SharedPreferences getPreferences(Context context) {
        return context.getSharedPreferences(PREFERENCES_NAME, 0);
    }
}
