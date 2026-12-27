package com.sonyericsson.album.video.database;

import android.content.Context;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonymobile.cinemapro.common.util.media.CinemaMediaItemData;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public class CinemaFlagUpdateTask implements Runnable {
    private final Context mContext;
    private final VideoMetadata mVideoMetadata;

    public CinemaFlagUpdateTask(Context context, VideoMetadata videoMetadata) {
        this.mContext = context.getApplicationContext();
        this.mVideoMetadata = videoMetadata;
    }

    @Override // java.lang.Runnable
    public void run() {
        VideoMetadata videoMetadata = this.mVideoMetadata;
        if (videoMetadata == null) {
            return;
        }
        CinemaMediaItemData cinemaMediaItems = MediaUtils.getCinemaMediaItems(this.mContext, videoMetadata.getContentUri());
        String volumeName = cinemaMediaItems.getVolumeName();
        String relativePath = cinemaMediaItems.getRelativePath();
        String displayName = cinemaMediaItems.getDisplayName();
        if (volumeName == null || relativePath == null || displayName == null) {
            return;
        }
        StorageType storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumeName(volumeName);
        ProjectDataStore.ContentMetadata.setFlagged(this.mContext, ProjectPathUtils.getProjectNameFromPath(relativePath), displayName, this.mVideoMetadata.getCinemaFlagged(), storageTypeFromVolumeName);
    }
}
