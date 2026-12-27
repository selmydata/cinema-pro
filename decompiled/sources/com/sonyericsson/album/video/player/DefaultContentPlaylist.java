package com.sonyericsson.album.video.player;

import android.content.Context;
import android.net.Uri;
import com.sonyericsson.album.video.common.UriConverter;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;

/* JADX INFO: loaded from: classes.dex */
class DefaultContentPlaylist implements IPlaylist {
    private Uri mContentUri;
    private final Context mContext;
    private final String mDisplayName;
    private final String mMimeType;
    private boolean mOpened;
    private final String mTitle;

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public int getCount() {
        return 1;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public long getDuration() {
        return -1L;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean next() {
        return false;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean prev() {
        return false;
    }

    DefaultContentPlaylist(Context context, DefaultContentPlaylistSeedParams defaultContentPlaylistSeedParams) {
        if (context == null || defaultContentPlaylistSeedParams == null) {
            throw new IllegalArgumentException("null parameter is not allowed");
        }
        this.mContext = context;
        this.mContentUri = defaultContentPlaylistSeedParams.getUri();
        this.mTitle = defaultContentPlaylistSeedParams.getTitle();
        this.mMimeType = defaultContentPlaylistSeedParams.getMimeType();
        this.mDisplayName = defaultContentPlaylistSeedParams.getData();
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void open() {
        Uri uriConvertPhotosUri;
        if (this.mOpened) {
            throw new IllegalStateException("Already opened");
        }
        if ((VideoTypeChecker.isPhotosUri(this.mContentUri) || VideoTypeChecker.isOfflinePhotosUri(this.mContentUri)) && (uriConvertPhotosUri = UriConverter.convertPhotosUri(this.mContext, this.mContentUri)) != null) {
            this.mContentUri = uriConvertPhotosUri;
        }
        this.mOpened = true;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void close() {
        this.mOpened = false;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public boolean isOpened() {
        return this.mOpened;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public Uri getContentUri() {
        if (!this.mOpened) {
            throw new IllegalStateException("Not opened");
        }
        if (MediaUtils.isMediaUri(this.mContentUri)) {
            return this.mContentUri;
        }
        return null;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public int getPosition() {
        if (this.mOpened) {
            return 0;
        }
        throw new IllegalStateException("Not opened");
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public void setPosition(int i) {
        if (!this.mOpened) {
            throw new IllegalStateException("Not opened");
        }
        if (i < 0 || i >= getCount()) {
            throw new IndexOutOfBoundsException("position is invalid");
        }
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getTitle() {
        return this.mTitle;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getMimeType() {
        return this.mMimeType;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public String getDisplayName() {
        return this.mDisplayName;
    }

    @Override // com.sonyericsson.album.video.player.IPlaylist
    public PlaylistSeed getOneContentPlaylistSeed() {
        return PlaylistSeed.createOneContentPlaylistSeed(getContentUri(), getMimeType(), getTitle(), getDisplayName());
    }
}
