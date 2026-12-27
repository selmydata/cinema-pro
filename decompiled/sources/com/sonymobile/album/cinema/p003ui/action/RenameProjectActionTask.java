package com.sonymobile.album.cinema.p003ui.action;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.DatabaseUtils;
import android.os.Handler;
import android.os.HandlerThread;
import android.text.TextUtils;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.CinemaMediaItemData;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;

/* JADX INFO: loaded from: classes.dex */
public class RenameProjectActionTask extends ProgressActionTask {
    private static final int DELAY_TIME = 1000;
    private final Callback mCallBack;
    private final ContentResolver mContentResolver;
    private final Context mContext;
    private HandlerThread mDirectoryMonitoringThread = new HandlerThread("directory_monitoring", 5);
    private final Handler mHandler;
    private String[] mParams;
    private final StorageType mStorageType;

    public interface Callback {
        void onFailed();

        void onFinished();
    }

    public RenameProjectActionTask(Context context, Callback callback, StorageType storageType, String... strArr) {
        this.mContext = context.getApplicationContext();
        this.mContentResolver = context.getContentResolver();
        this.mHandler = new Handler(context.getMainLooper());
        this.mCallBack = callback;
        this.mStorageType = storageType;
        this.mParams = strArr;
    }

    @Override // com.sonymobile.album.cinema.p003ui.action.ProgressActionTask
    protected void doInBackground() {
        String[] strArr = this.mParams;
        if (strArr.length < 2 || strArr.length % 2 != 0) {
            throw new IllegalArgumentException();
        }
        String str = null;
        int i = 0;
        String str2 = null;
        while (true) {
            String[] strArr2 = this.mParams;
            if (i >= strArr2.length / 2) {
                break;
            }
            int i2 = i * 2;
            String str3 = strArr2[i2];
            i++;
            str2 = strArr2[i2 + 1];
            str = str3;
        }
        if (str == null || str2 == null) {
            CamLog.m79e("Project name is not set");
            return;
        }
        String projectRelativePath = ProjectPathUtils.getProjectRelativePath(str);
        final String projectRelativePath2 = ProjectPathUtils.getProjectRelativePath(str2);
        this.mDirectoryMonitoringThread.start();
        final Handler handler = new Handler(this.mDirectoryMonitoringThread.getLooper());
        handler.postDelayed(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.RenameProjectActionTask.1
            @Override // java.lang.Runnable
            public void run() {
                if (!FileUtils.exists(RenameProjectActionTask.this.mContext, RenameProjectActionTask.this.mStorageType, projectRelativePath2)) {
                    handler.postDelayed(this, 1000L);
                } else {
                    RenameProjectActionTask.this.notifyFinished();
                }
            }
        }, 1000L);
        if (FileUtils.rename(this.mContext, FileUtils.getDocumentUri(this.mContext, this.mStorageType, projectRelativePath), str2) == null) {
            notifyFailed();
        } else if (!renameFinalFilms(str, str2)) {
            notifyFailed();
        } else {
            deletePrivateDb(str);
        }
    }

    private void notifyFailed() {
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.RenameProjectActionTask.2
            @Override // java.lang.Runnable
            public void run() {
                RenameProjectActionTask.this.mDirectoryMonitoringThread.quit();
                RenameProjectActionTask.this.mCallBack.onFailed();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyFinished() {
        this.mHandler.post(new Runnable() { // from class: com.sonymobile.album.cinema.ui.action.RenameProjectActionTask.3
            @Override // java.lang.Runnable
            public void run() {
                RenameProjectActionTask.this.mDirectoryMonitoringThread.quit();
                RenameProjectActionTask.this.mCallBack.onFinished();
            }
        });
    }

    private boolean renameFinalFilms(String str, String str2) {
        String str3 = Constants.CREATION_FILE_NAME_PREFIX + str + Constants.CINEMA_FILENAME_SEPARATOR;
        String str4 = Constants.CREATION_FILE_NAME_PREFIX + str2 + Constants.CINEMA_FILENAME_SEPARATOR;
        OptCursor optCursor = new OptCursor(this.mContentResolver.query(MediaUtils.URI_FILES, new String[]{ExtensionColumns._ID, "media_type", ExtensionColumns.VOLUME_NAME, ExtensionColumns.RELATIVE_PATH, ExtensionColumns.DISPLAY_NAME}, "volume_name=? AND _display_name GLOB ? ", new String[]{StorageUtil.getVolume(this.mStorageType, this.mContext), str3 + "*"}, null));
        while (optCursor.moveToNext()) {
            try {
                CinemaMediaItemData cinemaMediaItemData = new CinemaMediaItemData();
                String string = optCursor.getString(ExtensionColumns.DISPLAY_NAME);
                if (string != null) {
                    String strReplaceFirst = string.replaceFirst(str3, str4);
                    if (optCursor.getLong("media_type") == 1) {
                        string = "SCREEN_GRABS/" + string;
                    }
                    long j = optCursor.getLong("media_type");
                    cinemaMediaItemData.setVolumeName(optCursor.getString(ExtensionColumns.VOLUME_NAME));
                    cinemaMediaItemData.setRelativePath(optCursor.getString(ExtensionColumns.RELATIVE_PATH) + optCursor.getString(ExtensionColumns.DISPLAY_NAME));
                    cinemaMediaItemData.setDisplayName(string);
                    if (!renameFile(j, cinemaMediaItemData, strReplaceFirst)) {
                        optCursor.close();
                        return false;
                    }
                } else {
                    optCursor.close();
                    return false;
                }
            } catch (Throwable th) {
                try {
                    optCursor.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        optCursor.close();
        return true;
    }

    private boolean renameFile(long j, CinemaMediaItemData cinemaMediaItemData, String str) {
        String displayName = cinemaMediaItemData.getDisplayName();
        if (FileUtils.rename(this.mContext, FileUtils.getDocumentUri(this.mContext, this.mStorageType, cinemaMediaItemData.getRelativePath()), str) == null) {
            return false;
        }
        if (TextUtils.equals(displayName, str)) {
            return true;
        }
        String str2 = "_data=" + DatabaseUtils.sqlEscapeString(displayName);
        ContentValues contentValues = new ContentValues();
        OptCursor optCursor = new OptCursor(ProjectDatabaseManager.getInstance().query(this.mContext, "", null, str2, null, null, this.mStorageType));
        while (optCursor.moveToNext()) {
            try {
                for (int i = 0; i < optCursor.getColumnCount(); i++) {
                    contentValues.put(optCursor.getColumnName(i), optCursor.getString(i));
                }
                if (j == 1) {
                    str = "SCREEN_GRABS/" + str;
                }
                contentValues.put("_data", str);
            } catch (Throwable th) {
                try {
                    optCursor.close();
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                }
                throw th;
            }
        }
        optCursor.close();
        if (contentValues.size() <= 0) {
            return true;
        }
        ProjectDatabaseManager.getInstance().update(this.mContext, "", contentValues, str2, null, this.mStorageType);
        return true;
    }

    private void deletePrivateDb(String str) {
        ProjectDatabaseManager.getInstance().deletePrivateDatabase(this.mContext, ProjectPathUtils.getPrivateDatabaseDirectoryPath(this.mContext, this.mStorageType, str));
    }
}
