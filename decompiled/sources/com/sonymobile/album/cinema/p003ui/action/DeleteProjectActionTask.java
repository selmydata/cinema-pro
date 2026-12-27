package com.sonymobile.album.cinema.p003ui.action;

import android.content.ContentResolver;
import android.content.ContentUris;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class DeleteProjectActionTask extends ProgressActionTask {
    private static final String IMAGE_SELECTION = "(media_type=1 AND volume_name=? AND relative_path=?)";
    private static final String[] PROJECTION = {ExtensionColumns._ID};
    private static final String SELECTION = "(media_type=3 AND volume_name=? AND relative_path=?) OR (media_type=1 AND volume_name=? AND relative_path=?)";
    private static final String VIDEO_SELECTION = "(media_type=3 AND volume_name=? AND relative_path=?)";
    private ContentResolver mContentResolver;
    private Context mContext;
    private String mProjectName;
    private final StorageType mStorageType;

    public DeleteProjectActionTask(Context context, StorageType storageType, String str) {
        this.mContext = context;
        this.mContentResolver = context.getContentResolver();
        this.mStorageType = storageType;
        this.mProjectName = str;
    }

    @Override // com.sonymobile.album.cinema.p003ui.action.ProgressActionTask
    protected void doInBackground() {
        String str = this.mProjectName;
        if (str == null) {
            return;
        }
        String projectRelativePath = ProjectPathUtils.getProjectRelativePath(str);
        Uri documentUri = FileUtils.getDocumentUri(this.mContext, this.mStorageType, projectRelativePath);
        if (documentUri != null && FileUtils.exists(this.mContext, documentUri)) {
            ProjectDatabaseManager.getInstance().deletePrivateDatabase(this.mContext, ProjectPathUtils.getPrivateDatabaseDirectoryPath(this.mContext, this.mStorageType, this.mProjectName));
            String str2 = projectRelativePath + Constants.FILE_PROJECT_DB;
            if (FileUtils.exists(this.mContext, this.mStorageType, str2) && !FileUtils.delete(this.mContext, this.mStorageType, str2)) {
                CamLog.m85w("Failed to delete content info db.");
            }
            String str3 = projectRelativePath + Constants.FILE_PROJECT_INFO;
            if (FileUtils.exists(this.mContext, this.mStorageType, str3) && !FileUtils.delete(this.mContext, this.mStorageType, str3)) {
                CamLog.m85w("Failed to delete project info file.");
            }
            List<Uri> deleteUriList = getDeleteUriList(this.mProjectName);
            int size = deleteUriList.size();
            publishProgress(0, Integer.valueOf(size));
            int i = 0;
            for (Uri uri : deleteUriList) {
                if (this.mContentResolver.delete(uri, null) < 1) {
                    CamLog.m79e("Failed to delete content. uri = " + uri);
                }
                i++;
                publishProgress(Integer.valueOf(i), Integer.valueOf(size));
            }
            if (!FileUtils.delete(this.mContext, documentUri)) {
                CamLog.m79e("Failed to delete project directory.");
            }
        }
        this.mContentResolver.notifyChange(MediaUtils.URI_FILES, null);
    }

    private List<Uri> getDeleteUriList(String str) {
        ArrayList arrayList = new ArrayList();
        String volume = StorageUtil.getVolume(this.mStorageType, this.mContext);
        Cursor cursorQuery = this.mContext.getContentResolver().query(MediaUtils.URI_FILES, PROJECTION, SELECTION, new String[]{volume, ProjectPathUtils.getProjectRelativePath(str), volume, ProjectPathUtils.getScreenGrabsRelativePath(str)}, null);
        if (cursorQuery != null) {
            try {
                if (cursorQuery.getCount() > 0) {
                    while (cursorQuery.moveToNext()) {
                        arrayList.add(ContentUris.withAppendedId(MediaUtils.URI_FILES, cursorQuery.getLong(cursorQuery.getColumnIndex(ExtensionColumns._ID))));
                    }
                    if (cursorQuery != null) {
                        cursorQuery.close();
                    }
                    return arrayList;
                }
            } catch (Throwable th) {
                if (cursorQuery != null) {
                    try {
                        cursorQuery.close();
                    } catch (Throwable th2) {
                        th.addSuppressed(th2);
                    }
                }
                throw th;
            }
        }
        if (cursorQuery != null) {
            cursorQuery.close();
        }
        return arrayList;
    }
}
