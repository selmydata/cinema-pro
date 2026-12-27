package com.sonyericsson.album.idd;

/* JADX INFO: loaded from: classes.dex */
public enum IddCinemaContentType {
    CLIP("clip"),
    FINAL_FILM("final_film"),
    CLIP_SCREEN_GRAB("clip_screen_grab"),
    FINAL_FILM_SCREEN_GRAB("final_film_screen_grab"),
    UNKNOWN("unknown");

    private final String mString;

    IddCinemaContentType(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
