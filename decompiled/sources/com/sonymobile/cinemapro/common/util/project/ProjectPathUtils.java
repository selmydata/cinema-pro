package com.sonymobile.cinemapro.common.util.project;

import android.content.Context;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ProjectPathUtils.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J \u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\u0004H\u0007J\u0010\u0010\n\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0004H\u0007J\u0010\u0010\u000b\u001a\u00020\u00042\u0006\u0010\f\u001a\u00020\u0004H\u0007J\u0012\u0010\r\u001a\u00020\u00042\b\b\u0002\u0010\t\u001a\u00020\u0004H\u0007J\u0010\u0010\u000e\u001a\u00020\u00042\u0006\u0010\t\u001a\u00020\u0004H\u0007¨\u0006\u000f"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;", "", "()V", "getPrivateDatabaseDirectoryPath", "", "context", "Landroid/content/Context;", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "projectName", "getProjectInfoRelativePath", "getProjectNameFromPath", "relativePath", "getProjectRelativePath", "getScreenGrabsRelativePath", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectPathUtils {
    public static final ProjectPathUtils INSTANCE = new ProjectPathUtils();

    @JvmStatic
    public static final String getProjectRelativePath() {
        return getProjectRelativePath$default(null, 1, null);
    }

    private ProjectPathUtils() {
    }

    public static /* synthetic */ String getProjectRelativePath$default(String str, int i, Object obj) {
        if ((i & 1) != 0) {
            str = "";
        }
        return getProjectRelativePath(str);
    }

    @JvmStatic
    public static final String getProjectRelativePath(String projectName) {
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        StringBuilder sb = new StringBuilder();
        sb.append(Constants.CINEMA_DCIM_PATH);
        sb.append(SharedPrefsTranslator.CONNECTOR_SLASH);
        if (projectName.length() == 0) {
            String string = sb.toString();
            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
            return string;
        }
        sb.append("PROJECTS/");
        sb.append(projectName);
        sb.append(SharedPrefsTranslator.CONNECTOR_SLASH);
        String string2 = sb.toString();
        Intrinsics.checkNotNullExpressionValue(string2, "run(...)");
        return string2;
    }

    @JvmStatic
    public static final String getScreenGrabsRelativePath(String projectName) {
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        String str = getProjectRelativePath(projectName) + "SCREEN_GRABS/";
        Intrinsics.checkNotNullExpressionValue(str, "run(...)");
        return str;
    }

    @JvmStatic
    public static final String getProjectInfoRelativePath(String projectName) {
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        String str = Constants.CINEMA_PROJECT_DCIM_PATH + projectName + "/.project_info";
        Intrinsics.checkNotNullExpressionValue(str, "run(...)");
        return str;
    }

    @JvmStatic
    public static final String getPrivateDatabaseDirectoryPath(Context context, StorageType storageType, String projectName) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        String str = context.getFilesDir().getAbsolutePath() + SharedPrefsTranslator.CONNECTOR_SLASH + StorageUtil.getStorageRootId(context, storageType) + SharedPrefsTranslator.CONNECTOR_SLASH + projectName;
        Intrinsics.checkNotNullExpressionValue(str, "run(...)");
        return str;
    }

    @JvmStatic
    public static final String getProjectNameFromPath(String relativePath) {
        Intrinsics.checkNotNullParameter(relativePath, "relativePath");
        String str = relativePath;
        if (StringsKt.contains$default((CharSequence) str, (CharSequence) Constants.PROJECTS_DIR_NAME, false, 2, (Object) null)) {
            String str2 = (String) StringsKt.split$default((CharSequence) str, new String[]{"PROJECTS/"}, false, 0, 6, (Object) null).get(1);
            String strSubstring = str2.substring(0, StringsKt.indexOf$default((CharSequence) str2, SharedPrefsTranslator.CONNECTOR_SLASH, 0, false, 6, (Object) null));
            Intrinsics.checkNotNullExpressionValue(strSubstring, "this as java.lang.String…ing(startIndex, endIndex)");
            return strSubstring;
        }
        return "";
    }
}
