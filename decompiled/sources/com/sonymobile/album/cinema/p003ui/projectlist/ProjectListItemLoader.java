package com.sonymobile.album.cinema.p003ui.projectlist;

import android.content.Context;
import android.database.Cursor;
import androidx.core.os.CancellationSignal;
import com.sonymobile.album.cinema.p003ui.common.BaseItemLoader;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class ProjectListItemLoader extends BaseItemLoader<Map<String, ProjectListItem>> {
    private StorageType mStorageType;

    public ProjectListItemLoader(Context context, StorageType storageType) {
        super(context, MediaUtils.URI_FILES, storageType);
        this.mStorageType = storageType;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    protected Cursor query(Context context, CancellationSignal cancellationSignal) {
        return ProjectListDataRepository.query(getContext(), this.mStorageType, false, cancellationSignal);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseItemLoader
    public Map<String, ProjectListItem> readCursor(OptCursor optCursor) {
        HashMap map = new HashMap();
        if (!StorageUtil.isStorageMounted(getContext(), this.mStorageType)) {
            return map;
        }
        while (optCursor.moveToNext()) {
            long j = optCursor.getLong(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_ID);
            String string = optCursor.getString(ProjectListDataRepository.ProjectListColumns.PROJECT_BUCKET);
            String string2 = optCursor.getString(ProjectListDataRepository.ProjectListColumns.PROJECT_BUCKET_DISPLAY_NAME);
            String string3 = optCursor.getString(ProjectListDataRepository.ProjectListColumns.PROJECT_VOLUME_NAME);
            String string4 = optCursor.getString(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_MIME_TYPE);
            int i = optCursor.getInt(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_ORIENTATION);
            long j2 = optCursor.getLong(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_DATE_TAKEN);
            if (j2 <= 0) {
                j2 = optCursor.getLong(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_DATE_MODIFIED) * 1000;
            }
            map.put(CinemaProject.getProjectKey(string3, string), new ProjectListItem(j, string, string2, string3, string4, i, j2, optCursor.getInt(ProjectListDataRepository.ProjectListColumns.NUMBER_OF_CLIPS), optCursor.getInt(ProjectListDataRepository.ProjectListColumns.NUMBER_OF_SCREEN_GRABS)));
        }
        return map;
    }
}
