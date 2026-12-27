package com.sonymobile.album.cinema.p003ui.cinemalist;

import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import androidx.core.os.CancellationSignal;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonymobile.album.cinema.p003ui.common.BaseItemLoader;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
class CinemaItemLoader extends BaseItemLoader<Map<String, CinemaItem>> {
    private final String mProjectName;
    private final StorageType mStorageType;

    public CinemaItemLoader(Context context, StorageType storageType, String str) {
        super(context, MediaUtils.URI_FILES, storageType);
        this.mStorageType = storageType;
        this.mProjectName = str;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    protected Cursor query(Context context, CancellationSignal cancellationSignal) {
        return CinemaListDataRepository.query(getContext(), new StorageType[]{this.mStorageType}, cancellationSignal);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    public Map<String, CinemaItem> readCursor(OptCursor optCursor) {
        HashMap map = new HashMap();
        if (StorageUtil.isStorageMounted(getContext(), this.mStorageType) && optCursor.getCount() > 0) {
            Set<String> flaggedContents = getFlaggedContents();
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
                map.put(uriWithAppendedId.getPath(), new CinemaItem(j, uriWithAppendedId, string3, string4, string5, string, string2, j2, j3, i, i2, j4, flaggedContents.contains(string5), null));
            }
        }
        return map;
    }

    private Set<String> getFlaggedContents() {
        HashSet hashSet = new HashSet();
        OptCursor optCursorQuery = query();
        while (optCursorQuery.moveToNext()) {
            try {
                hashSet.add(optCursorQuery.getString("_data"));
            } catch (Throwable th) {
                if (optCursorQuery != null) {
                    try {
                        optCursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        if (optCursorQuery != null) {
            optCursorQuery.close();
        }
        return hashSet;
    }

    private OptCursor query() {
        return new OptCursor(ProjectDatabaseManager.getInstance().query(getContext(), this.mProjectName, null, "flagged=1", null, null, this.mStorageType));
    }
}
