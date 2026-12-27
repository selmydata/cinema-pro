package com.sonymobile.cinemapro.common.util.project;

import android.content.Context;
import com.sonymobile.cinemapro.common.util.BackgroundWorker;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Iterator;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class CinemaProject {
    private static final String CINEMA_CLIP_FILE_NAME_PREFIX = "MOV_CINEMA_CLIP_";
    private static final String CINEMA_FILE_NAME_DATE_FORMAT = "yyyyMMddHHmmssSSS";
    public static final int MAX_CLIP_NUMBER = 999;
    private static final String PROJECT_NAME_FORMAT = "yyyy-MM-dd_HH-mm-ss";
    private static final String SCREEN_GRAB_FILE_NAME_PREFIX = "IMG_CINEMA_CLIP_";
    private static final String TAG = "CinemaProject";
    public static final String VIDEO_FILE_NAME_PATTERN = "MOV_CINEMA_CLIP_\\d{3}_\\d{17}" + ".mp4".toLowerCase(Locale.US) + "\\z";
    public static final String IMAGE_FILE_NAME_PATTERN = "IMG_CINEMA_CLIP_\\d{3}_\\d{17}" + ".JPG".toLowerCase(Locale.US) + "\\z";

    private CinemaProject() {
    }

    public static ProjectInfo createProject(String str, StorageType storageType) {
        if (str == null) {
            str = createNewProjectName();
        }
        return new ProjectInfo(str, storageType);
    }

    public static String createNewProjectName() {
        return new SimpleDateFormat(PROJECT_NAME_FORMAT, Locale.US).format(Calendar.getInstance().getTime());
    }

    public static String getNewCinemaClipFileName(Context context, ProjectInfo projectInfo) {
        if (projectInfo == null) {
            return null;
        }
        return createClipFileName(context, projectInfo, projectInfo.getLastClipId() + 1);
    }

    public static String getNewCinemaScreenGrabName(Context context, ProjectInfo projectInfo) {
        if (projectInfo == null) {
            return null;
        }
        return createScreenGrabFileName(context, projectInfo);
    }

    public static boolean writeProjectParams(final Context context, final ProjectInfo projectInfo) {
        if (projectInfo == null) {
            return false;
        }
        BackgroundWorker backgroundWorker = new BackgroundWorker(context, TAG);
        backgroundWorker.getHandler().post(new Runnable() { // from class: com.sonymobile.cinemapro.common.util.project.CinemaProject.1
            @Override // java.lang.Runnable
            public void run() throws Throwable {
                CinemaProject.writeProjectParamsInternal(context, projectInfo.getStorageType(), projectInfo);
            }
        });
        try {
            backgroundWorker.quit();
            return true;
        } catch (InterruptedException e) {
            CamLog.m78e("failed to quit the write project info handler", e);
            return false;
        }
    }

    public static boolean createProjectDir(Context context, ProjectInfo projectInfo) {
        return (StorageUtil.getTreeUri(context, projectInfo.getStorageType()) == null || FileUtils.mkdirs(context, projectInfo.getStorageType(), projectInfo.getProjectRelativePath()) == null) ? false : true;
    }

    public static boolean isProjectInfoExists(Context context, StorageType storageType, String str) {
        return FileUtils.exists(context, storageType, ProjectPathUtils.getProjectInfoRelativePath(str));
    }

    public static boolean isClipReachedMax(ProjectInfo projectInfo) {
        return projectInfo != null && projectInfo.getLastClipId() >= 999;
    }

    public static ProjectInfo loadProjectInfo(Context context, StorageType storageType, String str) {
        if (!StorageUtil.isStorageAccessGranted(context, storageType)) {
            CamLog.m79e("Access permission is not granted");
            return null;
        }
        String projectInfoRelativePath = ProjectPathUtils.getProjectInfoRelativePath(str);
        if (projectInfoRelativePath == null) {
            return null;
        }
        if (!FileUtils.exists(context, storageType, projectInfoRelativePath)) {
            CamLog.m79e("Project info file not found");
            return null;
        }
        Iterator<String> it = FileUtils.readAllLines(context, storageType, projectInfoRelativePath).iterator();
        while (it.hasNext()) {
            ProjectInfo projectInfoDeserialize = ProjectInfo.deserialize(it.next());
            if (projectInfoDeserialize != null) {
                projectInfoDeserialize.setProjectName(str);
                projectInfoDeserialize.setStorageType(storageType);
                projectInfoDeserialize.setProjectRelativePath(ProjectPathUtils.getProjectRelativePath(str));
                try {
                    if (projectInfoDeserialize.fpsText != null) {
                        projectInfoDeserialize.fpsValue = Double.parseDouble(projectInfoDeserialize.fpsText);
                    }
                } catch (NumberFormatException unused) {
                }
                return projectInfoDeserialize;
            }
        }
        return null;
    }

    public static String getProjectKey(String str, String str2) {
        String str3 = str + Constants.CINEMA_FILENAME_SEPARATOR + str2;
        return str3.endsWith(SharedPrefsTranslator.CONNECTOR_SLASH) ? str3.substring(0, str3.lastIndexOf(SharedPrefsTranslator.CONNECTOR_SLASH)) : str3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void writeProjectParamsInternal(Context context, StorageType storageType, ProjectInfo projectInfo) throws Throwable {
        FileUtils.writeDocument(context, FileUtils.createNewFile(context, storageType, ProjectPathUtils.getProjectInfoRelativePath(projectInfo.getProjectName())), projectInfo.getSerialized());
    }

    private static String createClipFileName(Context context, ProjectInfo projectInfo, int i) {
        return createFileName(context, projectInfo.getStorageType(), projectInfo.getProjectRelativePath(), "MOV_CINEMA_CLIP_", ".mp4".toLowerCase(Locale.US), 0, i);
    }

    private static String createScreenGrabFileName(Context context, ProjectInfo projectInfo) {
        String screenGrabsRelativePath = ProjectPathUtils.getScreenGrabsRelativePath(projectInfo.getProjectName());
        if (FileUtils.exists(context, projectInfo.getStorageType(), screenGrabsRelativePath) || FileUtils.mkdirs(context, projectInfo.getStorageType(), screenGrabsRelativePath) != null) {
            return createFileName(context, projectInfo.getStorageType(), screenGrabsRelativePath, SCREEN_GRAB_FILE_NAME_PREFIX, ".JPG".toLowerCase(Locale.US), 0, projectInfo.getLastClipId() + 1);
        }
        return null;
    }

    private static String createFileName(Context context, StorageType storageType, String str, String str2, String str3, int i, int i2) {
        Date time = Calendar.getInstance().getTime();
        String str4 = str + str2 + String.format(Locale.US, "%03d", Integer.valueOf(i2)) + Constants.CINEMA_FILENAME_SEPARATOR + new SimpleDateFormat(CINEMA_FILE_NAME_DATE_FORMAT, Locale.US).format(time) + str3;
        if (!isClipNameDuplicated(context, storageType, str4)) {
            return str4;
        }
        if (i >= 2) {
            throw new RuntimeException();
        }
        return createFileName(context, storageType, str, str2, str3, i + 1, i2);
    }

    private static boolean isClipNameDuplicated(Context context, StorageType storageType, String str) {
        return FileUtils.exists(context, storageType, str);
    }
}
