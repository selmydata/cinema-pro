package com.sonyericsson.album.common.util.preferences;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.ContentObserver;
import android.database.Cursor;
import android.net.Uri;
import android.os.Handler;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Preferences {
    private final String mAuthority;
    private final MyContentObserver mContentObserver;
    private final ContentResolver mContentResolver;
    private final Context mContext;
    private boolean mContentResolverRegistered = false;
    private ArrayList<OnChangeListener> mOnChangeListenerList = new ArrayList<>();

    public interface OnChangeListener {
        void onChanged(Preferences preferences, String str);
    }

    public enum Type {
        BOOLEAN,
        INTEGER,
        STRING,
        CONTAINS
    }

    public static Uri getContentUri(String str) {
        return new Uri.Builder().scheme("content").authority(str).build();
    }

    public static Uri getContentUri(String str, String str2, Type type) {
        return new Uri.Builder().scheme("content").authority(str).appendPath(str2).appendPath(type.name()).build();
    }

    public static Uri getContentUri(String str, String str2) {
        return new Uri.Builder().scheme("content").authority(str).appendPath(str2).build();
    }

    private class MyContentObserver extends ContentObserver {
        public MyContentObserver(Handler handler) {
            super(handler);
        }

        @Override // android.database.ContentObserver
        public void onChange(boolean z, Uri uri) {
            List<String> pathSegments = uri.getPathSegments();
            if (pathSegments == null || pathSegments.size() <= 0) {
                return;
            }
            Preferences.this.notifyToOnChangeListener(pathSegments.get(0));
        }
    }

    public Preferences(Context context, String str) {
        this.mContext = context;
        this.mAuthority = str;
        this.mContentResolver = context.getContentResolver();
        this.mContentObserver = new MyContentObserver(new Handler(context.getMainLooper()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public synchronized void notifyToOnChangeListener(String str) {
        Iterator<OnChangeListener> it = this.mOnChangeListenerList.iterator();
        while (it.hasNext()) {
            it.next().onChanged(this, str);
        }
    }

    public synchronized void registerOnChangeListener(OnChangeListener onChangeListener) {
        if (!this.mOnChangeListenerList.contains(onChangeListener)) {
            this.mOnChangeListenerList.add(onChangeListener);
        }
        if (!this.mOnChangeListenerList.isEmpty() && !this.mContentResolverRegistered) {
            this.mContentResolverRegistered = true;
            this.mContentResolver.registerContentObserver(getContentUri(this.mAuthority), true, this.mContentObserver);
        }
    }

    public synchronized void unregisterOnChangeListener(OnChangeListener onChangeListener) {
        if (this.mOnChangeListenerList.contains(onChangeListener)) {
            this.mOnChangeListenerList.remove(onChangeListener);
        }
        if (this.mOnChangeListenerList.isEmpty() && this.mContentResolverRegistered) {
            this.mContentResolverRegistered = false;
            this.mContentResolver.unregisterContentObserver(this.mContentObserver);
        }
    }

    public boolean contains(String str) {
        Cursor cursorQuery = this.mContentResolver.query(getContentUri(this.mAuthority, str, Type.CONTAINS), null, null, null, null);
        boolean z = false;
        if (cursorQuery != null) {
            if (cursorQuery.moveToFirst() && cursorQuery.getInt(0) != 0) {
                z = true;
            }
            cursorQuery.close();
        }
        return z;
    }

    public boolean getBoolean(String str, boolean z) {
        Cursor cursorQuery = this.mContentResolver.query(getContentUri(this.mAuthority, str, Type.BOOLEAN), null, null, null, null);
        if (cursorQuery != null) {
            if (cursorQuery.moveToFirst()) {
                z = cursorQuery.getInt(0) != 0;
            }
            cursorQuery.close();
        }
        return z;
    }

    public int getInt(String str, int i) {
        Cursor cursorQuery = this.mContentResolver.query(getContentUri(this.mAuthority, str, Type.INTEGER), null, null, null, null);
        if (cursorQuery != null) {
            if (cursorQuery.moveToFirst()) {
                i = cursorQuery.getInt(0);
            }
            cursorQuery.close();
        }
        return i;
    }

    public String getString(String str, String str2) {
        Cursor cursorQuery = this.mContentResolver.query(getContentUri(this.mAuthority, str, Type.STRING), null, null, null, null);
        if (cursorQuery != null) {
            if (cursorQuery.moveToFirst()) {
                str2 = cursorQuery.getString(0);
            }
            cursorQuery.close();
        }
        return str2;
    }

    public Editor edit() {
        return new Editor(this.mContext, this.mAuthority);
    }

    public static class Editor {
        private final String mAuthority;
        private final ContentValues mContentValues;
        private final Context mContext;

        private Editor(Context context, String str) {
            this.mContext = context;
            this.mAuthority = str;
            this.mContentValues = new ContentValues();
        }

        public Editor putBoolean(String str, boolean z) {
            this.mContentValues.put(str, Boolean.valueOf(z));
            return this;
        }

        public Editor putString(String str, String str2) {
            this.mContentValues.put(str, str2);
            return this;
        }

        public Editor remove(String str) {
            this.mContentValues.putNull(str);
            return this;
        }

        public void apply() {
            this.mContext.getContentResolver().insert(Preferences.getContentUri(this.mAuthority), this.mContentValues);
            this.mContentValues.clear();
        }
    }
}
