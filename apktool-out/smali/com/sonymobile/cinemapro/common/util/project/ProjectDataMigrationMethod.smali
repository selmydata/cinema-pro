.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;
.super Ljava/lang/Object;
.source "ProjectDataMigrationMethod.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0007\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0011\u001a\u00020\u000b2\u0006\u0010\u0012\u001a\u00020\u000fH\u0002J&\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u000fJ\u0018\u0010\u0018\u001a\u00020\u00142\u0006\u0010\u0012\u001a\u00020\u000f2\u0006\u0010\u0019\u001a\u00020\u000bH\u0002J(\u0010\u001a\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\r2\u0006\u0010\u0016\u001a\u00020\u000e2\u0006\u0010\u0017\u001a\u00020\u00042\u0006\u0010\u0012\u001a\u00020\u000fH\u0002R\u001b\u0010\u0003\u001a\u00020\u00048BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0007\u0010\u0008\u001a\u0004\u0008\u0005\u0010\u0006R8\u0010\t\u001a,\u0012\u0004\u0012\u00020\u000b\u0012\"\u0012 \u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u00100\u000c0\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;",
        "",
        "()V",
        "SELECTION",
        "",
        "getSELECTION",
        "()Ljava/lang/String;",
        "SELECTION$delegate",
        "Lkotlin/Lazy;",
        "upgradeToProjectVersion",
        "",
        "",
        "Lkotlin/reflect/KFunction4;",
        "Landroid/content/Context;",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
        "Landroid/database/sqlite/SQLiteDatabase;",
        "",
        "getVersion",
        "db",
        "migration",
        "",
        "context",
        "storageType",
        "projectName",
        "setVersion",
        "version",
        "upgradeProjectVersionFrom1To2",
        "common_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

.field private static final SELECTION$delegate:Lkotlin/Lazy;

.field private static final upgradeToProjectVersion:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lkotlin/reflect/KFunction<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

    .line 23
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$SELECTION$2;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$SELECTION$2;

    check-cast v1, Lkotlin/jvm/functions/Function0;

    invoke-static {v1}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->SELECTION$delegate:Lkotlin/Lazy;

    const/4 v1, 0x1

    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$upgradeToProjectVersion$1;

    invoke-direct {v2, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod$upgradeToProjectVersion$1;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    .line 27
    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->upgradeToProjectVersion:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$upgradeProjectVersionFrom1To2(Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z
    .locals 0

    .line 22
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->upgradeProjectVersionFrom1To2(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result p0

    return p0
.end method

.method private final getSELECTION()Ljava/lang/String;
    .locals 0

    .line 23
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->SELECTION$delegate:Lkotlin/Lazy;

    invoke-interface {p0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private final getVersion(Landroid/database/sqlite/SQLiteDatabase;)I
    .locals 10

    .line 93
    const-string p0, "project_version"

    invoke-static {p0}, Landroid/database/DatabaseUtils;->sqlEscapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 94
    new-instance p0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v1, 0x0

    const-string v2, "matadata"

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    check-cast p0, Ljava/io/Closeable;

    .line 95
    :try_start_0
    move-object p1, p0

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 96
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 97
    const-string v0, "int_value"

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 100
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 95
    invoke-static {p0, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return p1

    :catchall_0
    move-exception p1

    :try_start_1
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception v0

    invoke-static {p0, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private final setVersion(Landroid/database/sqlite/SQLiteDatabase;I)V
    .locals 2

    .line 105
    new-instance p0, Landroid/content/ContentValues;

    invoke-direct {p0}, Landroid/content/ContentValues;-><init>()V

    .line 106
    const-string v0, "int_value"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p0, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 108
    const-string p2, "project_version"

    invoke-static {p2}, Landroid/database/DatabaseUtils;->sqlEscapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "key="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 109
    const-string v0, "matadata"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p0, p2, v1}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method private final upgradeProjectVersionFrom1To2(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)Z
    .locals 8

    .line 61
    const-string v0, "files"

    invoke-static {p3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 62
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v6

    .line 64
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_VIDEOS:Landroid/net/Uri;

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->getSELECTION()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;-><init>(Landroid/database/Cursor;)V

    check-cast v1, Ljava/io/Closeable;

    .line 65
    :try_start_0
    move-object p0, v1

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    .line 66
    invoke-static {p1, p2, p3}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->loadProjectInfo(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p2, 0x0

    const/4 p3, 0x0

    if-nez p1, :cond_0

    .line 67
    invoke-static {v1, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return p2

    .line 68
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 69
    const-string v2, "_display_name"

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 71
    sget-object v3, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;

    .line 72
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 73
    const-string v4, "_data"

    invoke-static {v3, v4, v2}, Lcom/sonymobile/cinemapro/common/util/database/ContentValuesOperatorKt;->set(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string v4, "look"

    iget-object v5, p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->mLookSetting:Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lcom/sonymobile/cinemapro/common/util/database/ContentValuesOperatorKt;->set(Landroid/content/ContentValues;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-static {v2}, Landroid/database/DatabaseUtils;->sqlEscapeString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "_data="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 77
    invoke-virtual {p4, v0, v3, v2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    .line 79
    const-string v2, "flagged"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const/4 v2, 0x5

    .line 80
    invoke-virtual {p4, v0, p3, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    goto :goto_0

    .line 85
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    invoke-static {v1, p3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {v1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
.end method


# virtual methods
.method public final migration(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectName"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "db"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    :try_start_0
    invoke-virtual {p4}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 43
    invoke-direct {p0, p4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->getVersion(Landroid/database/sqlite/SQLiteDatabase;)I

    move-result v0

    :goto_0
    const/4 v1, 0x2

    if-ge v0, v1, :cond_1

    .line 45
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->upgradeToProjectVersion:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/reflect/KFunction;

    if-eqz v1, :cond_0

    .line 46
    check-cast v1, Lkotlin/jvm/functions/Function4;

    invoke-interface {v1, p1, p2, p3, p4}, Lkotlin/jvm/functions/Function4;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 54
    invoke-virtual {p4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 50
    :try_start_1
    invoke-direct {p0, p4, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->setVersion(Landroid/database/sqlite/SQLiteDatabase;I)V

    goto :goto_0

    .line 52
    :cond_1
    invoke-virtual {p4}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    invoke-virtual {p4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {p4}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p0
.end method
