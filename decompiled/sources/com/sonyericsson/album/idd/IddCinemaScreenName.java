package com.sonyericsson.album.idd;

/* JADX INFO: loaded from: classes.dex */
public enum IddCinemaScreenName {
    CAMERA("cinema_camera"),
    ALBUM("album_drawer"),
    APP_SHORTCUT("app_shortcut"),
    CLIP_LIST("clip_list"),
    CLIP_SCREEN_GRAB_LIST("clip_screen_grab_list"),
    FINAL_FILM_LIST("final_film_list"),
    FINAL_FILM_SCREEN_GRAB_LIST("final_film_screen_grab_list"),
    CLIP_PLAYER("clip_player"),
    CLIP_SCREEN_GRAB_PLAYER("clip_screen_grab_player"),
    FINAL_FILM_PLAYER("final_film_player"),
    FINAL_FILM_SCREEN_GRAB_PLAYER("final_film_screen_grab_player"),
    CLIP_EDITOR("clip_editor"),
    FINAL_FILM_EDITOR("final_film_editor"),
    UNKNOWN("unknown");

    public static final String EXTRA_SCREEN_FROM = "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM";
    private final String mString;

    IddCinemaScreenName(String str) {
        this.mString = str;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.mString;
    }
}
