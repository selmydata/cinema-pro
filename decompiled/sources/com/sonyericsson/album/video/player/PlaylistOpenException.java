package com.sonyericsson.album.video.player;

/* JADX INFO: loaded from: classes.dex */
public class PlaylistOpenException extends Exception {
    private String mErrorMessage;

    PlaylistOpenException(String str) {
        super(str);
    }

    PlaylistOpenException(String str, Throwable th) {
        super(str, th);
    }

    PlaylistOpenException(Throwable th) {
        super(th);
    }

    public void setErrorMessage(String str) {
        this.mErrorMessage = str;
    }

    public String getErrorMessage() {
        return this.mErrorMessage;
    }
}
