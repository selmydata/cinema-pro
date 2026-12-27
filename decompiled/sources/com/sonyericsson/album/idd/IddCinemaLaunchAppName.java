package com.sonyericsson.album.idd;

/* JADX INFO: loaded from: classes.dex */
public enum IddCinemaLaunchAppName {
    CINEMA("cinema"),
    PHOTOS("photos"),
    OFFLINE_PHOTOS("offline_photos"),
    UNKNOWN("unknown");

    private final String mString;

    IddCinemaLaunchAppName(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
