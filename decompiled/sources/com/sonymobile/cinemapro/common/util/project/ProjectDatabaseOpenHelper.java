package com.sonymobile.cinemapro.common.util.project;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.net.Uri;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.FileUtils;
import com.sonymobile.cinemapro.common.util.database.ContentValuesOperatorKt;
import com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.util.capability.SharedPrefsTranslator;
import java.io.File;
import java.util.concurrent.locks.ReentrantLock;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.reflect.KFunction;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: ProjectDatabaseOpenHelper.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\f\n\u0002\u0010\b\n\u0002\b\u000b\b\u0000\u0018\u0000 '2\u00020\u0001:\u0001'B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\b\u0010\u0013\u001a\u00020\u0010H\u0016J\u0006\u0010\u0014\u001a\u00020\u0010J\u0010\u0010\t\u001a\u00020\n2\u0006\u0010\u0015\u001a\u00020\u0007H\u0002J\u0018\u0010\u0016\u001a\u00020\n2\u0006\u0010\u0015\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u0007H\u0002J\u0010\u0010\u0018\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0014J\u0010\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0014J \u0010\u001b\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001dH\u0014J \u0010\u001f\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001dH\u0014J\u000e\u0010 \u001a\u00020\u000f2\u0006\u0010\t\u001a\u00020\nJ\u0018\u0010!\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000f2\u0006\u0010\"\u001a\u00020\u0007H\u0002J\u0010\u0010#\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0002J\u0010\u0010$\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0002J\u0010\u0010%\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0002J\u0010\u0010&\u001a\u00020\u00102\u0006\u0010\u0019\u001a\u00020\u000fH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\"\u0010\f\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\u000e0\rX\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0011R\u000e\u0010\u0012\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006("}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;", "Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;", "context", "Landroid/content/Context;", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "projectName", "", "(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V", "needCopyToExternal", "", "relativePath", "upgradeToVersion", "", "Lkotlin/reflect/KFunction1;", "Landroid/database/sqlite/SQLiteDatabase;", "", "[Lkotlin/reflect/KFunction;", "workDirPath", "close", "delete", "srcPath", "needCopyToPrivate", "dstPath", "onConfigure", "db", "onCreate", "onDowngrade", "oldVersion", "", "newVersion", "onUpgrade", "open", "recreateContentMetadataTable", "tableName", "recreateVersionTable", "upgradeToVersion2", "upgradeToVersion3", "upgradeToVersion4", "Companion", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectDatabaseOpenHelper extends DatabaseOpenHelper {
    private static final int DATABASE_SCHEME_VERSION = 4;
    private final Context context;
    private boolean needCopyToExternal;
    private final String projectName;
    private String relativePath;
    private final StorageType storageType;
    private final KFunction<Unit>[] upgradeToVersion;
    private String workDirPath;
    private static final ReentrantLock lock = new ReentrantLock();

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ProjectDatabaseOpenHelper(Context context, StorageType storageType, String projectName) {
        super(FileUtils.concat(ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName), Constants.FILE_PROJECT_DB), 4);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        this.context = context;
        this.storageType = storageType;
        this.projectName = projectName;
        this.upgradeToVersion = new KFunction[]{new ProjectDatabaseOpenHelper$upgradeToVersion$1(this), new ProjectDatabaseOpenHelper$upgradeToVersion$2(this), new ProjectDatabaseOpenHelper$upgradeToVersion$3(this)};
        getOpenParams().setIdleConnectionTimeout(0L);
        this.workDirPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
        this.relativePath = ProjectPathUtils.getProjectRelativePath(projectName);
    }

    @Override // com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper
    protected void onConfigure(SQLiteDatabase db) {
        Intrinsics.checkNotNullParameter(db, "db");
        super.onConfigure(db);
        Cursor cursorRawQuery = db.rawQuery("PRAGMA journal_mode=delete;", null);
        if (cursorRawQuery != null) {
            cursorRawQuery.close();
        }
    }

    @Override // com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper
    protected void onCreate(SQLiteDatabase db) {
        Intrinsics.checkNotNullParameter(db, "db");
        super.onCreate(db);
        recreateContentMetadataTable(db, ProjectDataStore.ContentMetadata.TABLE);
        recreateVersionTable(db);
    }

    @Override // com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper
    protected void onUpgrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        Intrinsics.checkNotNullParameter(db, "db");
        super.onUpgrade(db, oldVersion, newVersion);
        while (oldVersion < newVersion) {
            ((Function1) this.upgradeToVersion[oldVersion - 1]).invoke(db);
            oldVersion++;
        }
    }

    @Override // com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper
    protected void onDowngrade(SQLiteDatabase db, int oldVersion, int newVersion) {
        Intrinsics.checkNotNullParameter(db, "db");
        super.onDowngrade(db, oldVersion, newVersion);
        onCreate(db);
    }

    public final SQLiteDatabase open(boolean needCopyToExternal) {
        lock.lock();
        this.needCopyToExternal = needCopyToExternal;
        String strConcat = FileUtils.concat(this.relativePath, Constants.FILE_PROJECT_DB);
        String strConcat2 = FileUtils.concat(this.workDirPath, Constants.FILE_PROJECT_DB);
        File file = new File(this.workDirPath);
        if (!file.exists()) {
            file.mkdirs();
        }
        Intrinsics.checkNotNull(strConcat);
        Intrinsics.checkNotNull(strConcat2);
        if (needCopyToPrivate(strConcat, strConcat2)) {
            Uri documentUri = FileUtils.getDocumentUri(this.context, this.storageType, strConcat);
            Intrinsics.checkNotNullExpressionValue(documentUri, "getDocumentUri(...)");
            if (!FileUtils.exists(this.context, this.storageType, strConcat) || !FileUtils.copyFileToPrivate(this.context, documentUri, strConcat2)) {
                ProjectDatabaseCopyResultNotifier.notifyError();
            }
        }
        SQLiteDatabase sQLiteDatabaseOpen = super.open();
        Intrinsics.checkNotNullExpressionValue(sQLiteDatabaseOpen, "open(...)");
        return sQLiteDatabaseOpen;
    }

    public final void delete() {
        ReentrantLock reentrantLock = lock;
        reentrantLock.lock();
        File file = new File(getDatabasePath());
        if (file.exists()) {
            SQLiteDatabase.deleteDatabase(file);
        }
        reentrantLock.unlock();
    }

    @Override // com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper, java.lang.AutoCloseable, java.io.Closeable
    public void close() {
        super.close();
        String strConcat = FileUtils.concat(this.workDirPath, Constants.FILE_PROJECT_DB);
        String strConcat2 = FileUtils.concat(this.relativePath, Constants.FILE_PROJECT_DB);
        Intrinsics.checkNotNull(strConcat);
        if (needCopyToExternal(strConcat)) {
            if (!FileUtils.exists(this.context, this.storageType, this.relativePath)) {
                FileUtils.mkdirs(this.context, this.storageType, this.relativePath);
            }
            Uri uriCreateNewFile = FileUtils.createNewFile(this.context, this.storageType, strConcat2);
            if (uriCreateNewFile == null || !FileUtils.copyFileToExternal(this.context, strConcat, uriCreateNewFile)) {
                ProjectDatabaseCopyResultNotifier.notifyError();
            }
        }
        lock.unlock();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void upgradeToVersion2(SQLiteDatabase db) {
        ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
        db.execSQL("DROP TABLE IF EXISTS files_tmp;");
        recreateContentMetadataTable(db, "files_tmp");
        db.execSQL(StringsKt.trimMargin$default("\n                |INSERT INTO files_tmp (_data, flagged)\n                |SELECT _data, flagged FROM files;\n                 ", null, 1, null));
        db.execSQL("DROP TABLE files;");
        db.execSQL("ALTER TABLE files_tmp RENAME TO files;");
        recreateVersionTable(db);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void upgradeToVersion3(SQLiteDatabase db) {
        ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
        recreateContentMetadataTable(db, "files_tmp");
        db.execSQL(StringsKt.trimMargin$default("\n                |INSERT INTO files_tmp (_data, flagged, look)\n                |SELECT _data, flagged, look FROM files;\n                 ", null, 1, null));
        db.execSQL("DROP TABLE files;");
        db.execSQL("ALTER TABLE files_tmp RENAME TO files;");
        recreateVersionTable(db);
        this.needCopyToExternal = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void upgradeToVersion4(SQLiteDatabase db) {
        ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
        recreateContentMetadataTable(db, "files_tmp");
        db.execSQL(StringsKt.trimMargin$default("\n                |INSERT INTO files_tmp\n                |(_data, look, flagged, resolution, project_fps, fps, lens,\n                |stabilizer, white_balance, temperature, ab, gm, iso, shutter_angle, focus,\n                |audio_level)\n                |SELECT _data, look, flagged, resolution, project_fps, fps, lens,\n                |stabilizer, white_balance, temperature, ab, gm, iso, shutter_angle, focus,\n                |audio_level FROM files;\n                 ", null, 1, null));
        db.execSQL("DROP TABLE files;");
        db.execSQL("ALTER TABLE files_tmp RENAME TO files;");
        recreateVersionTable(db);
        this.needCopyToExternal = true;
    }

    private final void recreateContentMetadataTable(SQLiteDatabase db, String tableName) {
        ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
        db.execSQL("DROP TABLE IF EXISTS " + tableName + SharedPrefsTranslator.DELIMITER);
        db.execSQL(StringsKt.trimMargin$default("\n                |CREATE TABLE " + tableName + " (\n                |_data    TEXT      PRIMARY KEY       NOT NULL,\n                |look    TEXT,\n                |flagged INTEGER,\n                |resolution TEXT,\n                |project_fps TEXT,\n                |fps TEXT,\n                |lens TEXT,\n                |stabilizer TEXT,\n                |white_balance TEXT,\n                |temperature TEXT,\n                |ab FLOAT    DEFAULT 0,\n                |gm FLOAT    DEFAULT 0,\n                |iso INTEGER   DEFAULT 0,\n                |shutter_angle REAL    DEFAULT 0,\n                |focus TEXT,\n                |audio_level TEXT\n                |);\n                ", null, 1, null));
    }

    private final void recreateVersionTable(SQLiteDatabase db) {
        ProjectDataStore.DatabaseMetadata databaseMetadata = ProjectDataStore.DatabaseMetadata.INSTANCE;
        db.execSQL("DROP TABLE IF EXISTS matadata;");
        db.execSQL(StringsKt.trimMargin$default("\n                |CREATE TABLE matadata (\n                |key           TEXT    PRIMARY KEY NOT NULL,\n                |int_value     INTEGER,\n                |text_value    TEXT,\n                |real_value    REAL\n                |);\n                ", null, 1, null));
        ProjectInfo projectInfoLoadProjectInfo = CinemaProject.loadProjectInfo(this.context, this.storageType, this.projectName);
        if (projectInfoLoadProjectInfo != null) {
            Intrinsics.checkNotNull(projectInfoLoadProjectInfo);
            ContentValues contentValues = new ContentValues();
            ContentValuesOperatorKt.set(contentValues, ProjectDataStore.DatabaseMetadata.KEY, ProjectDataStore.DatabaseMetadata.KEY_PROJECT_VERSION);
            ContentValuesOperatorKt.set(contentValues, ProjectDataStore.DatabaseMetadata.INT_VALUE, Integer.valueOf(projectInfoLoadProjectInfo.mVersion));
            Unit unit = Unit.INSTANCE;
            db.insert(ProjectDataStore.DatabaseMetadata.TABLE, null, contentValues);
        }
    }

    private final boolean needCopyToPrivate(String srcPath, String dstPath) {
        return !new File(dstPath).exists() && FileUtils.exists(this.context, this.storageType, srcPath);
    }

    private final boolean needCopyToExternal(String srcPath) {
        return new File(srcPath).exists() && this.needCopyToExternal && this.mDatabase == null;
    }
}
