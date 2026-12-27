package com.sonymobile.album.cinema.p003ui.action;

import android.content.ContentResolver;
import android.content.Context;
import com.sonymobile.album.cinema.p003ui.common.ContentItem;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class DeleteActionTask extends ProgressActionTask {
    private final ContentResolver mContentResolver;
    private final Context mContext;
    private ContentItem[] mItems;
    private final StorageType mStorageType;

    public DeleteActionTask(Context context, StorageType storageType, ContentItem... contentItemArr) {
        this.mContext = context.getApplicationContext();
        this.mContentResolver = context.getContentResolver();
        this.mStorageType = storageType;
        this.mItems = contentItemArr;
    }

    @Override // com.sonymobile.album.cinema.p003ui.action.ProgressActionTask
    protected void doInBackground() {
        publishProgress(0, Integer.valueOf(this.mItems.length));
        Arrays.sort(this.mItems, new ContentItemComparator());
        int i = 0;
        int i2 = 0;
        while (true) {
            ContentItem[] contentItemArr = this.mItems;
            if (i < contentItemArr.length) {
                if (!contentItemArr[i2].relativePath.equals(this.mItems[i].relativePath)) {
                    delete(this.mItems[i2].relativePath, this.mItems, i2, i);
                    i2 = i;
                }
                i++;
            } else {
                String str = contentItemArr[i2].relativePath;
                ContentItem[] contentItemArr2 = this.mItems;
                delete(str, contentItemArr2, i2, contentItemArr2.length);
                publishProgress(Integer.valueOf(this.mItems.length), Integer.valueOf(this.mItems.length));
                this.mContentResolver.notifyChange(MediaUtils.URI_FILES, null);
                return;
            }
        }
    }

    private void delete(String str, ContentItem[] contentItemArr, int i, int i2) {
        String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(str);
        String projectRelativePath = ProjectPathUtils.getProjectRelativePath(projectNameFromPath);
        int i3 = i2 - 1;
        int i4 = 0;
        while (i <= i3) {
            int i5 = i + 1;
            int iRound = Math.round((i5 / this.mItems.length) * 100.0f);
            ProjectDataStore.ContentMetadata.delete(this.mContext, projectNameFromPath, contentItemArr[i].displayName, this.mStorageType);
            deleteFile(projectRelativePath + contentItemArr[i].displayName);
            if (i4 != iRound) {
                publishProgress(Integer.valueOf(i5), Integer.valueOf(contentItemArr.length));
                i4 = iRound;
            }
            i = i5;
        }
    }

    private void deleteFile(String str) {
        FileUtils.delete(this.mContext, this.mStorageType, str);
    }
}
