package com.sonymobile.album.cinema.p003ui.action;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class FavoriteActionTask extends ProgressActionTask {
    private static final int BULK_SIZE = 200;
    private final ContentResolver mContentResolver;
    private final Context mContext;
    private final boolean mFlagged;
    private ContentItem[] mItems;
    private final StorageType mStorageType;

    public FavoriteActionTask(Context context, boolean z, StorageType storageType, ContentItem... contentItemArr) {
        this.mContext = context.getApplicationContext();
        this.mContentResolver = context.getContentResolver();
        this.mFlagged = z;
        this.mStorageType = storageType;
        this.mItems = contentItemArr;
    }

    @Override // com.sonymobile.album.cinema.p003ui.action.ProgressActionTask
    protected void doInBackground() {
        Arrays.sort(this.mItems, new ContentItemComparator());
        int i = 0;
        int i2 = 0;
        while (true) {
            ContentItem[] contentItemArr = this.mItems;
            if (i < contentItemArr.length) {
                if (!contentItemArr[i2].relativePath.equals(this.mItems[i].relativePath)) {
                    update(this.mItems[i2].relativePath, this.mItems, i2, i);
                    i2 = i;
                }
                i++;
            } else {
                String str = contentItemArr[i2].relativePath;
                ContentItem[] contentItemArr2 = this.mItems;
                update(str, contentItemArr2, i2, contentItemArr2.length);
                this.mContentResolver.notifyChange(MediaUtils.URI_FILES, null);
                return;
            }
        }
    }

    private void update(String str, ContentItem[] contentItemArr, int i, int i2) {
        ContentValues[] contentValuesArr = new ContentValues[Math.min(contentItemArr.length, 200)];
        String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(str);
        int i3 = i2 - 1;
        while (i <= i3) {
            int i4 = i % 200;
            ContentValues contentValues = contentValuesArr[i4];
            if (contentValues == null) {
                contentValuesArr[i4] = new ContentValues();
            } else {
                contentValues.clear();
            }
            contentValuesArr[i4].put("_data", contentItemArr[i].displayName);
            contentValuesArr[i4].put(ProjectDataStore.ContentMetadata.FLAGGED, Boolean.valueOf(this.mFlagged));
            if (i4 == 199) {
                ProjectDatabaseManager.getInstance().bulkInsert(this.mContext, projectNameFromPath, contentValuesArr, this.mStorageType);
            } else if (i == i3) {
                ProjectDatabaseManager.getInstance().bulkInsert(this.mContext, projectNameFromPath, (ContentValues[]) Arrays.copyOf(contentValuesArr, i4 + 1), this.mStorageType);
            }
            i++;
        }
    }
}
