package com.sonyericsson.album.video.player;

/* JADX INFO: loaded from: classes.dex */
public class PlayerResumeParams {
    private boolean mIsNeedToPlayPositionUpadte;
    private int mDuration = -1;
    private int mPlayPosisiton = -1;
    private int mDownloadPercent = -1;

    PlayerResumeParams() {
    }

    void setDuration(int i) {
        this.mDuration = i;
    }

    int getDuration() {
        return this.mDuration;
    }

    void setPlayPosition(int i) {
        this.mPlayPosisiton = i;
    }

    int getPlayPosition() {
        return this.mPlayPosisiton;
    }

    void setIsNeedToPlayPositionUpadte(boolean z) {
        this.mIsNeedToPlayPositionUpadte = z;
    }

    boolean isNeedToPlayPositionUpadte() {
        return this.mIsNeedToPlayPositionUpadte;
    }

    void setDownloadPercent(int i) {
        this.mDownloadPercent = i;
    }

    int getDownloadPercent() {
        return this.mDownloadPercent;
    }

    void clearAll() {
        this.mDuration = -1;
        this.mPlayPosisiton = -1;
        this.mDownloadPercent = -1;
    }
}
