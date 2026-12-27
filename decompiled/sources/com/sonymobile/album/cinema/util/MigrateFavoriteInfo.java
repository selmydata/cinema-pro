package com.sonymobile.album.cinema.util;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.os.Environment;
import android.text.TextUtils;
import androidx.core.content.ContentResolverCompat;
import com.sonyericsson.cameracommon.mediasaving.MediaSavingConstants;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.database.SqlOps;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.project.ProjectDatabaseManager;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class MigrateFavoriteInfo {
    private static final String[] PROJECTION;
    private static final String SELECTION;
    private static final String[] SELECTION_ARGS;
    private static final String SORT_ORDER;
    private Context mContext;

    static {
        String str = Environment.DIRECTORY_DCIM + "/XPERIA/CINEMA_PRO/*";
        PROJECTION = new String[]{ExtensionColumns._ID, ExtensionColumns.RELATIVE_PATH, ExtensionColumns.DISPLAY_NAME, ExtensionColumns.MIME_TYPE};
        SELECTION = "relative_path GLOB ?  AND is_favorite GLOB ?  AND volume_name GLOB ? ";
        SELECTION_ARGS = new String[]{str, SqlOps.FLAG_TRUE, "external_primary"};
        SORT_ORDER = "relative_path DESC ";
    }

    public MigrateFavoriteInfo(Context context) {
        this.mContext = context;
    }

    public boolean registerNewFavoriteInfoTable() {
        return migrateCinemaContents();
    }

    private boolean migrateCinemaContents() {
        Cursor allCinemaDirContents = getAllCinemaDirContents();
        boolean z = false;
        if (allCinemaDirContents == null) {
            if (allCinemaDirContents != null) {
                allCinemaDirContents.close();
            }
            return false;
        }
        try {
            int columnIndex = allCinemaDirContents.getColumnIndex(ExtensionColumns._ID);
            int columnIndex2 = allCinemaDirContents.getColumnIndex(ExtensionColumns.RELATIVE_PATH);
            int columnIndex3 = allCinemaDirContents.getColumnIndex(ExtensionColumns.DISPLAY_NAME);
            int columnIndex4 = allCinemaDirContents.getColumnIndex(ExtensionColumns.MIME_TYPE);
            ArrayList<ContentValues> arrayList = new ArrayList<>();
            ArrayList<String> arrayList2 = new ArrayList<>();
            ArrayList<String> arrayList3 = new ArrayList<>();
            String str = null;
            boolean zInsertAndDeleteContents = true;
            while (allCinemaDirContents.moveToNext()) {
                if (Thread.currentThread().isInterrupted()) {
                    if (allCinemaDirContents != null) {
                        allCinemaDirContents.close();
                    }
                    return z;
                }
                int i = allCinemaDirContents.getInt(columnIndex);
                String string = allCinemaDirContents.getString(columnIndex2);
                String string2 = allCinemaDirContents.getString(columnIndex4);
                String string3 = allCinemaDirContents.getString(columnIndex3);
                String projectPath = getProjectPath(string);
                if (projectPath != null) {
                    if (str == null) {
                        str = projectPath;
                    }
                    if (!projectPath.equals(str)) {
                        zInsertAndDeleteContents &= insertAndDeleteContents(str, arrayList, arrayList2, arrayList3);
                        arrayList.clear();
                        arrayList2.clear();
                        arrayList3.clear();
                        str = projectPath;
                    }
                    if (string2.equals(MediaSavingConstants.MEDIA_TYPE_JPEG_MIME)) {
                        string3 = "SCREEN_GRABS/" + string3;
                        arrayList2.add(String.valueOf(i));
                    } else {
                        if (!string2.equals("video/mp4")) {
                            if (allCinemaDirContents == null) {
                                return false;
                            }
                            allCinemaDirContents.close();
                            return false;
                        }
                        arrayList3.add(String.valueOf(i));
                    }
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("_data", string3);
                    contentValues.put(ProjectDataStore.ContentMetadata.FLAGGED, (Integer) 1);
                    arrayList.add(contentValues);
                }
                z = false;
            }
            if (str != null) {
                zInsertAndDeleteContents &= insertAndDeleteContents(str, arrayList, arrayList2, arrayList3);
            }
            if (allCinemaDirContents != null) {
                allCinemaDirContents.close();
            }
            return zInsertAndDeleteContents;
        } catch (Throwable th) {
            if (allCinemaDirContents == null) {
                throw th;
            }
            try {
                allCinemaDirContents.close();
                throw th;
            } catch (Throwable th2) {
                th.addSuppressed(th2);
                throw th;
            }
        }
    }

    private Cursor getAllCinemaDirContents() {
        if (PermissionUtils.hasStoragePermission(this.mContext)) {
            return ContentResolverCompat.query(this.mContext.getContentResolver(), MediaUtils.URI_FILES, PROJECTION, SELECTION, SELECTION_ARGS, SORT_ORDER, null);
        }
        return null;
    }

    private boolean insertAndDeleteContents(String str, ArrayList<ContentValues> arrayList, ArrayList<String> arrayList2, ArrayList<String> arrayList3) {
        ProjectDatabaseManager.getInstance().bulkInsert(this.mContext, getProjectName(str), (ContentValues[]) arrayList.toArray(new ContentValues[0]), StorageType.INTERNAL);
        return deleteMediaRating((String[]) arrayList2.toArray(new String[arrayList2.size()]), (String[]) arrayList3.toArray(new String[arrayList3.size()]));
    }

    private boolean deleteMediaRating(String[] strArr, String[] strArr2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("is_favorite", (Integer) 0);
        return strArr.length + strArr2.length == (strArr.length != 0 ? this.mContext.getContentResolver().update(MediaUtils.URI_IMAGES, contentValues, new StringBuilder("_id IN (").append(TextUtils.join(",", strArr)).append(")").toString(), null) : 0) + (strArr2.length != 0 ? this.mContext.getContentResolver().update(MediaUtils.URI_VIDEOS, contentValues, new StringBuilder("_id IN (").append(TextUtils.join(",", strArr2)).append(")").toString(), null) : 0);
    }

    public String getProjectPath(String str) {
        if (str == null || !str.startsWith(Environment.DIRECTORY_DCIM + Constants.CINEMA_DIR)) {
            return null;
        }
        return str.contains("SCREEN_GRABS/") ? str.substring(0, str.length() - 13) : str;
    }

    public String getProjectName(String str) {
        if (str == null || !str.startsWith(Environment.DIRECTORY_DCIM + Constants.CINEMA_DIR)) {
            return null;
        }
        return str.substring((Environment.DIRECTORY_DCIM + "/XPERIA/CINEMA_PRO/PROJECTS/").length(), str.length() - 1);
    }
}
