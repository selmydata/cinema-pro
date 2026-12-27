package com.sonyericsson.album.video.player.subtitle.model;

import com.sonymobile.cinemapro.device.CameraParameters;

/* JADX INFO: loaded from: classes.dex */
public enum TextAlign {
    Left("left"),
    Center(CameraParameters.FOCUS_AREA_CENTER),
    Right("right"),
    Start("start"),
    End("end");

    private final String mString;

    TextAlign(String str) {
        this.mString = str;
    }

    public static TextAlign get(String str) {
        for (TextAlign textAlign : values()) {
            if (textAlign.mString.equals(str)) {
                return textAlign;
            }
        }
        return null;
    }
}
