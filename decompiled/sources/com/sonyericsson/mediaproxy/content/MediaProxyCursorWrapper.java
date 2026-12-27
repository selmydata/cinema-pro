package com.sonyericsson.mediaproxy.content;

import android.database.Cursor;
import android.database.CursorWrapper;
import com.sonyericsson.mediaproxy.content.genie.GenieCursor;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class MediaProxyCursorWrapper extends CursorWrapper {
    private final String[] mColumnNames;
    private final boolean mIsGenieCursor;
    private final String mYomiColumnName;

    public MediaProxyCursorWrapper(Cursor cursor, String[] strArr, String str) {
        super(cursor);
        if (strArr == null) {
            throw new IllegalArgumentException("Column names are not allowed to be null.");
        }
        this.mColumnNames = (String[]) Arrays.copyOf(strArr, strArr.length);
        this.mYomiColumnName = str;
        if (cursor instanceof GenieCursor) {
            this.mIsGenieCursor = true;
        } else {
            this.mIsGenieCursor = false;
        }
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getColumnCount() {
        if (this.mIsGenieCursor) {
            return getWrappedCursor().getColumnCount();
        }
        return this.mColumnNames.length;
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getColumnIndex(String str) {
        if (this.mIsGenieCursor) {
            return getWrappedCursor().getColumnIndex(str);
        }
        String str2 = this.mYomiColumnName;
        if (str2 != null && str2.equals(str)) {
            return getWrappedCursor().getColumnIndex(str);
        }
        int i = 0;
        while (true) {
            String[] strArr = this.mColumnNames;
            if (i >= strArr.length) {
                return -1;
            }
            if (strArr[i].equals(str)) {
                return i;
            }
            i++;
        }
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public String getColumnName(int i) {
        if (this.mIsGenieCursor) {
            return getWrappedCursor().getColumnName(i);
        }
        if (i >= 0) {
            String[] strArr = this.mColumnNames;
            if (i < strArr.length) {
                return strArr[i];
            }
        }
        return null;
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public String[] getColumnNames() {
        if (this.mIsGenieCursor) {
            return getWrappedCursor().getColumnNames();
        }
        String[] strArr = this.mColumnNames;
        return (String[]) Arrays.copyOf(strArr, strArr.length);
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getColumnIndexOrThrow(String str) throws IllegalArgumentException {
        int columnIndex = getColumnIndex(str);
        if (columnIndex != -1) {
            return columnIndex;
        }
        throw new IllegalArgumentException("Unknown column name: " + str);
    }
}
