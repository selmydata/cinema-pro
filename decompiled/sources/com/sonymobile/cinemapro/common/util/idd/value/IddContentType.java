package com.sonymobile.cinemapro.common.util.idd.value;

/* JADX INFO: loaded from: classes.dex */
public enum IddContentType {
    CLIP("clip"),
    FINAL_FILM("final_film"),
    CLIP_SCREEN_GRAB("clip_screen_grab"),
    FINAL_FILM_SCREEN_GRAB("final_film_screen_grab"),
    PROJECT("project"),
    UNKNOWN("unknown");

    public static final String EXTRA_CONTENT_TYPE = "com.sonymobile.album.cinema.intent.extra.CONTENT_TYPE";
    private final String mString;

    IddContentType(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
