package com.sonyericsson.album.video.player.engine.states;

/* JADX INFO: loaded from: classes.dex */
public final class SemcMetaData {
    private final boolean mIsPauseAvailable;
    private final boolean mIsSeekAvailable;

    public SemcMetaData(boolean z, boolean z2) {
        this.mIsSeekAvailable = z;
        this.mIsPauseAvailable = z2;
    }

    public boolean isSeekAvailable() {
        return this.mIsSeekAvailable;
    }

    public boolean isPauseAvailable() {
        return this.mIsPauseAvailable;
    }
}
