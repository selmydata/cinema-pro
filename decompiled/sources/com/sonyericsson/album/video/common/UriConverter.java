package com.sonyericsson.album.video.common;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.MediaStore;
import com.sonymobile.providers.media.ExtensionColumns;

/* JADX INFO: loaded from: classes.dex */
public final class UriConverter {
    public static Uri convertPhotosUri(Context context, Uri uri) {
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Parameters should not be null.");
        }
        ContentResolver contentResolver = context.getContentResolver();
        Uri uriWithAppendedPath = null;
        try {
            Cursor cursorQuery = contentResolver.query(uri, null, null, null, null);
            if (cursorQuery != null) {
                try {
                    if (cursorQuery.moveToFirst()) {
                        uriWithAppendedPath = Uri.withAppendedPath(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, cursorQuery.getString(cursorQuery.getColumnIndex(ExtensionColumns._ID)));
                    }
                } catch (Throwable th) {
                    if (cursorQuery != null) {
                        try {
                            cursorQuery.close();
                        } catch (Throwable th2) {
                            th.addSuppressed(th2);
                        }
                    }
                    throw th;
                }
            }
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        } catch (Exception unused) {
            Logger.m70w("Failed to convert uri");
        }
        return uriWithAppendedPath;
    }
}
