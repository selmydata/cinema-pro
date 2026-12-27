package com.sonyericsson.album.video.player;

/* JADX INFO: loaded from: classes.dex */
class PlayerDetailsItem {
    private final String mMessage;
    private final String mMessageDescription;
    private final String mTitle;
    private final String mTitleDescription;

    PlayerDetailsItem(String str, String str2) {
        this.mTitle = str;
        this.mMessage = str2;
        this.mTitleDescription = str;
        this.mMessageDescription = str2;
    }

    PlayerDetailsItem(String str, String str2, String str3, String str4) {
        this.mTitle = str;
        this.mMessage = str2;
        this.mTitleDescription = str3;
        this.mMessageDescription = str4;
    }

    String getMessage() {
        return this.mTitle + ": " + this.mMessage;
    }

    String getMessageDescription() {
        return this.mTitleDescription + ": " + this.mMessageDescription;
    }
}
