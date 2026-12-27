package com.sonymobile.cinemapro.common.util.project;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.os.Bundle;
import android.os.CancellationSignal;
import androidx.core.app.NotificationCompat;
import com.sonymobile.cinemapro.common.util.database.CursorUtils;
import com.sonymobile.cinemapro.common.util.database.DatabaseOpenHelper;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.io.File;
import java.util.ArrayList;
import java.util.Objects;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.InlineMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.p007io.CloseableKt;

/* JADX INFO: compiled from: ProjectDatabaseManager.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 22\u00020\u0001:\u00012B\u0005¢\u0006\u0002\u0010\u0002J1\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\f\u0010\f\u001a\b\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0002\u0010\u0011J*\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\u00052\b\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u0010J=\u0010\u0016\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\b\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0002\u0010\u0019J\u001a\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u001c\u001a\u00020\u0005H\u0007J(\u0010\u001d\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\b\u0010\f\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0010Jc\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u000e\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\b\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\b\u0010!\u001a\u0004\u0018\u00010\u00052\b\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0002\u0010$JY\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u000e\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\b\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\b\u0010!\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0002\u0010%JG\u0010&\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\b\u0010\f\u001a\u0004\u0018\u00010\u000e2\b\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010¢\u0006\u0002\u0010'JY\u0010(\u001a\u0004\u0018\u0001H)\"\u0004\b\u0000\u0010)2\u0006\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020+2\u0017\u0010-\u001a\u0013\u0012\u0004\u0012\u00020/\u0012\u0004\u0012\u0002H)0.¢\u0006\u0002\b0H\u0082\b¢\u0006\u0002\u00101R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u00063"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;", "", "()V", "databases", "Ljava/util/concurrent/ConcurrentMap;", "", "Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;", "bulkInsert", "", "context", "Landroid/content/Context;", "projectName", "values", "", "Landroid/content/ContentValues;", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "(Landroid/content/Context;Ljava/lang/String;[Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I", NotificationCompat.CATEGORY_CALL, "Landroid/os/Bundle;", "method", "arg", "delete", "selection", "selectionArgs", "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I", "deletePrivateDatabase", "", "deletePath", "insert", "query", "Landroid/database/Cursor;", "projection", "sortOrder", "cancellationSignal", "Landroid/os/CancellationSignal;", "(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;", "(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;", "update", "(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I", "withDatabase", "R", "needCreate", "", "needCopy", "block", "Lkotlin/Function1;", "Landroid/database/sqlite/SQLiteDatabase;", "Lkotlin/ExtensionFunctionType;", "(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZZLkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "Companion", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ProjectDatabaseManager {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static ProjectDatabaseManager instance;
    private final ConcurrentMap<String, DatabaseOpenHelper> databases = new ConcurrentHashMap();

    @JvmStatic
    public static final ProjectDatabaseManager getInstance() {
        return INSTANCE.getInstance();
    }

    public final void deletePrivateDatabase(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        deletePrivateDatabase$default(this, context, null, 2, null);
    }

    /* JADX INFO: compiled from: ProjectDatabaseManager.kt */
    @Metadata(m88d1 = {"\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\b\u0010\u0005\u001a\u00020\u0004H\u0007R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0006"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;", "", "()V", "instance", "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;", "getInstance", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final ProjectDatabaseManager getInstance() {
            ProjectDatabaseManager projectDatabaseManager = ProjectDatabaseManager.instance;
            if (projectDatabaseManager == null) {
                synchronized (this) {
                    projectDatabaseManager = ProjectDatabaseManager.instance;
                    if (projectDatabaseManager == null) {
                        projectDatabaseManager = new ProjectDatabaseManager();
                        Companion companion = ProjectDatabaseManager.INSTANCE;
                        ProjectDatabaseManager.instance = projectDatabaseManager;
                    }
                }
            }
            return projectDatabaseManager;
        }
    }

    public final Cursor query(Context context, String projectName, String[] projection, String selection, String[] selectionArgs, String sortOrder, StorageType storageType) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        return query(context, projectName, projection, selection, selectionArgs, sortOrder, null, storageType);
    }

    public final Bundle call(Context context, String method, String arg, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(method, "method");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        if (Intrinsics.areEqual(method, ProjectDataStore.Method.MIGRATION) && arg != null) {
            try {
                String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, arg);
                ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
                ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
                if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, arg)))) != null) {
                    projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
                }
                DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
                try {
                    DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                    databaseOpenHelper2.getOpenParams().addOpenFlags(268435456);
                    Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                    ProjectDataMigrationMethod.INSTANCE.migration(context, storageType, arg, ((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(true));
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(databaseOpenHelper, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(databaseOpenHelper, th);
                        throw th2;
                    }
                }
            } catch (SQLiteException unused) {
            }
        }
        return null;
    }

    public static /* synthetic */ void deletePrivateDatabase$default(ProjectDatabaseManager projectDatabaseManager, Context context, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            str = context.getFilesDir().getAbsolutePath();
            Intrinsics.checkNotNullExpressionValue(str, "getAbsolutePath(...)");
        }
        projectDatabaseManager.deletePrivateDatabase(context, str);
    }

    public final void deletePrivateDatabase(Context context, String deletePath) {
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(deletePath, "deletePath");
        File file = new File(deletePath);
        if (file.exists()) {
            if (file.isDirectory()) {
                Object objRequireNonNull = Objects.requireNonNull(file.listFiles());
                Intrinsics.checkNotNullExpressionValue(objRequireNonNull, "requireNonNull(...)");
                for (File file2 : (File[]) objRequireNonNull) {
                    String absolutePath = file2.getAbsolutePath();
                    Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
                    deletePrivateDatabase(context, absolutePath);
                }
            } else {
                File parentFile = file.getParentFile();
                String absolutePath2 = parentFile != null ? parentFile.getAbsolutePath() : null;
                if (absolutePath2 == null) {
                    return;
                }
                DatabaseOpenHelper databaseOpenHelper = this.databases.get(absolutePath2);
                if (databaseOpenHelper != null) {
                    ((ProjectDatabaseOpenHelper) databaseOpenHelper).delete();
                    return;
                }
            }
            file.delete();
        }
    }

    private final <R> R withDatabase(Context context, String projectName, StorageType storageType, boolean needCreate, boolean needCopy, Function1<? super SQLiteDatabase, ? extends R> block) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        if (projectName == null) {
            return null;
        }
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                if (needCreate) {
                    databaseOpenHelper2.getOpenParams().addOpenFlags(268435456);
                } else {
                    databaseOpenHelper2.getOpenParams().removeOpenFlags(268435456);
                }
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                R rInvoke = block.invoke(((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(needCopy));
                InlineMarker.finallyStart(1);
                CloseableKt.closeFinally(databaseOpenHelper, null);
                InlineMarker.finallyEnd(1);
                return rInvoke;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    InlineMarker.finallyStart(1);
                    CloseableKt.closeFinally(databaseOpenHelper, th);
                    InlineMarker.finallyEnd(1);
                    throw th2;
                }
            }
        } catch (SQLiteException unused) {
            return null;
        }
    }

    public final Cursor query(Context context, String projectName, String[] projection, String selection, String[] selectionArgs, String sortOrder, CancellationSignal cancellationSignal, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                databaseOpenHelper2.getOpenParams().removeOpenFlags(268435456);
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                Cursor cursorExtract = CursorUtils.extract(((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(false).query(false, ProjectDataStore.ContentMetadata.TABLE, projection, selection, selectionArgs, null, null, sortOrder, null, cancellationSignal));
                CloseableKt.closeFinally(databaseOpenHelper, null);
                return cursorExtract;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(databaseOpenHelper, th);
                    throw th2;
                }
            }
        } catch (SQLiteException unused) {
            return null;
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x009e  */
    public final int insert(Context context, String projectName, ContentValues values, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Integer num = null;
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                databaseOpenHelper2.getOpenParams().addOpenFlags(268435456);
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                SQLiteDatabase sQLiteDatabaseOpen = ((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(true);
                ProjectDataStore.ContentMetadata contentMetadata = ProjectDataStore.ContentMetadata.INSTANCE;
                Long lValueOf = Long.valueOf(sQLiteDatabaseOpen.insert(ProjectDataStore.ContentMetadata.TABLE, null, values));
                if (lValueOf.longValue() < 0) {
                    lValueOf = null;
                }
                Integer numValueOf = lValueOf != null ? Integer.valueOf((int) lValueOf.longValue()) : null;
                if (numValueOf == null) {
                    if (values == null || values.get("_data") == null) {
                        numValueOf = null;
                    } else {
                        Integer numValueOf2 = Integer.valueOf(sQLiteDatabaseOpen.update(ProjectDataStore.ContentMetadata.TABLE, values, "_data=?", new String[]{values.get("_data").toString()}));
                        if (numValueOf2.intValue() >= 1) {
                            numValueOf = numValueOf2;
                        } else {
                            numValueOf = null;
                        }
                    }
                }
                CloseableKt.closeFinally(databaseOpenHelper, null);
                num = numValueOf;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(databaseOpenHelper, th);
                    throw th2;
                }
            }
        } catch (SQLiteException unused) {
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public final int update(Context context, String projectName, ContentValues values, String selection, String[] selectionArgs, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Integer num = null;
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                databaseOpenHelper2.getOpenParams().removeOpenFlags(268435456);
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                Integer numValueOf = Integer.valueOf(((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(true).update(ProjectDataStore.ContentMetadata.TABLE, values, selection, selectionArgs));
                CloseableKt.closeFinally(databaseOpenHelper, null);
                num = numValueOf;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(databaseOpenHelper, th);
                    throw th2;
                }
            }
        } catch (SQLiteException unused) {
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public final int delete(Context context, String projectName, String selection, String[] selectionArgs, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Integer num = null;
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                databaseOpenHelper2.getOpenParams().removeOpenFlags(268435456);
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                Integer numValueOf = Integer.valueOf(((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(true).delete(ProjectDataStore.ContentMetadata.TABLE, selection, selectionArgs));
                CloseableKt.closeFinally(databaseOpenHelper, null);
                num = numValueOf;
            } catch (Throwable th) {
                try {
                    throw th;
                } catch (Throwable th2) {
                    CloseableKt.closeFinally(databaseOpenHelper, th);
                    throw th2;
                }
            }
        } catch (SQLiteException unused) {
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    public final int bulkInsert(Context context, String projectName, ContentValues[] values, StorageType storageType) {
        DatabaseOpenHelper databaseOpenHelperPutIfAbsent;
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(projectName, "projectName");
        Intrinsics.checkNotNullParameter(values, "values");
        Intrinsics.checkNotNullParameter(storageType, "storageType");
        Integer num = null;
        try {
            String privateDatabaseDirectoryPath = ProjectPathUtils.getPrivateDatabaseDirectoryPath(context, storageType, projectName);
            ConcurrentMap<String, DatabaseOpenHelper> concurrentMap = this.databases;
            ProjectDatabaseOpenHelper projectDatabaseOpenHelper = concurrentMap.get(privateDatabaseDirectoryPath);
            if (projectDatabaseOpenHelper == null && (databaseOpenHelperPutIfAbsent = concurrentMap.putIfAbsent(privateDatabaseDirectoryPath, (projectDatabaseOpenHelper = new ProjectDatabaseOpenHelper(context, storageType, projectName)))) != null) {
                projectDatabaseOpenHelper = databaseOpenHelperPutIfAbsent;
            }
            DatabaseOpenHelper databaseOpenHelper = projectDatabaseOpenHelper;
            try {
                DatabaseOpenHelper databaseOpenHelper2 = databaseOpenHelper;
                databaseOpenHelper2.getOpenParams().addOpenFlags(268435456);
                Intrinsics.checkNotNull(databaseOpenHelper2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper");
                SQLiteDatabase sQLiteDatabaseOpen = ((ProjectDatabaseOpenHelper) databaseOpenHelper2).open(true);
                sQLiteDatabaseOpen.beginTransaction();
                try {
                    ArrayList arrayList = new ArrayList();
                    for (ContentValues contentValues : values) {
                        if (insert(context, projectName, contentValues, storageType) >= 0) {
                            arrayList.add(contentValues);
                        }
                    }
                    sQLiteDatabaseOpen.setTransactionSuccessful();
                    int size = arrayList.size();
                    sQLiteDatabaseOpen.endTransaction();
                    Integer numValueOf = Integer.valueOf(size);
                    CloseableKt.closeFinally(databaseOpenHelper, null);
                    num = numValueOf;
                    if (num != null) {
                        return num.intValue();
                    }
                    return 0;
                } catch (Throwable th) {
                    sQLiteDatabaseOpen.endTransaction();
                    throw th;
                }
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    CloseableKt.closeFinally(databaseOpenHelper, th2);
                    throw th3;
                }
            }
        } catch (SQLiteException unused) {
        }
    }
}
