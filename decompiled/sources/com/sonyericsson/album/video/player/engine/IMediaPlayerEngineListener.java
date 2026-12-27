package com.sonyericsson.album.video.player.engine;

import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public interface IMediaPlayerEngineListener {
    void onDurationChanged(int i);

    void onError(int i, int i2);

    void onInfo(int i, int i2);

    void onPlayableRangeUpdated(int i);

    void onPositionChanged(int i);

    void onStateChanged(int i, Bundle bundle);

    void onVideoSizeChanged(int i, int i2);
}
