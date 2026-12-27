package com.sonymobile.album.cinema.p003ui;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import androidx.core.content.MimeTypeFilter;
import com.sonymobile.album.cinema.p003ui.projectlist.ProjectListDataRepository;
import com.sonymobile.album.cinema.util.ThumbnailUtils;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class ProjectTopItemTask implements Runnable {
    private final Context mContext;
    private TaskListener mTaskListener;

    ProjectTopItemTask(Context context) {
        this.mContext = context.getApplicationContext();
    }

    @Override // java.lang.Runnable
    public void run() {
        final TopItem topItem = getTopItem();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.sonymobile.album.cinema.ui.ProjectTopItemTask.1
            @Override // java.lang.Runnable
            public void run() {
                if (ProjectTopItemTask.this.mTaskListener != null) {
                    ProjectTopItemTask.this.mTaskListener.onSuccess(topItem);
                }
            }
        });
    }

    private TopItem getTopItem() {
        TopItem topItem;
        if (!PermissionUtils.hasStoragePermission(this.mContext)) {
            return null;
        }
        List<StorageType> grantedStorageTypes = StorageUtil.getGrantedStorageTypes(this.mContext);
        Iterator<StorageType> it = grantedStorageTypes.iterator();
        int count = 0;
        while (it.hasNext()) {
            OptCursor optCursorQuery = ProjectListDataRepository.query(this.mContext, it.next(), true, null);
            try {
                if (optCursorQuery.moveToFirst()) {
                    count += optCursorQuery.getCount();
                }
                if (optCursorQuery != null) {
                    optCursorQuery.close();
                }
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
        if (grantedStorageTypes.isEmpty()) {
            topItem = null;
        } else {
            topItem = new TopItem();
            topItem.setCount(count);
            OptCursor optCursorQueryLatestProjectContents = ProjectListDataRepository.queryLatestProjectContents(this.mContext, (StorageType[]) grantedStorageTypes.toArray(new StorageType[0]), null);
            try {
                if (optCursorQueryLatestProjectContents.moveToFirst()) {
                    topItem.setId(optCursorQueryLatestProjectContents.getLong(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_ID));
                    topItem.setMimeType(optCursorQueryLatestProjectContents.getString(ProjectListDataRepository.ProjectListColumns.LATEST_DATA_MIME_TYPE));
                }
                if (optCursorQueryLatestProjectContents != null) {
                    optCursorQueryLatestProjectContents.close();
                }
            } catch (Throwable th3) {
                if (optCursorQueryLatestProjectContents != null) {
                    try {
                        optCursorQueryLatestProjectContents.close();
                    } catch (Throwable th4) {
                        th3.addSuppressed(th4);
                    }
                }
                throw th3;
            }
        }
        if (topItem == null) {
            return null;
        }
        try {
            if (MimeTypeFilter.matches(topItem.getMimeType(), Constants.MIME_TYPE_VIDEOS)) {
                topItem.setBitmap(ThumbnailUtils.getVideoThumbnail(this.mContext, topItem.getId(), TopActivity.THUMBNAIL_SIZE));
            } else if (MimeTypeFilter.matches(topItem.getMimeType(), Constants.MIME_TYPE_IMAGES)) {
                topItem.setBitmap(ThumbnailUtils.getImageThumbnail(this.mContext, topItem.getId(), TopActivity.THUMBNAIL_SIZE));
            }
            return topItem;
        } catch (InterruptedException unused) {
            return null;
        }
    }

    void setTaskListener(TaskListener taskListener) {
        this.mTaskListener = taskListener;
    }
}
