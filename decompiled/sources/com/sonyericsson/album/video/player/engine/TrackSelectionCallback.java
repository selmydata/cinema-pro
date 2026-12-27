package com.sonyericsson.album.video.player.engine;

import com.sonyericsson.mediaproxy.player.SelectedTrack;
import com.sonyericsson.mediaproxy.player.TrackInfo;

/* JADX INFO: loaded from: classes.dex */
public interface TrackSelectionCallback {
    void onTrackSelected(SelectedTrack[] selectedTrackArr, TrackInfo[] trackInfoArr);
}
