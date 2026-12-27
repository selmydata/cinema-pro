package com.sonymobile.cinemapro.common.util.idd.value;

/* JADX INFO: loaded from: classes.dex */
public enum IddRotateDirection {
    RIGHT("Right"),
    UPSIDE_DOWN("180"),
    LEFT("Left"),
    UNKNOWN("unknown");

    private final String mRotationType;

    IddRotateDirection(String str) {
        this.mRotationType = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mRotationType;
    }
}
