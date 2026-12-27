package com.sonyericsson.album.video.player.subtitle.model;

import com.sonymobile.cinemapro.device.CameraParameters;

/* JADX INFO: loaded from: classes.dex */
public enum DisplayAlign {
    Before("before"),
    Center(CameraParameters.FOCUS_AREA_CENTER),
    After("after");

    private final String mString;

    DisplayAlign(String str) {
        this.mString = str;
    }

    public static DisplayAlign get(String str) {
        for (DisplayAlign displayAlign : values()) {
            if (displayAlign.mString.equals(str)) {
                return displayAlign;
            }
        }
        return null;
    }
}
