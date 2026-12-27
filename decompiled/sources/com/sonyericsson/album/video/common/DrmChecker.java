package com.sonyericsson.album.video.common;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class DrmChecker {
    public static boolean isDrmContent(Context context, Uri uri) {
        if (context == null || uri == null) {
            return false;
        }
        String scheme = uri.getScheme();
        if (TextUtils.isEmpty(scheme)) {
            Logger.m66e("invalid uri.");
            return false;
        }
        String host = uri.getHost();
        if ("content".equals(scheme) && !"media".equals(host)) {
            return false;
        }
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(uri, new String[]{"is_drm"}, null, null, null);
            if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                return false;
            }
            return cursorQuery.getInt(cursorQuery.getColumnIndex("is_drm")) == 1;
        } catch (SQLiteException unused) {
            Logger.m66e("Given Uri is not formatted in a way so that it can not be found in media store.");
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
        return false;
    }
}
