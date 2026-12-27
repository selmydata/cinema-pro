package com.sonymobile.providers.media;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.SQLException;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.provider.MediaStore;

/* JADX INFO: loaded from: classes.dex */
public class ExtensionApi {
    private static final String ADD_SPECIAL_TYPE = "add_special_type";
    private static final String API_VERSION_KEY = "api_version";
    private static final String AUTHORITY = "com.sonymobile.providers.media";
    private static final String GET_API_VERSION = "get_api_version";
    public static final String TABLE_NAME = "media_extension";
    private static final String UPDATED_RECORDS = "updated_records";
    private static final String UPDATE_CONTENTVALUES_KEY = "update_contentvalues_key";
    private static final String UPDATE_SELECTION_ARGS_KEY = "update_selection_args_key";
    private static final String UPDATE_SELECTION_KEY = "update_selection_key";
    private static final String UPDATE_URI_KEY = "update_uri_key";
    private final ContentResolver mContentResolver;

    public ExtensionApi(Context context) {
        this.mContentResolver = context.getContentResolver();
    }

    public Cursor query(String[] strArr, String str, String[] strArr2, String str2, CancellationSignal cancellationSignal) throws SQLException {
        try {
            return this.mContentResolver.query(getQueryUri(), strArr, str, strArr2, str2, cancellationSignal);
        } catch (Exception e) {
            throw new SQLException("e = " + e);
        }
    }

    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        String strReplaceFirst;
        Bundle bundle;
        Bundle bundleCall;
        String string = uri.toString();
        try {
            if (string.startsWith(MediaStore.Images.Media.EXTERNAL_CONTENT_URI.toString())) {
                strReplaceFirst = string.replaceFirst(MediaStore.Images.Media.EXTERNAL_CONTENT_URI.toString(), getContentUri().toString());
            } else {
                if (string.startsWith(MediaStore.Video.Media.EXTERNAL_CONTENT_URI.toString())) {
                    strReplaceFirst = string.replaceFirst(MediaStore.Video.Media.EXTERNAL_CONTENT_URI.toString(), getContentUri().toString());
                }
                return 0;
            }
            bundleCall = this.mContentResolver.call(getContentUri(), ADD_SPECIAL_TYPE, (String) null, bundle);
        } catch (Exception unused) {
        }
        bundle = new Bundle();
        bundle.putString(UPDATE_URI_KEY, strReplaceFirst);
        bundle.putParcelable(UPDATE_CONTENTVALUES_KEY, contentValues);
        bundle.putString(UPDATE_SELECTION_KEY, str);
        bundle.putStringArray(UPDATE_SELECTION_ARGS_KEY, strArr);
        bundleCall = null;
        if (bundleCall != null) {
            return bundleCall.getInt(UPDATED_RECORDS, 0);
        }
        return 0;
    }

    public int getApiVersion() {
        Bundle bundleCall = null;
        try {
            bundleCall = this.mContentResolver.call(getContentUri(), GET_API_VERSION, (String) null, (Bundle) null);
        } catch (Exception unused) {
        }
        if (bundleCall != null) {
            return bundleCall.getInt(API_VERSION_KEY, 0);
        }
        return 0;
    }

    private Uri getContentUri() {
        return Uri.EMPTY.buildUpon().scheme("content").authority("com.sonymobile.providers.media").build();
    }

    private Uri getQueryUri() {
        return Uri.EMPTY.buildUpon().scheme("content").authority("com.sonymobile.providers.media").appendPath(TABLE_NAME).build();
    }
}
