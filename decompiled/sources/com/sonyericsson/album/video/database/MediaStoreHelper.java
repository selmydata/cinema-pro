package com.sonyericsson.album.video.database;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public final class MediaStoreHelper {
    private MediaStoreHelper() {
    }

    /* JADX WARN: Code duplicated, block: B:23:0x003e  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1, types: [android.database.Cursor] */
    /* JADX WARN: Type inference failed for: r7v2 */
    public static String getPath(Context context, Uri uri) throws Throwable {
        Cursor cursorQuery;
        if (context == null || uri == null) {
            throw new IllegalArgumentException("Parameters should not be null.");
        }
        ?? r7 = 0;
        string = null;
        string = null;
        string = null;
        String string = null;
        try {
            try {
                cursorQuery = context.getContentResolver().query(uri, new String[]{"_data"}, null, null, null);
                if (cursorQuery != null) {
                    try {
                        if (cursorQuery.moveToFirst()) {
                            string = cursorQuery.getString(cursorQuery.getColumnIndex("_data"));
                        }
                    } catch (Exception unused) {
                        Logger.m70w("getString(c.getColumnIndex()) Exception!!");
                        if (cursorQuery != null) {
                        }
                        return string;
                    }
                }
                if (cursorQuery != null) {
                    cursorQuery.close();
                }
            } catch (Throwable th) {
                th = th;
                r7 = context;
                if (r7 != 0) {
                    r7.close();
                }
                throw th;
            }
        } catch (Exception unused2) {
            cursorQuery = null;
        } catch (Throwable th2) {
            th = th2;
            if (r7 != 0) {
                r7.close();
            }
            throw th;
        }
        return string;
    }
}
