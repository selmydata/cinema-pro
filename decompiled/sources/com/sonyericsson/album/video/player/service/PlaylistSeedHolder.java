package com.sonyericsson.album.video.player.service;

import android.util.SparseArray;
import com.sonyericsson.album.video.player.PlaylistSeed;

/* JADX INFO: loaded from: classes.dex */
class PlaylistSeedHolder {
    private final SparseArray<PlaylistSeed> mPlaylistSeedMap = new SparseArray<>();

    PlaylistSeedHolder() {
    }

    synchronized PlaylistSeed get(int i) {
        return this.mPlaylistSeedMap.get(i);
    }

    synchronized int save(int i, PlaylistSeed playlistSeed) {
        synchronized (this) {
            if (this.mPlaylistSeedMap.get(i) == null) {
                this.mPlaylistSeedMap.append(i, playlistSeed);
            }
        }
        return i;
        return i;
    }

    synchronized void remove(int i) {
        this.mPlaylistSeedMap.remove(i);
    }

    synchronized void clear() {
        this.mPlaylistSeedMap.clear();
    }

    synchronized void update(int i, int i2, int i3, String str) {
        PlaylistSeed playlistSeed = this.mPlaylistSeedMap.get(i);
        if (playlistSeed != null) {
            playlistSeed.getParams().updateStartPosition(i2, i3, str);
        }
    }
}
