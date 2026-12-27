package com.sonyericsson.album.video.player.controller;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import com.sonyericsson.album.video.database.IVideoMetadataListener;
import com.sonyericsson.album.video.database.VideoMetadataManager;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.IPlaylist;
import java.util.concurrent.Semaphore;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
class VideoMetadataMonitor implements IVideoMetadataListener {
    private static final long METADATA_TIMEOUT = 5;
    private final Uri mContentUri;
    private volatile boolean mIsForceUpdate;
    private OnVideoMetadataUpdatedListener mListener;
    private final VideoMetadataManager mMediaDataManager;
    private final String mMimeType;
    private VideoMetadata mVideoMetadata = null;
    private final Semaphore mReadySemaphore = new Semaphore(0);

    interface OnVideoMetadataUpdatedListener {
        void onVideoMetadataUpdated(VideoMetadata videoMetadata);
    }

    @Override // com.sonyericsson.album.video.database.IVideoMetadataListener
    public void onVideoMetadataSet(boolean z) {
    }

    VideoMetadataMonitor(Context context, IPlaylist iPlaylist) {
        Uri contentUri = iPlaylist.getContentUri();
        this.mContentUri = contentUri;
        String mimeType = iPlaylist.getMimeType();
        this.mMimeType = mimeType;
        this.mMediaDataManager = new VideoMetadataManager(context, contentUri, mimeType, this);
    }

    void setOnVideoMetadataUpdatedListener(OnVideoMetadataUpdatedListener onVideoMetadataUpdatedListener) {
        this.mListener = onVideoMetadataUpdatedListener;
    }

    VideoMetadata getVideoMetadata(boolean z) {
        if (z) {
            waitForAcuiringVideoMetadata();
        }
        return this.mVideoMetadata;
    }

    VideoMetadata getVideoMetadata() {
        return getVideoMetadata(false);
    }

    private void waitForAcuiringVideoMetadata() {
        try {
            if (this.mVideoMetadata == null && !this.mReadySemaphore.tryAcquire(5L, TimeUnit.SECONDS)) {
                this.mVideoMetadata = new VideoMetadata(this.mContentUri, "content".equals(this.mContentUri.getScheme()) ? null : this.mContentUri.toString());
            }
        } catch (InterruptedException unused) {
            Thread.interrupted();
        }
    }

    void getVideoMetadataAsync() {
        this.mMediaDataManager.getMediaDataAsync();
        this.mIsForceUpdate = true;
    }

    void shutdown() {
        this.mMediaDataManager.shutdown();
    }

    @Override // com.sonyericsson.album.video.database.IVideoMetadataListener
    public void onVideoMetadataCreated(VideoMetadata videoMetadata) {
        if (this.mVideoMetadata != null) {
            if (this.mIsForceUpdate || isNeedToUpdate(this.mVideoMetadata, videoMetadata)) {
                updateMetadata(this.mVideoMetadata, videoMetadata);
                this.mVideoMetadata = videoMetadata;
                OnVideoMetadataUpdatedListener onVideoMetadataUpdatedListener = this.mListener;
                if (onVideoMetadataUpdatedListener != null) {
                    onVideoMetadataUpdatedListener.onVideoMetadataUpdated(videoMetadata);
                }
            }
        } else {
            this.mVideoMetadata = videoMetadata;
        }
        this.mIsForceUpdate = false;
        this.mReadySemaphore.release();
    }

    private static void updateMetadata(VideoMetadata videoMetadata, VideoMetadata videoMetadata2) {
        videoMetadata2.setIsDrmContent(videoMetadata.isDrmContent());
        videoMetadata2.setWidth(videoMetadata.getWidth());
        videoMetadata2.setHeight(videoMetadata.getHeight());
        videoMetadata2.setTrackNumber(videoMetadata.getTrackNumber());
        videoMetadata2.setNumOfAllTracks(videoMetadata.getNumOfAllTracks());
    }

    private boolean isNeedToUpdate(VideoMetadata videoMetadata, VideoMetadata videoMetadata2) {
        return videoMetadata == null || videoMetadata2 == null || !TextUtils.equals(videoMetadata.getTitle(), videoMetadata2.getTitle()) || videoMetadata.getDuration() != videoMetadata2.getDuration();
    }
}
