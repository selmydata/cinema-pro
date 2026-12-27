package com.sonymobile.cinemapro.common.util.idd.value;

/* JADX INFO: loaded from: classes.dex */
public enum IddCombineEventType {
    START("start"),
    CANCEL("cancel"),
    FINISH("finish"),
    ERROR("error"),
    UNKNOWN("unknown");

    private final String mString;

    IddCombineEventType(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
