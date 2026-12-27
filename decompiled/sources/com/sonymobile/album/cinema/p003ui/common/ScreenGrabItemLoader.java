package com.sonymobile.album.cinema.p003ui.common;

import android.content.Context;
import android.database.Cursor;
import androidx.core.content.ContentResolverCompat;
import androidx.core.os.CancellationSignal;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.database.NullCursor;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabItemLoader extends BaseItemLoader<ScreenGrabItem> {
    private static final String[] PROJECTION = {ExtensionColumns._ID, ExtensionColumns.VOLUME_NAME, ExtensionColumns.DISPLAY_NAME, "orientation"};
    private static final String SELECTION = "volume_name=? AND relative_path=?";
    private static final String SORT_ORDER = "_id DESC ";
    private final String mProjectName;
    private final StorageType mStorageType;

    public ScreenGrabItemLoader(Context context, StorageType storageType, String str) {
        super(context, MediaUtils.URI_IMAGES, storageType);
        this.mStorageType = storageType;
        this.mProjectName = str;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    protected Cursor query(Context context, CancellationSignal cancellationSignal) {
        String volume = StorageUtil.getVolume(this.mStorageType, getContext());
        String screenGrabsRelativePath = ProjectPathUtils.getScreenGrabsRelativePath(this.mProjectName);
        if (!FileUtils.exists(getContext(), this.mStorageType, screenGrabsRelativePath)) {
            return new NullCursor();
        }
        return ContentResolverCompat.query(getContext().getContentResolver(), MediaUtils.URI_IMAGES, PROJECTION, SELECTION, new String[]{volume, screenGrabsRelativePath}, SORT_ORDER, cancellationSignal);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    public ScreenGrabItem readCursor(OptCursor optCursor) {
        ScreenGrabItem screenGrabItem = new ScreenGrabItem(0L, null, 0, 0, null, "");
        if (!StorageUtil.isStorageMounted(getContext(), this.mStorageType) || !optCursor.moveToFirst()) {
            return screenGrabItem;
        }
        return new ScreenGrabItem(optCursor.getLong(ExtensionColumns._ID), "SCREEN_GRABS/" + optCursor.getString(ExtensionColumns.DISPLAY_NAME), optCursor.getInt("orientation"), optCursor.getCount(), optCursor.getString(ExtensionColumns.VOLUME_NAME), optCursor.getString(ExtensionColumns.DISPLAY_NAME));
    }
}
