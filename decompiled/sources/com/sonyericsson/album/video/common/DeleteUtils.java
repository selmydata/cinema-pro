package com.sonyericsson.album.video.common;

import android.content.Context;
import android.net.Uri;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.media.CinemaMediaItemData;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public class DeleteUtils {

    public interface OnDeletedListener {
        void onDeleted(Context context, Uri uri);
    }

    public static boolean deleteItem(Context context, OnDeletedListener onDeletedListener, Uri uri) {
        if (!deleteItemInternal(context, uri)) {
            return false;
        }
        if (!deleteFromCinemaProjectData(context, uri) || onDeletedListener == null) {
            return true;
        }
        onDeletedListener.onDeleted(context, uri);
        return true;
    }

    private static boolean deleteItemInternal(Context context, Uri uri) {
        return delete(context, uri);
    }

    private static boolean delete(Context context, Uri uri) {
        CinemaMediaItemData cinemaMediaItems = MediaUtils.getCinemaMediaItems(context, uri);
        return FileUtils.delete(context, StorageUtil.getStorageTypeFromVolumeName(cinemaMediaItems.getVolumeName()), cinemaMediaItems.getRelativePath() + cinemaMediaItems.getDisplayName());
    }

    private static boolean deleteFromCinemaProjectData(Context context, Uri uri) {
        CinemaMediaItemData cinemaMediaItems = MediaUtils.getCinemaMediaItems(context, uri);
        String volumeName = cinemaMediaItems.getVolumeName();
        String relativePath = cinemaMediaItems.getRelativePath();
        String displayName = cinemaMediaItems.getDisplayName();
        if (volumeName == null || relativePath == null || displayName == null) {
            return false;
        }
        return ProjectDataStore.ContentMetadata.delete(context, ProjectPathUtils.getProjectNameFromPath(relativePath), displayName, StorageUtil.getStorageTypeFromVolumeName(volumeName)) > 0;
    }
}
