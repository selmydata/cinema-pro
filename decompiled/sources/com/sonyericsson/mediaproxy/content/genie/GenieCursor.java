package com.sonyericsson.mediaproxy.content.genie;

import android.database.Cursor;
import android.database.CursorWrapper;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class GenieCursor extends CursorWrapper {
    private static final int SMFMF_NONE = -1;
    private static final int SMFMF_V1 = 1;
    private static final int SMFMF_V2 = 2;
    private final int mType;
    private UnknownInfo mUnknown;

    static class UnknownInfo {
        private int mColumnIndex;
        private final String mString;

        UnknownInfo(String str, int i) {
            this.mString = str;
            this.mColumnIndex = i;
        }

        String getString() {
            return this.mString;
        }

        int getColumnIndex() {
            return this.mColumnIndex;
        }
    }

    public GenieCursor(int i, Cursor cursor, UnknownInfo unknownInfo) {
        super(cursor);
        this.mType = i;
        this.mUnknown = unknownInfo;
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getColumnIndex(String str) {
        String strConvToRawColumnName = GenieConvertUtil.convToRawColumnName(this.mType, str);
        if (strConvToRawColumnName != null) {
            return super.getColumnIndex(strConvToRawColumnName);
        }
        return -1;
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getColumnIndexOrThrow(String str) throws IllegalArgumentException {
        String strConvToRawColumnName = GenieConvertUtil.convToRawColumnName(this.mType, str);
        if (strConvToRawColumnName != null) {
            return super.getColumnIndex(strConvToRawColumnName);
        }
        throw new IllegalArgumentException();
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public String getString(int i) {
        UnknownInfo unknownInfo;
        String string = super.getString(i);
        if (TextUtils.isEmpty(string) && (unknownInfo = this.mUnknown) != null && i == unknownInfo.getColumnIndex()) {
            string = this.mUnknown.getString();
        }
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        return string;
    }

    @Override // android.database.CursorWrapper, android.database.Cursor
    public int getInt(int i) {
        if (i == super.getColumnIndex(GenieConvertUtil.SMFMF_VERSIONS)) {
            return getSmfmfVersion();
        }
        return super.getInt(i);
    }

    private int getSmfmfVersion() {
        if (super.getInt(super.getColumnIndex("smfmf_12tonev1_state")) == 1) {
            return super.getInt(super.getColumnIndex("smfmf_12tonev2_state")) == 1 ? 2 : 1;
        }
        return -1;
    }
}
