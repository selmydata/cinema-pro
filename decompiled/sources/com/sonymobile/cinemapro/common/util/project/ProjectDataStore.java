package com.sonymobile.cinemapro.common.util.project;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import androidx.exifinterface.media.ExifInterface;
import com.sonymobile.cinemapro.common.util.database.ContentValuesOperatorKt;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.ContentRecordSettingsItem;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;
import kotlin.p007io.CloseableKt;

/* JADX INFO: compiled from: ProjectDataStore.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0005\bÆ\u0002\u0018\u00002\u00020\u0001:\u0003\u0003\u0004\u0005B\u0007\b\u0002¢\u0006\u0002\u0010\u0002¨\u0006\u0006"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore;", "", "()V", "ContentMetadata", "DatabaseMetadata", "Method", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectDataStore {
    public static final ProjectDataStore INSTANCE = new ProjectDataStore();

    private ProjectDataStore() {
    }

    /* JADX INFO: compiled from: ProjectDataStore.kt */
    @Metadata(m88d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0007\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J(\u0010\u0015\u001a\u00020\u00162\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J*\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\u001b\u001a\u00020\u001cH\u0007J(\u0010\u001f\u001a\u00020 2\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u001b\u001a\u00020\u001c2\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u0004H\u0007J7\u0010!\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010\"\u001a\u00020\u001e2\u0006\u0010\u001b\u001a\u00020\u001cH\u0007¢\u0006\u0002\u0010#J7\u0010$\u001a\u0004\u0018\u00010\u00162\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00042\u0006\u0010\u001a\u001a\u00020\u00042\u0006\u0010%\u001a\u00020 2\u0006\u0010\u001b\u001a\u00020\u001cH\u0007¢\u0006\u0002\u0010&R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006'"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;", "", "()V", "AB", "", "AUDIO_LEVEL", "DATA", "FLAGGED", "FOCUS", "FPS", "GM", ExifInterface.TAG_RW2_ISO, "LENS", "LOOK", "PROJECT_FPS", "RESOLUTION", "SHUTTER_ANGLE", "STABILIZER", "TABLE", "TEMPERATURE", "WHITE_BALANCE", "delete", "", "context", "Landroid/content/Context;", "projectName", "data", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "getContentRecordSettings", "Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;", "isFlagged", "", "setContentRecordSettings", "contentRecordSettingsItem", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/Integer;", "setFlagged", ContentMetadata.FLAGGED, "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/Integer;", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class ContentMetadata {
        public static final String AB = "ab";
        public static final String AUDIO_LEVEL = "audio_level";
        public static final String DATA = "_data";
        public static final String FLAGGED = "flagged";
        public static final String FOCUS = "focus";
        public static final String FPS = "fps";
        public static final String GM = "gm";
        public static final ContentMetadata INSTANCE = new ContentMetadata();
        public static final String ISO = "iso";
        public static final String LENS = "lens";
        public static final String LOOK = "look";
        public static final String PROJECT_FPS = "project_fps";
        public static final String RESOLUTION = "resolution";
        public static final String SHUTTER_ANGLE = "shutter_angle";
        public static final String STABILIZER = "stabilizer";
        public static final String TABLE = "files";
        public static final String TEMPERATURE = "temperature";
        public static final String WHITE_BALANCE = "white_balance";

        private ContentMetadata() {
        }

        @JvmStatic
        public static final Integer setFlagged(Context context, String projectName, String data, boolean flagged, StorageType storageType) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(data, "data");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            ProjectDatabaseManager companion = ProjectDatabaseManager.INSTANCE.getInstance();
            ContentValues contentValues = new ContentValues();
            ContentValuesOperatorKt.set(contentValues, "_data", data);
            ContentValuesOperatorKt.set(contentValues, FLAGGED, Boolean.valueOf(flagged));
            Unit unit = Unit.INSTANCE;
            return Integer.valueOf(companion.insert(context, projectName, contentValues, storageType));
        }

        @JvmStatic
        public static final boolean isFlagged(Context context, StorageType storageType, String projectName, String data) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(data, "data");
            Cursor cursorQuery = ProjectDatabaseManager.INSTANCE.getInstance().query(context, projectName, new String[]{FLAGGED}, "_data=?", new String[]{data}, null, storageType);
            try {
                OptCursor optCursor = new OptCursor(cursorQuery);
                while (optCursor.moveToNext()) {
                    if (optCursor.getInt(FLAGGED) != 0) {
                        CloseableKt.closeFinally(cursorQuery, null);
                        return true;
                    }
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(cursorQuery, null);
                return false;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(cursorQuery, th);
                    throw th2;
                }
            }
        }

        @JvmStatic
        public static final int delete(Context context, String projectName, String data, StorageType storageType) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(data, "data");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            return ProjectDatabaseManager.INSTANCE.getInstance().delete(context, projectName, "_data=?", new String[]{data}, storageType);
        }

        @JvmStatic
        public static final Integer setContentRecordSettings(Context context, String projectName, String data, ContentRecordSettingsItem contentRecordSettingsItem, StorageType storageType) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(data, "data");
            Intrinsics.checkNotNullParameter(contentRecordSettingsItem, "contentRecordSettingsItem");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            ProjectDatabaseManager companion = ProjectDatabaseManager.INSTANCE.getInstance();
            ContentValues contentValues = new ContentValues();
            ContentValuesOperatorKt.set(contentValues, "_data", data);
            ContentValuesOperatorKt.set(contentValues, LOOK, contentRecordSettingsItem.getLook());
            ContentValuesOperatorKt.set(contentValues, RESOLUTION, contentRecordSettingsItem.getResolution());
            ContentValuesOperatorKt.set(contentValues, PROJECT_FPS, contentRecordSettingsItem.getProjectFps());
            ContentValuesOperatorKt.set(contentValues, FPS, contentRecordSettingsItem.getFps());
            ContentValuesOperatorKt.set(contentValues, LENS, contentRecordSettingsItem.getLens());
            ContentValuesOperatorKt.set(contentValues, STABILIZER, contentRecordSettingsItem.getStabilizer());
            ContentValuesOperatorKt.set(contentValues, WHITE_BALANCE, contentRecordSettingsItem.getWhiteBalance());
            ContentValuesOperatorKt.set(contentValues, TEMPERATURE, contentRecordSettingsItem.getTemperature());
            ContentValuesOperatorKt.set(contentValues, AB, Float.valueOf(contentRecordSettingsItem.getAb()));
            ContentValuesOperatorKt.set(contentValues, GM, Float.valueOf(contentRecordSettingsItem.getGm()));
            ContentValuesOperatorKt.set(contentValues, "iso", Integer.valueOf(contentRecordSettingsItem.getIso()));
            ContentValuesOperatorKt.set(contentValues, SHUTTER_ANGLE, Float.valueOf(contentRecordSettingsItem.getShutterAngle()));
            ContentValuesOperatorKt.set(contentValues, FOCUS, contentRecordSettingsItem.getFocus());
            ContentValuesOperatorKt.set(contentValues, AUDIO_LEVEL, contentRecordSettingsItem.getAudioLevel());
            Unit unit = Unit.INSTANCE;
            return Integer.valueOf(companion.insert(context, projectName, contentValues, storageType));
        }

        @JvmStatic
        public static final ContentRecordSettingsItem getContentRecordSettings(Context context, String projectName, String data, StorageType storageType) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(projectName, "projectName");
            Intrinsics.checkNotNullParameter(data, "data");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            OptCursor optCursor = new OptCursor(ProjectDatabaseManager.INSTANCE.getInstance().query(context, projectName, null, "_data=?", new String[]{data}, null, storageType));
            try {
                OptCursor optCursor2 = optCursor;
                if (optCursor2.moveToNext()) {
                    ContentRecordSettingsItem contentRecordSettingsItem = new ContentRecordSettingsItem(optCursor2.getString(RESOLUTION), optCursor2.getString(PROJECT_FPS), optCursor2.getString(FPS), optCursor2.getString(LOOK), optCursor2.getString(LENS), optCursor2.getString(STABILIZER), optCursor2.getString(WHITE_BALANCE), optCursor2.getString(TEMPERATURE), optCursor2.getFloat(AB), optCursor2.getFloat(GM), optCursor2.getInt("iso"), optCursor2.getFloat(SHUTTER_ANGLE), optCursor2.getString(FOCUS), optCursor2.getString(AUDIO_LEVEL));
                    CloseableKt.closeFinally(optCursor, null);
                    return contentRecordSettingsItem;
                }
                Unit unit = Unit.INSTANCE;
                CloseableKt.closeFinally(optCursor, null);
                return null;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(optCursor, th);
                    throw th2;
                }
            }
        }
    }

    /* JADX INFO: compiled from: ProjectDataStore.kt */
    @Metadata(m88d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0006\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\n"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$DatabaseMetadata;", "", "()V", "INT_VALUE", "", "KEY", "KEY_PROJECT_VERSION", "REAL_VALUE", "TABLE", "TEXT_VALUE", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class DatabaseMetadata {
        public static final DatabaseMetadata INSTANCE = new DatabaseMetadata();
        public static final String INT_VALUE = "int_value";
        public static final String KEY = "key";
        public static final String KEY_PROJECT_VERSION = "project_version";
        public static final String REAL_VALUE = "real_value";
        public static final String TABLE = "matadata";
        public static final String TEXT_VALUE = "text_value";

        private DatabaseMetadata() {
        }
    }

    /* JADX INFO: compiled from: ProjectDataStore.kt */
    @Metadata(m88d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0005"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$Method;", "", "()V", "MIGRATION", "", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Method {
        public static final Method INSTANCE = new Method();
        public static final String MIGRATION = "migration";

        private Method() {
        }
    }
}
