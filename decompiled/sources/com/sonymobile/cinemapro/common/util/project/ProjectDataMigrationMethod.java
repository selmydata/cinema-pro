package com.sonymobile.cinemapro.common.util.project;

import android.content.ContentValues;
import android.content.Context;
import android.database.DatabaseUtils;
import android.database.sqlite.SQLiteDatabase;
import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonymobile.cinemapro.common.util.database.ContentValuesOperatorKt;
import com.sonymobile.cinemapro.common.util.database.OptCursor;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.providers.media.ExtensionColumns;
import java.util.Map;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.p007io.CloseableKt;
import kotlin.reflect.KFunction;

/* JADX INFO: compiled from: ProjectDataMigrationMethod.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0005\n\u0002\u0010$\n\u0002\u0010\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0007\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u000fH\u0002J&\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u000fJ\u0018\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0019\u001a\u00020\u000bH\u0002J(\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u000fH\u0002R\u001b\u0010\u0003\u001a\u00020\u00048BX\u0082\u0084\u0002¢\u0006\f\n\u0004\b\u0007\u0010\b\u001a\u0004\b\u0005\u0010\u0006R8\u0010\t\u001a,\u0012\u0004\u0012\u00020\u000b\u0012\"\u0012 \u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\f0\nX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001b"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;", "", "()V", "SELECTION", "", "getSELECTION", "()Ljava/lang/String;", "SELECTION$delegate", "Lkotlin/Lazy;", "upgradeToProjectVersion", "", "", "Lkotlin/reflect/KFunction4;", "Landroid/content/Context;", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "Landroid/database/sqlite/SQLiteDatabase;", "", "getVersion", "db", ProjectDataStore.Method.MIGRATION, "", "context", "storageType", "projectName", "setVersion", MediaExtraStore.SmfmfInfoColumns.VERSION, "upgradeProjectVersionFrom1To2", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectDataMigrationMethod {
    public static final ProjectDataMigrationMethod INSTANCE;

    /* JADX INFO: renamed from: SELECTION$delegate, reason: from kotlin metadata */
    private static final Lazy SELECTION;
    private static final Map<Integer, KFunction<Boolean>> upgradeToProjectVersion;

    private ProjectDataMigrationMethod() {
    }

    static {
        ProjectDataMigrationMethod projectDataMigrationMethod = new ProjectDataMigrationMethod();
        INSTANCE = projectDataMigrationMethod;
        SELECTION = LazyKt.lazy(new Function0<String>() { // from class: com.sonymobile.cinemapro.common.util.project.ProjectDataMigrationMethod$SELECTION$2
            @Override // kotlin.jvm.functions.Function0
            public final String invoke() {
                return "relative_path=?";
            }
        });
        upgradeToProjectVersion = MapsKt.mapOf(TuplesKt.m96to(1, new ProjectDataMigrationMethod$upgradeToProjectVersion$1(projectDataMigrationMethod)));
    }

    private final String getSELECTION() {
        return (String) SELECTION.getValue();
    }

    public final void migration(Context context, StorageType storageType, String projectName, SQLiteDatabase db) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(db, "db");
        try {
            db.beginTransaction();
            int version = getVersion(db);
            while (version < 2) {
                KFunction<Boolean> kFunction = upgradeToProjectVersion.get(Integer.valueOf(version));
                if (kFunction != null && !((Boolean) ((Function4) kFunction).invoke(context, storageType, projectName, db)).booleanValue()) {
                    return;
                }
                version++;
                setVersion(db, version);
            }
            db.setTransactionSuccessful();
        } finally {
            db.endTransaction();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final boolean upgradeProjectVersionFrom1To2(Context context, StorageType storageType, String projectName, SQLiteDatabase db) {
        OptCursor optCursor = new OptCursor(context.getContentResolver().query(MediaUtils.URI_VIDEOS, null, getSELECTION(), new String[]{ProjectPathUtils.getProjectRelativePath(projectName)}, null));
        try {
            OptCursor optCursor2 = optCursor;
            ProjectInfo projectInfoLoadProjectInfo = CinemaProject.loadProjectInfo(context, storageType, projectName);
            if (projectInfoLoadProjectInfo == null) {
                CloseableKt.closeFinally(optCursor, null);
                return false;
            }
            while (optCursor2.moveToNext()) {
                String string = optCursor2.getString(ExtensionColumns.DISPLAY_NAME);
                ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
                ContentValues contentValues = new ContentValues();
                ContentValuesOperatorKt.set(contentValues, "_data", string);
                ContentValuesOperatorKt.set(contentValues, ProjectDataStore.ContentMetadata.LOOK, projectInfoLoadProjectInfo.mLookSetting);
                if (db.update(ProjectDataStore.ContentMetadata.TABLE, contentValues, "_data=" + DatabaseUtils.sqlEscapeString(string), null) == 0) {
                    contentValues.put(ProjectDataStore.ContentMetadata.FLAGGED, (Integer) 0);
                    db.insertWithOnConflict(ProjectDataStore.ContentMetadata.TABLE, null, contentValues, 5);
                }
            }
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(optCursor, null);
            return true;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(optCursor, th);
                throw th2;
            }
        }
    }

    private final int getVersion(SQLiteDatabase db) {
        OptCursor optCursor = new OptCursor(db.query(false, ProjectDataStore.DatabaseMetadata.TABLE, null, "key=" + DatabaseUtils.sqlEscapeString(ProjectDataStore.DatabaseMetadata.KEY_PROJECT_VERSION), null, null, null, null, null));
        try {
            OptCursor optCursor2 = optCursor;
            int i = optCursor2.moveToNext() ? optCursor2.getInt(ProjectDataStore.DatabaseMetadata.INT_VALUE) : 1;
            Unit unit = Unit.INSTANCE;
            CloseableKt.closeFinally(optCursor, null);
            return i;
        } catch (Throwable th) {
            try {
                throw th;
            } catch (Throwable th2) {
                CloseableKt.closeFinally(optCursor, th);
                throw th2;
            }
        }
    }

    private final void setVersion(SQLiteDatabase db, int version) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(ProjectDataStore.DatabaseMetadata.INT_VALUE, Integer.valueOf(version));
        db.update(ProjectDataStore.DatabaseMetadata.TABLE, contentValues, "key=" + DatabaseUtils.sqlEscapeString(ProjectDataStore.DatabaseMetadata.KEY_PROJECT_VERSION), null);
    }
}
