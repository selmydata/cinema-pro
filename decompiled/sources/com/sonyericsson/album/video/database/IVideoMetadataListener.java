package com.sonyericsson.album.video.database;

import com.sonyericsson.album.video.metadata.common.VideoMetadata;

/* JADX INFO: loaded from: classes.dex */
public interface IVideoMetadataListener {
    void onVideoMetadataCreated(VideoMetadata videoMetadata);

    void onVideoMetadataSet(boolean z);
}
