package com.sonymobile.album.cinema.p003ui;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import com.sonymobile.album.cinema.p003ui.cinemalist.CinemaListDataRepository;
import com.sonymobile.album.cinema.util.ThumbnailUtils;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class CinemaListTopItemTask implements Runnable {
    private final Context mContext;
    private TaskListener mTaskListener;

    CinemaListTopItemTask(Context context) {
        this.mContext = context.getApplicationContext();
    }

    @Override // java.lang.Runnable
    public void run() {
        final TopItem topItem = getTopItem();
        new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.sonymobile.album.cinema.ui.CinemaListTopItemTask.1
            @Override // java.lang.Runnable
            public void run() {
                if (CinemaListTopItemTask.this.mTaskListener != null) {
                    CinemaListTopItemTask.this.mTaskListener.onSuccess(topItem);
                }
            }
        });
    }

    private TopItem getTopItem() {
        if (!PermissionUtils.hasStoragePermission(this.mContext)) {
            return null;
        }
        List<StorageType> grantedStorageTypes = StorageUtil.getGrantedStorageTypes(this.mContext);
        if (grantedStorageTypes.isEmpty()) {
            return null;
        }
        OptCursor optCursorQuery = CinemaListDataRepository.query(this.mContext, (StorageType[]) grantedStorageTypes.toArray(new StorageType[0]), null);
        try {
            if (optCursorQuery.moveToFirst()) {
                TopItem topItem = new TopItem();
                topItem.setCount(optCursorQuery.getCount());
                topItem.setId(optCursorQuery.getLong(ExtensionColumns._ID));
                try {
                    topItem.setBitmap(ThumbnailUtils.getVideoThumbnail(this.mContext, topItem.getId(), TopActivity.THUMBNAIL_SIZE));
                    if (optCursorQuery != null) {
                        optCursorQuery.close();
                    }
                    return topItem;
                } catch (InterruptedException unused) {
                    if (optCursorQuery != null) {
                        optCursorQuery.close();
                    }
                    return null;
                }
            }
            if (optCursorQuery != null) {
                optCursorQuery.close();
            }
            OptCursor optCursorQueryScreenGrab = CinemaListDataRepository.queryScreenGrab(this.mContext, (StorageType[]) grantedStorageTypes.toArray(new StorageType[0]), null);
            try {
                if (!optCursorQueryScreenGrab.moveToFirst()) {
                    if (optCursorQueryScreenGrab != null) {
                        optCursorQueryScreenGrab.close();
                    }
                    return null;
                }
                TopItem topItem2 = new TopItem();
                topItem2.setId(optCursorQueryScreenGrab.getLong(ExtensionColumns._ID));
                topItem2.setBitmap(ThumbnailUtils.getImageThumbnail(this.mContext, topItem2.getId(), TopActivity.THUMBNAIL_SIZE));
                if (optCursorQueryScreenGrab != null) {
                    optCursorQueryScreenGrab.close();
                }
                return topItem2;
            } catch (Throwable th) {
                if (optCursorQueryScreenGrab != null) {
                    try {
                        optCursorQueryScreenGrab.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        } catch (Throwable th3) {
            if (optCursorQuery != null) {
                try {
                    optCursorQuery.close();
                } catch (Throwable th4) {
                    th3.addSuppressed(th4);
                }
            }
            throw th3;
        }
    }

    void setTaskListener(TaskListener taskListener) {
        this.mTaskListener = taskListener;
    }
}
