package com.sonyericsson.album.video.database;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteException;
import android.net.Uri;
import android.provider.MediaStore;
import android.text.TextUtils;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public class ExternalDataGetCallable implements Callable<VideoMetadata> {
    private static final int NO_IX = -1;
    private static final String[] PROJECTION = {ExtensionColumns._ID, "bookmark", Constants.Intent.KEY_TITLE_OLD, ExtensionColumns.MIME_TYPE, ExtensionColumns.SIZE, MediaPlayerHandler.BUNDLE_DURATION, ExtensionColumns.VOLUME_NAME, ExtensionColumns.RELATIVE_PATH, ExtensionColumns.DISPLAY_NAME, "datetaken", "width", "height"};
    private final Uri mContentUri;
    private final Context mContext;
    private final ContentResolver mResolver;

    public ExternalDataGetCallable(Context context, Uri uri) {
        if (context == null || uri == null) {
            throw new IllegalArgumentException("context, uri, should not be null");
        }
        this.mContext = context;
        this.mResolver = context.getContentResolver();
        this.mContentUri = uri;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // java.util.concurrent.Callable
    public VideoMetadata call() {
        return getDataSync();
    }

    public VideoMetadata getDataSync() {
        VideoMetadata videoMetadata = new VideoMetadata();
        videoMetadata.setContentUri(this.mContentUri);
        if (MediaUtils.isMediaUri(this.mContentUri)) {
            setVideoMetadata(this.mContentUri, videoMetadata);
        }
        return videoMetadata;
    }

    private void setVideoMetadata(Uri uri, VideoMetadata videoMetadata) {
        boolean zIsCameraContent = isCameraContent(videoMetadata);
        Cursor cursorQuery = this.mResolver.query(uri, PROJECTION, null, null, null);
        try {
            if (cursorQuery != null) {
                try {
                    boolean z = false;
                    if (cursorQuery.moveToFirst()) {
                        videoMetadata.setDuration(cursorQuery.getInt(cursorQuery.getColumnIndexOrThrow(MediaPlayerHandler.BUNDLE_DURATION)));
                        videoMetadata.setTitle(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(Constants.Intent.KEY_TITLE_OLD)));
                        videoMetadata.setMimeType(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(ExtensionColumns.MIME_TYPE)));
                        int i = getInt(cursorQuery, "width", 0);
                        videoMetadata.setWidth(i);
                        videoMetadata.setOriginalWidth(i);
                        int i2 = getInt(cursorQuery, "height", 0);
                        videoMetadata.setHeight(i2);
                        videoMetadata.setOriginalHeight(i2);
                        videoMetadata.setDateTaken(cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow("datetaken")));
                        long j = cursorQuery.getLong(cursorQuery.getColumnIndexOrThrow(ExtensionColumns._ID));
                        String string = cursorQuery.getString(cursorQuery.getColumnIndex(ExtensionColumns.VOLUME_NAME));
                        videoMetadata.setVolumeName(string);
                        StorageType storageTypeFromVolumeName = StorageUtil.getStorageTypeFromVolumeName(string);
                        String string2 = cursorQuery.getString(cursorQuery.getColumnIndex(ExtensionColumns.RELATIVE_PATH));
                        String string3 = cursorQuery.getString(cursorQuery.getColumnIndex(ExtensionColumns.DISPLAY_NAME));
                        String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(string2);
                        videoMetadata.setRelativePath(string2);
                        videoMetadata.setIsCameraContent(zIsCameraContent);
                        videoMetadata.setIsPreloadContent(false);
                        if (j > -1) {
                            videoMetadata.setMediaStoreUri(ContentUris.withAppendedId(MediaStore.Video.Media.EXTERNAL_CONTENT_URI, j));
                        }
                        loadAndSetContentMetadata(projectNameFromPath, storageTypeFromVolumeName, string3, videoMetadata);
                        z = true;
                    }
                    cursorQuery.close();
                    if (z) {
                        return;
                    }
                } catch (SQLiteException e) {
                    Logger.m71w("Exception occurred while querying media store", e);
                    cursorQuery.close();
                }
            }
            videoMetadata.setTitle(getFileNameFromUri());
        } catch (Throwable th) {
            cursorQuery.close();
            throw th;
        }
    }

    private boolean isCameraContent(VideoMetadata videoMetadata) {
        Uri contentUri = videoMetadata.getContentUri();
        if (contentUri == null) {
            return false;
        }
        return FileUtils.isDcimFolder(this.mContext, MediaUtils.getCinemaMediaItems(this.mContext, contentUri).getRelativePath());
    }

    private int getInt(Cursor cursor, String str, int i) {
        int columnIndex;
        return (!cursor.isClosed() && (columnIndex = cursor.getColumnIndex(str)) >= 0) ? cursor.getInt(columnIndex) : i;
    }

    private String getFileNameFromUri() {
        int iLastIndexOf;
        String displayNameMediaItem = MediaUtils.getDisplayNameMediaItem(this.mContext, this.mContentUri);
        if (TextUtils.isEmpty(displayNameMediaItem) || (iLastIndexOf = displayNameMediaItem.lastIndexOf(".")) == -1) {
            return null;
        }
        return displayNameMediaItem.substring(0, iLastIndexOf);
    }

    private void loadAndSetContentMetadata(String str, StorageType storageType, String str2, VideoMetadata videoMetadata) {
        OptCursor optCursor = new OptCursor(ProjectDatabaseManager.getInstance().query(this.mContext, str, null, "_data=?", new String[]{str2}, null, storageType));
        try {
            if (optCursor.moveToFirst()) {
                videoMetadata.setCinemaFlagged(optCursor.getInt(ProjectDataStore.ContentMetadata.FLAGGED) != 0);
                videoMetadata.setContentRecordSettingsItem(new ContentRecordSettingsItem(optCursor.getString(ProjectDataStore.ContentMetadata.RESOLUTION), optCursor.getString(ProjectDataStore.ContentMetadata.PROJECT_FPS), optCursor.getString(ProjectDataStore.ContentMetadata.FPS), optCursor.getString(ProjectDataStore.ContentMetadata.LOOK), optCursor.getString(ProjectDataStore.ContentMetadata.LENS), optCursor.getString(ProjectDataStore.ContentMetadata.STABILIZER), optCursor.getString(ProjectDataStore.ContentMetadata.WHITE_BALANCE), optCursor.getString(ProjectDataStore.ContentMetadata.TEMPERATURE), optCursor.getFloat(ProjectDataStore.ContentMetadata.AB), optCursor.getFloat(ProjectDataStore.ContentMetadata.GM), optCursor.getInt("iso"), optCursor.getFloat(ProjectDataStore.ContentMetadata.SHUTTER_ANGLE), optCursor.getString(ProjectDataStore.ContentMetadata.FOCUS), optCursor.getString(ProjectDataStore.ContentMetadata.AUDIO_LEVEL)));
            }
            optCursor.close();
        } catch (Throwable th) {
            try {
                optCursor.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }
}
