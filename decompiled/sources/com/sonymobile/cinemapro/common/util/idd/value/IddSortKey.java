package com.sonymobile.cinemapro.common.util.idd.value;

/* JADX INFO: loaded from: classes.dex */
public enum IddSortKey {
    DATE("date"),
    UNKNOWN("unknown");

    private final String mString;

    IddSortKey(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
