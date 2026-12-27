package com.sonyericsson.album.video.player;

import android.net.Uri;

/* JADX INFO: loaded from: classes.dex */
public interface IPlaylist {
    void close();

    Uri getContentUri();

    int getCount();

    String getDisplayName();

    long getDuration();

    String getMimeType();

    PlaylistSeed getOneContentPlaylistSeed();

    int getPosition();

    String getTitle();

    boolean isOpened();

    boolean next();

    void open() throws PlaylistOpenException;

    boolean prev();

    void setPosition(int i);
}
