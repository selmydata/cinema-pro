package com.sonymobile.album.cinema.p003ui.screengrab;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import androidx.core.content.ContentResolverCompat;
import androidx.core.os.CancellationSignal;
import com.sonyericsson.album.video.common.Constants;
import com.sonymobile.album.cinema.p003ui.common.BaseItemLoader;
import com.sonymobile.cinemapro.common.util.CinemaContentFileHelper;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class ScreenGrabItemLoader extends BaseItemLoader<Map<String, ScreenGrabItem>> {
    private final Map<String, Boolean> mContentFlags;
    private final Map<String, ContentRecordSettingsItem> mContentRecordSettingsItems;
    private final String mProjectName;
    private StorageType mStorageType;
    private List<Uri> mUriList;

    public ScreenGrabItemLoader(Context context, String str, StorageType storageType) {
        this(context, str, null, storageType);
    }

    public ScreenGrabItemLoader(Context context, String str, List<Uri> list, StorageType storageType) {
        super(context, MediaUtils.URI_FILES, storageType);
        this.mContentFlags = new HashMap();
        this.mContentRecordSettingsItems = new HashMap();
        this.mUriList = list;
        this.mStorageType = storageType;
        this.mProjectName = str;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    protected Cursor query(Context context, CancellationSignal cancellationSignal) {
        String strCreateSelectionForContentScheme;
        String[] strArr;
        List<Uri> list = this.mUriList;
        if (list == null) {
            strArr = new String[]{StorageUtil.getVolume(this.mStorageType, getContext()), ProjectPathUtils.getScreenGrabsRelativePath(this.mProjectName)};
            strCreateSelectionForContentScheme = "volume_name=? AND relative_path=?";
        } else {
            strCreateSelectionForContentScheme = CinemaContentFileHelper.createSelectionForContentScheme(list);
            strArr = null;
        }
        String str = strCreateSelectionForContentScheme;
        return ContentResolverCompat.query(getContext().getContentResolver(), MediaUtils.URI_IMAGES, null, str, strArr, null, cancellationSignal);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    public Map<String, ScreenGrabItem> readCursor(OptCursor optCursor) {
        ScreenGrabItemLoader screenGrabItemLoader = this;
        HashMap map = new HashMap();
        if (StorageUtil.isStorageMounted(getContext(), screenGrabItemLoader.mStorageType) && optCursor.getCount() > 0) {
            loadContentMetadata();
            while (optCursor.moveToNext()) {
                long j = optCursor.getLong(ExtensionColumns._ID);
                String string = optCursor.getString(ExtensionColumns.MIME_TYPE);
                String string2 = optCursor.getString(Constants.Intent.KEY_TITLE_OLD);
                String string3 = optCursor.getString(ExtensionColumns.VOLUME_NAME);
                String string4 = optCursor.getString(ExtensionColumns.RELATIVE_PATH);
                String str = "SCREEN_GRABS/" + optCursor.getString(ExtensionColumns.DISPLAY_NAME);
                long j2 = optCursor.getLong("datetaken");
                long j3 = optCursor.getLong(ExtensionColumns.DATE_ADDED);
                long j4 = optCursor.getLong("date_modified");
                int i = optCursor.getInt("width");
                int i2 = optCursor.getInt("height");
                int i3 = optCursor.getInt(ExtensionColumns.SIZE);
                int i4 = optCursor.getInt("orientation");
                Uri uriWithAppendedId = ContentUris.withAppendedId(MediaUtils.URI_IMAGES, j);
                Boolean bool = screenGrabItemLoader.mContentFlags.get(str);
                if (bool == null) {
                    bool = false;
                }
                if (j2 == 0) {
                    j2 = 1000 * j4;
                }
                map.put(uriWithAppendedId.getPath(), new ScreenGrabItem(j, uriWithAppendedId, string3, string4, str, string, string2, j2, j3, j4, i, i2, i3, i4, bool.booleanValue(), screenGrabItemLoader.mContentRecordSettingsItems.get(str)));
                screenGrabItemLoader = this;
            }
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
