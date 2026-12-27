package com.sonymobile.album.cinema.p003ui.project;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import androidx.core.content.ContentResolverCompat;
import androidx.core.os.CancellationSignal;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonymobile.album.cinema.p003ui.common.BaseItemLoader;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.MemoryCacheManager;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class ClipItemLoader extends BaseItemLoader<Map<String, ClipItem>> {
    private static final String SELECTION = "relative_path=? AND volume_name=?";
    private final MemoryCacheManager mCacheManager;
    private final Map<String, Boolean> mContentFlags;
    private final Map<String, ContentRecordSettingsItem> mContentRecordSettingsItems;
    private final String mProjectName;
    private final StorageType mStorageType;

    ClipItemLoader(Context context, MemoryCacheManager memoryCacheManager, StorageType storageType, String str) {
        super(context, MediaUtils.URI_FILES, storageType);
        this.mContentFlags = new HashMap();
        this.mContentRecordSettingsItems = new HashMap();
        this.mCacheManager = memoryCacheManager;
        this.mStorageType = storageType;
        this.mProjectName = str;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    protected Cursor query(Context context, CancellationSignal cancellationSignal) {
        return ContentResolverCompat.query(getContext().getContentResolver(), MediaUtils.URI_VIDEOS, null, SELECTION, new String[]{ProjectPathUtils.getProjectRelativePath(this.mProjectName), StorageUtil.getVolume(this.mStorageType, getContext())}, null, cancellationSignal);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    public Map<String, ClipItem> readCursor(OptCursor optCursor) {
        String str;
        HashMap map = new HashMap();
        if (!StorageUtil.isStorageMounted(getContext(), this.mStorageType) || optCursor.getCount() <= 0) {
            return map;
        }
        loadContentMetadata();
        while (optCursor.moveToNext()) {
            long j = optCursor.getLong(ExtensionColumns._ID);
            String string = optCursor.getString(ExtensionColumns.MIME_TYPE);
            String string2 = optCursor.getString(Constants.Intent.KEY_TITLE_OLD);
            String string3 = optCursor.getString(ExtensionColumns.VOLUME_NAME);
            String string4 = optCursor.getString(ExtensionColumns.RELATIVE_PATH);
            String string5 = optCursor.getString(ExtensionColumns.DISPLAY_NAME);
            long j2 = optCursor.getLong("datetaken");
            long j3 = optCursor.getLong("date_modified");
            int i = optCursor.getInt("width");
            int i2 = optCursor.getInt("height");
            long j4 = optCursor.getLong(MediaPlayerHandler.BUNDLE_DURATION);
            Uri uriWithAppendedId = ContentUris.withAppendedId(MediaUtils.URI_VIDEOS, j);
            Boolean bool = this.mContentFlags.get(string5);
            if (bool == null) {
                bool = false;
            }
            HashMap map2 = map;
            ClipItemCaptureRate clipItemCaptureRate = (ClipItemCaptureRate) this.mCacheManager.get(j + com.sonymobile.cinemapro.common.util.Constants.CINEMA_FILENAME_SEPARATOR + uriWithAppendedId.getPath());
            if (clipItemCaptureRate == null) {
                str = "";
            } else {
                str = clipItemCaptureRate.captureRate;
            }
            map2.put(uriWithAppendedId.getPath(), new ClipItem(j, uriWithAppendedId, string3, string4, string5, string, string2, j2, j3, i, i2, j4, bool.booleanValue(), str, this.mContentRecordSettingsItems.get(string5)));
            map = map2;
        }
        return map;
    }

    private void loadContentMetadata() {
        this.mContentFlags.clear();
        this.mContentRecordSettingsItems.clear();
        OptCursor optCursor = new OptCursor(ProjectDatabaseManager.getInstance().query(getContext(), this.mProjectName, null, null, null, null, this.mStorageType));
        while (optCursor.moveToNext()) {
            try {
                String string = optCursor.getString("_data");
                this.mContentFlags.put(string, Boolean.valueOf(optCursor.getInt(ProjectDataStore.ContentMetadata.FLAGGED) != 0));
                this.mContentRecordSettingsItems.put(string, new ContentRecordSettingsItem(optCursor.getString(ProjectDataStore.ContentMetadata.RESOLUTION), optCursor.getString(ProjectDataStore.ContentMetadata.PROJECT_FPS), optCursor.getString(ProjectDataStore.ContentMetadata.FPS), optCursor.getString(ProjectDataStore.ContentMetadata.LOOK), optCursor.getString(ProjectDataStore.ContentMetadata.LENS), optCursor.getString(ProjectDataStore.ContentMetadata.STABILIZER), optCursor.getString(ProjectDataStore.ContentMetadata.WHITE_BALANCE), optCursor.getString(ProjectDataStore.ContentMetadata.TEMPERATURE), optCursor.getFloat(ProjectDataStore.ContentMetadata.AB), optCursor.getFloat(ProjectDataStore.ContentMetadata.GM), optCursor.getInt("iso"), optCursor.getFloat(ProjectDataStore.ContentMetadata.SHUTTER_ANGLE), optCursor.getString(ProjectDataStore.ContentMetadata.FOCUS), optCursor.getString(ProjectDataStore.ContentMetadata.AUDIO_LEVEL)));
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
        optCursor.close();
    }
}
