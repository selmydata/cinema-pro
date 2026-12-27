package com.sonyericsson.album.video.common;

import android.content.Context;
import android.net.Uri;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.media.CinemaMediaItemData;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public class PathUtils {
    private PathUtils() {
    }

    public static Uri changeUriExtension(Context context, Uri uri, String str) {
        int iLastIndexOf;
        if (uri != null && str != null) {
            CinemaMediaItemData cinemaMediaItems = MediaUtils.getCinemaMediaItems(context, uri);
            String volumeName = cinemaMediaItems.getVolumeName();
            String relativePath = cinemaMediaItems.getRelativePath();
            String displayName = cinemaMediaItems.getDisplayName();
            if (volumeName == null || relativePath == null || displayName == null || (iLastIndexOf = displayName.lastIndexOf(".")) == -1) {
                return null;
            }
            return FileUtils.getDocumentUri(context, StorageUtil.getStorageTypeFromVolumeName(volumeName), relativePath + displayName.substring(0, iLastIndexOf) + str);
        }
        return null;
    }

    public static boolean hasExtraFile(Context context, Uri uri, String str) {
        Uri uriChangeUriExtension = changeUriExtension(context, uri, str);
        if (uriChangeUriExtension != null) {
            return FileUtils.exists(context, uriChangeUriExtension);
        }
        return false;
    }
}
