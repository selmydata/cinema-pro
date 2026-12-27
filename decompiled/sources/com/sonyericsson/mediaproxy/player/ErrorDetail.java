package com.sonyericsson.mediaproxy.player;

/* JADX INFO: loaded from: classes.dex */
public class ErrorDetail {
    private final String mMessage;
    private final String mTitle;

    public ErrorDetail(String str, String str2) {
        this.mTitle = str;
        this.mMessage = str2;
    }

    public String getTitle() {
        return this.mTitle;
    }

    public String getMessage() {
        return this.mMessage;
    }
}
