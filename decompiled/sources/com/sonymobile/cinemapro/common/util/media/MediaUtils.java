package com.sonymobile.cinemapro.common.util.media;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.AssetFileDescriptor;
import android.hardware.display.DisplayManager;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.net.Uri;
import android.os.Bundle;
import android.os.Environment;
import android.provider.MediaStore;
import android.view.Display;
import com.sonymobile.album.cinema.service.VideoCombineFormat;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.parameter.ProjectFps;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class MediaUtils {
    public static final long INVALID_ID = -1;
    public static final String MIMETYPE_VIDEO = "video/";
    private static final String SELECTION = "(volume_name=? AND relative_path=? AND _display_name=?)";
    private static final String EXTERNAL = "external";
    public static final Uri URI_FILES = MediaStore.Files.getContentUri(EXTERNAL);
    public static final Uri URI_IMAGES = MediaStore.Images.Media.getContentUri(EXTERNAL);
    public static final Uri URI_VIDEOS = MediaStore.Video.Media.getContentUri(EXTERNAL);

    public static boolean isMediaUri(Uri uri) {
        return uri != null && Objects.equals(uri.getScheme(), "content") && Objects.equals(uri.getAuthority(), "media");
    }

    public static boolean isMediaItemUri(Uri uri) {
        try {
            return isMediaUri(uri) && ContentUris.parseId(uri) != -1;
        } catch (NumberFormatException unused) {
            return false;
        }
    }

    public static Uri getMediaItemContentUri(Context context, StorageType storageType, String str, String str2) {
        String volume = StorageUtil.getVolume(storageType, context);
        if (volume == null) {
            return null;
        }
        ContentResolver contentResolver = context.getContentResolver();
        Uri uri = URI_FILES;
        OptCursor optCursor = new OptCursor(contentResolver.query(uri, new String[]{ExtensionColumns._ID}, SELECTION, new String[]{volume, str, str2}, null));
        try {
            if (!optCursor.moveToFirst()) {
                optCursor.close();
                return null;
            }
            Uri uriWithAppendedId = ContentUris.withAppendedId(uri, optCursor.getLong(ExtensionColumns._ID));
            optCursor.close();
            return uriWithAppendedId;
        } catch (Throwable th) {
            try {
                optCursor.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static long getSizeMediaItem(Context context, Uri uri) {
        if (!isMediaItemUri(uri) || !PermissionUtils.hasStoragePermission(context)) {
            return 0L;
        }
        OptCursor optCursor = new OptCursor(context, uri);
        try {
            if (optCursor.getCount() != 1 || !optCursor.moveToFirst()) {
                optCursor.close();
                return 0L;
            }
            long j = optCursor.getLong(ExtensionColumns.SIZE);
            optCursor.close();
            return j;
        } catch (Throwable th) {
            try {
                optCursor.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static String getDisplayNameMediaItem(Context context, Uri uri) {
        if (!isMediaItemUri(uri) || !PermissionUtils.hasStoragePermission(context)) {
            return null;
        }
        OptCursor optCursor = new OptCursor(context, uri);
        try {
            if (optCursor.getCount() != 1 || !optCursor.moveToFirst()) {
                optCursor.close();
                return null;
            }
            String string = optCursor.getString(ExtensionColumns.DISPLAY_NAME);
            optCursor.close();
            return string;
        } catch (Throwable th) {
            try {
                optCursor.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    public static CinemaMediaItemData getCinemaMediaItems(Context context, Uri uri) {
        CinemaMediaItemData cinemaMediaItemData = new CinemaMediaItemData();
        if (isMediaItemUri(uri) && PermissionUtils.hasStoragePermission(context)) {
            OptCursor optCursor = new OptCursor(context, uri);
            try {
                if (optCursor.getCount() == 1 && optCursor.moveToFirst()) {
                    cinemaMediaItemData.setVolumeName(optCursor.getString(ExtensionColumns.VOLUME_NAME));
                    cinemaMediaItemData.setRelativePath(optCursor.getString(ExtensionColumns.RELATIVE_PATH));
                    cinemaMediaItemData.setDisplayName(optCursor.getString(ExtensionColumns.DISPLAY_NAME));
                }
                optCursor.close();
            } catch (Throwable th) {
                try {
                    optCursor.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        return cinemaMediaItemData;
    }

    public static Uri getMediaUri(int i) {
        if (i == 1) {
            return MediaStore.Images.Media.getContentUri(EXTERNAL);
        }
        if (i == 3) {
            return MediaStore.Video.Media.getContentUri(EXTERNAL);
        }
        return MediaStore.Files.getContentUri(EXTERNAL);
    }

    public static void deleteVideoFile(Context context, StorageType storageType, String str) {
        String volume = StorageUtil.getVolume(storageType, context);
        if (volume == null) {
            CamLog.m79e("Unable to delete file.");
            return;
        }
        String strSubstring = str.substring(str.indexOf(Environment.DIRECTORY_DCIM), str.lastIndexOf(File.separator) + 1);
        String strSubstring2 = str.substring(str.lastIndexOf(File.separator) + 1);
        ContentResolver contentResolver = context.getContentResolver();
        Uri contentUri = MediaStore.Video.Media.getContentUri(volume);
        String[] strArr = {strSubstring, strSubstring2};
        Bundle bundle = new Bundle();
        bundle.putString("android:query-arg-sql-selection", "relative_path LIKE ?  AND _display_name LIKE ? ");
        bundle.putStringArray("android:query-arg-sql-selection-args", strArr);
        bundle.putInt("android:query-arg-match-pending", 1);
        if (contentResolver.delete(contentUri, bundle) != 1) {
            CamLog.m79e("Unable to delete file.");
        } else {
            CamLog.m77d("outputFile delete success");
        }
    }

    public static void deleteVideoFile(Context context, Uri uri) {
        ContentResolver contentResolver = context.getContentResolver();
        Bundle bundle = new Bundle();
        bundle.putInt("android:query-arg-match-pending", 1);
        if (contentResolver.delete(uri, bundle) != 1) {
            CamLog.m79e("Unable to delete file.");
        } else {
            CamLog.m77d("outputFile delete success");
        }
    }

    public static Uri insertVideoMedia(Context context, StorageType storageType, String str, String str2) {
        String volume = StorageUtil.getVolume(storageType, context);
        if (volume == null) {
            return null;
        }
        ContentResolver contentResolver = context.getContentResolver();
        ContentValues contentValues = new ContentValues();
        contentValues.put(ExtensionColumns.DISPLAY_NAME, str2);
        contentValues.put(ExtensionColumns.MIME_TYPE, "video/mp4");
        contentValues.put(ExtensionColumns.RELATIVE_PATH, str);
        contentValues.put("is_pending", (Integer) 1);
        return contentResolver.insert(MediaStore.Video.Media.getContentUri(volume), contentValues);
    }

    public static void releasePending(Context context, Uri uri) {
        if (uri != null) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("is_pending", (Integer) 0);
            try {
                context.getContentResolver().update(uri, contentValues, null, null);
            } catch (IllegalArgumentException e) {
                CamLog.m78e("Release pending failed. ", e);
            } catch (IllegalStateException e2) {
                CamLog.m78e("Release pending failed. ", e2);
            }
        }
    }

    public static String getAbsolutePathFromContentUri(Context context, Uri uri) {
        CinemaMediaItemData cinemaMediaItems = getCinemaMediaItems(context, uri);
        String volumePathFromVolumeName = StorageUtil.getVolumePathFromVolumeName(context, cinemaMediaItems.getVolumeName());
        if (volumePathFromVolumeName == null || cinemaMediaItems.getVolumeName() == null || cinemaMediaItems.getDisplayName() == null || cinemaMediaItems.getRelativePath() == null) {
            return null;
        }
        return volumePathFromVolumeName + File.separator + cinemaMediaItems.getRelativePath() + cinemaMediaItems.getDisplayName();
    }

    public static Float calculatePlayRefreshRate(Context context, ContentRecordSettingsItem contentRecordSettingsItem, Uri uri) {
        int videoFpsFromFile;
        if (contentRecordSettingsItem != null) {
            videoFpsFromFile = ProjectFps.getIntValue(contentRecordSettingsItem.getProjectFps());
        } else {
            videoFpsFromFile = getVideoFpsFromFile(context, uri);
        }
        float f = videoFpsFromFile;
        Display.Mode[] supportedModes = ((DisplayManager) context.getSystemService("display")).getDisplay(0).getSupportedModes();
        Float f2 = null;
        if (supportedModes.length <= 0) {
            return null;
        }
        ArrayList<Float> arrayList = new ArrayList();
        for (Display.Mode mode : supportedModes) {
            arrayList.add(Float.valueOf(mode.getRefreshRate()));
        }
        Collections.sort(arrayList);
        for (Float f3 : arrayList) {
            if (f3.floatValue() > f) {
                f2 = f3;
                break;
            }
        }
        return f2 == null ? (Float) arrayList.get(arrayList.size() - 1) : f2;
    }

    private static int getVideoFpsFromFile(Context context, Uri uri) {
        try {
            AssetFileDescriptor assetFileDescriptorOpenAssetFileDescriptor = context.getContentResolver().openAssetFileDescriptor(uri, "r");
            MediaExtractor mediaExtractor = new MediaExtractor();
            if (assetFileDescriptorOpenAssetFileDescriptor != null) {
                mediaExtractor.setDataSource(assetFileDescriptorOpenAssetFileDescriptor.getFileDescriptor(), assetFileDescriptorOpenAssetFileDescriptor.getStartOffset(), assetFileDescriptorOpenAssetFileDescriptor.getLength());
                int trackCount = mediaExtractor.getTrackCount();
                for (int i = 0; i < trackCount; i++) {
                    MediaFormat trackFormat = mediaExtractor.getTrackFormat(i);
                    if (trackFormat.getString(VideoCombineFormat.KEY_MIME).startsWith("video/") && trackFormat.containsKey("frame-rate")) {
                        return trackFormat.getInteger("frame-rate");
                    }
                }
            }
        } catch (FileNotFoundException e) {
            CamLog.m84w("Fail to find file with Uri " + uri, e);
        } catch (IOException e2) {
            CamLog.m84w("Failed to set data source", e2);
        }
        return 0;
    }
}
