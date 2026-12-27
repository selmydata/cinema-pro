package com.sonymobile.album.cinema.p003ui.projectlist;

import android.content.Context;
import android.database.MatrixCursor;
import android.net.Uri;
import android.text.TextUtils;
import androidx.core.content.ContentResolverCompat;
import androidx.core.os.CancellationSignal;
import androidx.documentfile.provider.DocumentFile;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.database.SqlOps;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.CinemaProject;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ProjectListDataRepository {
    private static final String ALL_CONTENTS_SELECTION;
    private static final String[] ALL_CONTENTS_SELECTION_ARGS;
    private static final String CONTENTS_SELECTION;
    private static final String SORT_ID;
    private static final String SORT_ORDER;
    private static final String SORT_PROJECT_NAME;
    private static final String[] PROJECT_PROJECTION = {ExtensionColumns._ID, ExtensionColumns.DISPLAY_NAME, ExtensionColumns.VOLUME_NAME, "date_modified", ExtensionColumns.RELATIVE_PATH};
    private static final String PROJECT_SELECTION = "volume_name=? AND relative_path GLOB ? ";
    private static final String[] CONTENTS_PROJECTION = {ExtensionColumns._ID, ExtensionColumns.DISPLAY_NAME, ExtensionColumns.VOLUME_NAME, ExtensionColumns.RELATIVE_PATH, ExtensionColumns.MIME_TYPE, "orientation", "datetaken", "date_modified"};

    public interface ProjectListColumns {
        public static final String LATEST_DATA_DATE_MODIFIED = "latest_data_date_modified";
        public static final String LATEST_DATA_DATE_TAKEN = "latest_data_date_taken";
        public static final String LATEST_DATA_ID = "latest_data_id";
        public static final String LATEST_DATA_MIME_TYPE = "latest_data_mime_type";
        public static final String LATEST_DATA_ORIENTATION = "latest_data_orientation";
        public static final String NUMBER_OF_CLIPS = "number_of_clips";
        public static final String NUMBER_OF_SCREEN_GRABS = "number_of_screen_grabs";
        public static final String PROJECT_BUCKET = "project_bucket_name";
        public static final String PROJECT_BUCKET_DISPLAY_NAME = "project_bucket_display_name";
        public static final String PROJECT_VOLUME_NAME = "project_volume_name";
    }

    static {
        String strConcat = SqlOps.concat(SqlOps.concat("media_type=?", SqlOps.AND, "relative_path GLOB ? "), SqlOps.AND, "relative_path NOT GLOB ? ");
        CONTENTS_SELECTION = SqlOps.concat("volume_name=?", SqlOps.AND, strConcat);
        ALL_CONTENTS_SELECTION = SqlOps.concat(strConcat, SqlOps.OR, strConcat);
        ALL_CONTENTS_SELECTION_ARGS = new String[]{String.valueOf(3), Constants.CINEMA_PROJECT_DCIM_PATH + "*/", Constants.CINEMA_PROJECT_DCIM_PATH + "*/*/", String.valueOf(1), Constants.CINEMA_PROJECT_DCIM_PATH + "*/SCREEN_GRABS/", Constants.CINEMA_PROJECT_DCIM_PATH + "*/SCREEN_GRABS/*/"};
        SORT_ID = "_id DESC ";
        SORT_ORDER = "datetaken DESC ,relative_path,_display_name";
        SORT_PROJECT_NAME = "_display_name,_id";
    }

    public static OptCursor query(Context context, StorageType storageType, boolean z, CancellationSignal cancellationSignal) {
        return new OptCursor(createProjectListDataCursor(context, storageType, z, cancellationSignal));
    }

    public static OptCursor queryLatestProjectContents(Context context, StorageType[] storageTypeArr, CancellationSignal cancellationSignal) {
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{ProjectListColumns.LATEST_DATA_ID, ProjectListColumns.LATEST_DATA_MIME_TYPE});
        ArrayList arrayList = new ArrayList();
        for (StorageType storageType : storageTypeArr) {
            String volume = StorageUtil.getVolume(storageType, context);
            if (volume != null && !TextUtils.isEmpty(volume)) {
                arrayList.add("'" + volume + "'");
            }
        }
        OptCursor optCursor = new OptCursor(ContentResolverCompat.query(context.getContentResolver(), MediaUtils.URI_FILES, null, SqlOps.concat("volume_name IN (" + TextUtils.join(",", arrayList.toArray(new String[0])) + ")", SqlOps.AND, ALL_CONTENTS_SELECTION), ALL_CONTENTS_SELECTION_ARGS, SORT_ORDER, cancellationSignal));
        try {
            if (optCursor.moveToFirst()) {
                matrixCursor.addRow(new Object[]{Long.valueOf(optCursor.getLong(ExtensionColumns._ID)), optCursor.getString(ExtensionColumns.MIME_TYPE)});
            }
            optCursor.close();
            return new OptCursor(matrixCursor);
        } catch (Throwable th) {
            try {
                optCursor.close();
            } catch (Throwable th2) {
                th.addSuppressed(th2);
            }
            throw th;
        }
    }

    private static Map<String, ProjectData> getProjectMap(Context context, StorageType storageType, CancellationSignal cancellationSignal) {
        DocumentFile documentFileFromTreeUri;
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        Uri documentUri = FileUtils.getDocumentUri(context, storageType, Constants.CINEMA_PROJECT_DCIM_PATH);
        if (!FileUtils.exists(context, storageType, Constants.CINEMA_PROJECT_DCIM_PATH) || !FileUtils.isDirectory(context, documentUri) || (documentFileFromTreeUri = DocumentFile.fromTreeUri(context, documentUri)) == null) {
            return linkedHashMap;
        }
        for (DocumentFile documentFile : documentFileFromTreeUri.listFiles()) {
            if (cancellationSignal != null && cancellationSignal.isCanceled()) {
                return new LinkedHashMap();
            }
            String name = documentFile.getName();
            if (name != null && !name.isEmpty()) {
                String projectRelativePath = ProjectPathUtils.getProjectRelativePath(name);
                String volume = StorageUtil.getVolume(storageType, context);
                linkedHashMap.put(CinemaProject.getProjectKey(volume, projectRelativePath), new ProjectData(-1L, "", 0, 0L, documentFile.lastModified() / 1000, volume, projectRelativePath, name));
            }
        }
        return linkedHashMap;
    }

    private static Map<String, ProjectData> getClipDataMap(Context context, StorageType storageType, CancellationSignal cancellationSignal) throws Throwable {
        OptCursor optCursor;
        HashMap map = new HashMap();
        OptCursor optCursor2 = new OptCursor(ContentResolverCompat.query(context.getContentResolver(), MediaUtils.URI_FILES, CONTENTS_PROJECTION, CONTENTS_SELECTION, new String[]{StorageUtil.getVolume(storageType, context), String.valueOf(3), Constants.CINEMA_PROJECT_DCIM_PATH + "*/", Constants.CINEMA_PROJECT_DCIM_PATH + "*/*/"}, SORT_ID, cancellationSignal));
        while (optCursor2.moveToNext()) {
            try {
                String string = optCursor2.getString(ExtensionColumns.RELATIVE_PATH);
                String string2 = optCursor2.getString(ExtensionColumns.VOLUME_NAME);
                long j = optCursor2.getLong(ExtensionColumns._ID);
                String string3 = optCursor2.getString(ExtensionColumns.MIME_TYPE);
                int i = optCursor2.getInt("orientation");
                long j2 = optCursor2.getLong("datetaken");
                long j3 = optCursor2.getLong("date_modified");
                String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(string);
                String projectKey = CinemaProject.getProjectKey(string2, ProjectPathUtils.getProjectRelativePath(projectNameFromPath));
                ProjectData projectData = (ProjectData) map.get(projectKey);
                if (projectData == null) {
                    optCursor = optCursor2;
                    try {
                        ProjectData projectData2 = new ProjectData(j, string3, i, j2, j3, string2, string, projectNameFromPath);
                        projectData2.mClipsNumber = 1;
                        map.put(projectKey, projectData2);
                    } catch (Throwable th) {
                        th = th;
                        Throwable th2 = th;
                        try {
                            optCursor.close();
                            throw th2;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                            throw th2;
                        }
                    }
                } else {
                    optCursor = optCursor2;
                    projectData.mClipsNumber++;
                }
                optCursor2 = optCursor;
            } catch (Throwable th4) {
                th = th4;
                optCursor = optCursor2;
            }
        }
        optCursor2.close();
        return map;
    }

    private static Map<String, ProjectData> getScreenGrabDataMap(Context context, StorageType storageType, CancellationSignal cancellationSignal) {
        HashMap map = new HashMap();
        OptCursor optCursor = new OptCursor(ContentResolverCompat.query(context.getContentResolver(), MediaUtils.URI_FILES, CONTENTS_PROJECTION, CONTENTS_SELECTION, new String[]{StorageUtil.getVolume(storageType, context), String.valueOf(1), Constants.CINEMA_PROJECT_DCIM_PATH + "*/SCREEN_GRABS/", Constants.CINEMA_PROJECT_DCIM_PATH + "*/SCREEN_GRABS/*/"}, SORT_ID, cancellationSignal));
        while (optCursor.moveToNext()) {
            try {
                String string = optCursor.getString(ExtensionColumns.RELATIVE_PATH);
                String string2 = optCursor.getString(ExtensionColumns.VOLUME_NAME);
                long j = optCursor.getLong(ExtensionColumns._ID);
                String string3 = optCursor.getString(ExtensionColumns.MIME_TYPE);
                int i = optCursor.getInt("orientation");
                long j2 = optCursor.getLong("datetaken");
                long j3 = optCursor.getLong("date_modified");
                String projectNameFromPath = ProjectPathUtils.getProjectNameFromPath(string);
                String projectKey = CinemaProject.getProjectKey(string2, ProjectPathUtils.getProjectRelativePath(projectNameFromPath));
                ProjectData projectData = (ProjectData) map.get(projectKey);
                if (projectData == null) {
                    ProjectData projectData2 = new ProjectData(j, string3, i, j2, j3, string2, string, projectNameFromPath);
                    projectData2.mScreenGrabsNumber = 1;
                    map.put(projectKey, projectData2);
                } else {
                    projectData.mScreenGrabsNumber++;
                }
            } catch (Throwable th) {
                try {
                    optCursor.close();
                    throw th;
                } catch (Throwable th2) {
                    th.addSuppressed(th2);
                    throw th;
                }
            }
        }
        optCursor.close();
        return map;
    }

    private static MatrixCursor createProjectListDataCursor(Context context, StorageType storageType, boolean z, CancellationSignal cancellationSignal) throws Throwable {
        MatrixCursor matrixCursor = new MatrixCursor(new String[]{ProjectListColumns.LATEST_DATA_ID, ProjectListColumns.LATEST_DATA_MIME_TYPE, ProjectListColumns.LATEST_DATA_ORIENTATION, ProjectListColumns.LATEST_DATA_DATE_TAKEN, ProjectListColumns.LATEST_DATA_DATE_MODIFIED, ProjectListColumns.PROJECT_VOLUME_NAME, ProjectListColumns.PROJECT_BUCKET, ProjectListColumns.PROJECT_BUCKET_DISPLAY_NAME, ProjectListColumns.NUMBER_OF_CLIPS, ProjectListColumns.NUMBER_OF_SCREEN_GRABS});
        if (!StorageUtil.isStorageMounted(context, storageType)) {
            return matrixCursor;
        }
        Map<String, ProjectData> projectMap = getProjectMap(context, storageType, cancellationSignal);
        Map<String, ProjectData> clipDataMap = getClipDataMap(context, storageType, cancellationSignal);
        Map<String, ProjectData> screenGrabDataMap = getScreenGrabDataMap(context, storageType, cancellationSignal);
        for (String str : projectMap.keySet()) {
            ProjectData projectData = projectMap.get(str);
            if (projectData != null) {
                ProjectData projectData2 = clipDataMap.containsKey(str) ? clipDataMap.get(str) : null;
                ProjectData projectData3 = screenGrabDataMap.containsKey(str) ? screenGrabDataMap.get(str) : null;
                if (z) {
                    boolean zExists = FileUtils.exists(context, storageType, ProjectPathUtils.getProjectInfoRelativePath(projectData.mProjectName));
                    if (projectData2 != null || projectData3 != null || zExists) {
                    }
                }
                if (projectData2 == null && projectData3 == null) {
                    matrixCursor.addRow(projectData.toObjectArray());
                } else if (projectData3 == null) {
                    matrixCursor.addRow(projectData2.toObjectArray());
                } else if (projectData2 == null) {
                    matrixCursor.addRow(projectData3.toObjectArray());
                } else if (projectData2.mLatestDataId > projectData3.mLatestDataId) {
                    projectData2.mScreenGrabsNumber = projectData3.mScreenGrabsNumber;
                    matrixCursor.addRow(projectData2.toObjectArray());
                } else {
                    projectData3.mClipsNumber = projectData2.mClipsNumber;
                    matrixCursor.addRow(projectData3.toObjectArray());
                }
            }
        }
        return matrixCursor;
    }

    private static class ProjectData {
        private int mClipsNumber;
        private final long mLatestDataDateModified;
        private final long mLatestDataDateTaken;
        private final long mLatestDataId;
        private final String mLatestDataMimeType;
        private final int mLatestDataOrientation;
        private final String mProjectName;
        private final String mProjectRelativePath;
        private final String mProjectVolumeName;
        private int mScreenGrabsNumber;

        private ProjectData(long j, String str, int i, long j2, long j3, String str2, String str3, String str4) {
            this.mLatestDataId = j;
            this.mLatestDataMimeType = str;
            this.mLatestDataOrientation = i;
            this.mLatestDataDateTaken = j2;
            this.mLatestDataDateModified = j3;
            this.mProjectVolumeName = str2;
            this.mProjectRelativePath = str3;
            this.mProjectName = str4;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Object[] toObjectArray() {
            return new Object[]{Long.valueOf(this.mLatestDataId), this.mLatestDataMimeType, Integer.valueOf(this.mLatestDataOrientation), Long.valueOf(this.mLatestDataDateTaken), Long.valueOf(this.mLatestDataDateModified), this.mProjectVolumeName, this.mProjectRelativePath, this.mProjectName, Integer.valueOf(this.mClipsNumber), Integer.valueOf(this.mScreenGrabsNumber)};
        }
    }
}
