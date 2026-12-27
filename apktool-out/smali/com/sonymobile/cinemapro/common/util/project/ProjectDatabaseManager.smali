.class public final Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;
.super Ljava/lang/Object;
.source "ProjectDatabaseManager.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nProjectDatabaseManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProjectDatabaseManager.kt\ncom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager\n+ 2 MapsJVM.kt\nkotlin/collections/MapsKt__MapsJVMKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,183:1\n165#1,5:184\n170#1:191\n171#1,10:193\n165#1,5:203\n170#1:210\n171#1,7:212\n179#1,2:220\n165#1,5:222\n170#1:229\n171#1,10:231\n165#1,5:241\n170#1:248\n171#1,10:250\n165#1,5:260\n170#1:267\n171#1,7:269\n179#1,2:279\n165#1,5:281\n170#1:288\n171#1,10:290\n72#2,2:189\n72#2,2:208\n72#2,2:227\n72#2,2:246\n72#2,2:265\n72#2,2:286\n72#2,2:300\n1#3:192\n1#3:211\n1#3:219\n1#3:230\n1#3:249\n1#3:268\n1#3:289\n1#3:302\n3792#4:276\n4307#4,2:277\n*S KotlinDebug\n*F\n+ 1 ProjectDatabaseManager.kt\ncom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager\n*L\n59#1:184,5\n59#1:191\n59#1:193,10\n81#1:203,5\n81#1:210\n81#1:212,7\n81#1:220,2\n95#1:222,5\n95#1:229\n95#1:231,10\n104#1:241,5\n104#1:248\n104#1:250,10\n113#1:260,5\n113#1:267\n113#1:269,7\n113#1:279,2\n131#1:281,5\n131#1:288\n131#1:290,10\n59#1:189,2\n81#1:208,2\n95#1:227,2\n104#1:246,2\n113#1:265,2\n131#1:286,2\n169#1:300,2\n59#1:192\n81#1:211\n95#1:230\n104#1:249\n113#1:268\n131#1:289\n169#1:302\n116#1:276\n116#1:277,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000r\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 22\u00020\u0001:\u00012B\u0005\u00a2\u0006\u0002\u0010\u0002J1\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r2\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0002\u0010\u0011J*\u0010\u0012\u001a\u0004\u0018\u00010\u00132\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\u00052\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u0010J=\u0010\u0016\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0002\u0010\u0019J\u001a\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u001c\u001a\u00020\u0005H\u0007J(\u0010\u001d\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u000e2\u0006\u0010\u000f\u001a\u00020\u0010Jc\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u000e\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0008\u0010!\u001a\u0004\u0018\u00010\u00052\u0008\u0010\"\u001a\u0004\u0018\u00010#2\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0002\u0010$JY\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u000e\u0010 \u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0008\u0010!\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0002\u0010%JG\u0010&\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u000e2\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u00052\u000e\u0010\u0018\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\r2\u0006\u0010\u000f\u001a\u00020\u0010\u00a2\u0006\u0002\u0010\'JY\u0010(\u001a\u0004\u0018\u0001H)\"\u0004\u0008\u0000\u0010)2\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010*\u001a\u00020+2\u0006\u0010,\u001a\u00020+2\u0017\u0010-\u001a\u0013\u0012\u0004\u0012\u00020/\u0012\u0004\u0012\u0002H)0.\u00a2\u0006\u0002\u00080H\u0082\u0008\u00a2\u0006\u0002\u00101R\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u00063"
    }
    d2 = {
        "Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;",
        "",
        "()V",
        "databases",
        "Ljava/util/concurrent/ConcurrentMap;",
        "",
        "Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;",
        "bulkInsert",
        "",
        "context",
        "Landroid/content/Context;",
        "projectName",
        "values",
        "",
        "Landroid/content/ContentValues;",
        "storageType",
        "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
        "(Landroid/content/Context;Ljava/lang/String;[Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I",
        "call",
        "Landroid/os/Bundle;",
        "method",
        "arg",
        "delete",
        "selection",
        "selectionArgs",
        "(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I",
        "deletePrivateDatabase",
        "",
        "deletePath",
        "insert",
        "query",
        "Landroid/database/Cursor;",
        "projection",
        "sortOrder",
        "cancellationSignal",
        "Landroid/os/CancellationSignal;",
        "(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;",
        "(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;",
        "update",
        "(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I",
        "withDatabase",
        "R",
        "needCreate",
        "",
        "needCopy",
        "block",
        "Lkotlin/Function1;",
        "Landroid/database/sqlite/SQLiteDatabase;",
        "Lkotlin/ExtensionFunctionType;",
        "(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZZLkotlin/jvm/functions/Function1;)Ljava/lang/Object;",
        "Companion",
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
.field public static final Companion:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;

.field private static instance:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;


# instance fields
.field private final databases:Ljava/util/concurrent/ConcurrentMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentMap<",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->Companion:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    check-cast v0, Ljava/util/concurrent/ConcurrentMap;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;
    .locals 1

    .line 23
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->instance:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;)V
    .locals 0

    .line 23
    sput-object p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->instance:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    return-void
.end method

.method public static synthetic deletePrivateDatabase$default(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;Landroid/content/Context;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 143
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const-string p3, "getAbsolutePath(...)"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 142
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public static final getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->Companion:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v0

    return-object v0
.end method

.method private final withDatabase(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZZLkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            "ZZ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Landroid/database/sqlite/SQLiteDatabase;",
            "+TR;>;)TR;"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return-object v0

    .line 167
    :cond_0
    :try_start_0
    invoke-static {p1, p3, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 169
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 300
    invoke-interface {p0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    .line 170
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v2, p1, p3, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 301
    invoke-interface {p0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, p0

    .line 300
    :cond_2
    :goto_0
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    .line 170
    :try_start_1
    move-object p1, v2

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    const/high16 p2, 0x10000000

    if-eqz p4, :cond_3

    .line 172
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    goto :goto_1

    .line 174
    :cond_3
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->removeOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 176
    :goto_1
    const-string p2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p2, p1

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 177
    check-cast p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-virtual {p1, p5}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p1

    invoke-interface {p6, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 170
    :try_start_2
    invoke-static {p0}, Lkotlin/jvm/internal/InlineMarker;->finallyStart(I)V

    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lkotlin/jvm/internal/InlineMarker;->finallyEnd(I)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, p1

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p2

    :try_start_4
    invoke-static {p0}, Lkotlin/jvm/internal/InlineMarker;->finallyStart(I)V

    invoke-static {v2, p1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {p0}, Lkotlin/jvm/internal/InlineMarker;->finallyEnd(I)V

    throw p2
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_2
    return-object v0
.end method


# virtual methods
.method public final bulkInsert(Landroid/content/Context;Ljava/lang/String;[Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "values"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 262
    :try_start_0
    invoke-static {p1, p4, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 264
    iget-object v3, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 265
    invoke-interface {v3, v2}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    .line 267
    new-instance v4, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v4, p1, p4, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v4, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 266
    invoke-interface {v3, v2, v4}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    move-object v4, v2

    .line 265
    :cond_1
    :goto_0
    check-cast v4, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    :try_start_1
    move-object v2, v4

    check-cast v2, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 270
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object v3

    const/high16 v5, 0x10000000

    invoke-virtual {v3, v5}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 274
    const-string v3, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 275
    check-cast v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 114
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 276
    :try_start_2
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .line 277
    array-length v5, p3

    move v6, v0

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, p3, v6

    .line 117
    invoke-virtual {p0, p1, p2, v7, p4}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->insert(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I

    move-result v8

    if-ltz v8, :cond_2

    .line 277
    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 278
    :cond_3
    check-cast v3, Ljava/util/List;

    .line 119
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    .line 120
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 122
    :try_start_3
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 115
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 267
    :try_start_4
    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    move-object v1, p0

    goto :goto_2

    :catchall_0
    move-exception p0

    .line 122
    :try_start_5
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception p0

    .line 267
    :try_start_6
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_7
    invoke-static {v4, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_7
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_7 .. :try_end_7} :catch_0

    :catch_0
    :goto_2
    if-eqz v1, :cond_4

    .line 113
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :cond_4
    return v0
.end method

.method public final call(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/os/Bundle;
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "method"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 129
    const-string v0, "migration"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    if-eqz p3, :cond_2

    .line 283
    :try_start_0
    invoke-static {p1, p4, p3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 285
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 286
    invoke-interface {p0, p2}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1

    .line 288
    new-instance v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v1, p1, p4, p3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 287
    invoke-interface {p0, p2, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, p0

    .line 286
    :cond_1
    :goto_0
    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 288
    :try_start_1
    move-object p0, v1

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 291
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p2

    const/high16 v2, 0x10000000

    invoke-virtual {p2, v2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 295
    const-string p2, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p2, p0

    check-cast p2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 296
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 132
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;

    invoke-virtual {p2, p1, p4, p3, p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataMigrationMethod;->migration(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase;)V

    .line 133
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 288
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {v1, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :cond_2
    :goto_1
    return-object v0
.end method

.method public final delete(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 243
    :try_start_0
    invoke-static {p1, p5, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 245
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 246
    invoke-interface {p0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 248
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v2, p1, p5, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 247
    invoke-interface {p0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p0

    .line 246
    :cond_1
    :goto_0
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 248
    :try_start_1
    move-object p0, v2

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 253
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p1

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->removeOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 255
    const-string p1, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p0

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 256
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 107
    const-string p1, "files"

    invoke-virtual {p0, p1, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 248
    :try_start_2
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, p0

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    if-eqz v0, :cond_2

    .line 104
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return p0
.end method

.method public final deletePrivateDatabase(Landroid/content/Context;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase$default(Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;Landroid/content/Context;Ljava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public final deletePrivateDatabase(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deletePath"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 144
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    .line 147
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 148
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-string v1, "requireNonNull(...)"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, [Ljava/io/File;

    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p2, v2

    .line 149
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "getAbsolutePath(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, v3}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->deletePrivateDatabase(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 152
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-nez p1, :cond_3

    return-void

    .line 153
    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {p0, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    if-eqz p0, :cond_4

    .line 154
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 155
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->delete()V

    return-void

    .line 159
    :cond_4
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public final insert(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I
    .locals 10

    const-string v0, "_data"

    const-string v1, "files"

    const-string v2, "context"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "projectName"

    invoke-static {p2, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "storageType"

    invoke-static {p4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 205
    :try_start_0
    invoke-static {p1, p4, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 207
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 208
    invoke-interface {p0, v4}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_1

    .line 210
    new-instance v5, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v5, p1, p4, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v5, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 209
    invoke-interface {p0, v4, v5}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v5, p0

    .line 208
    :cond_1
    :goto_0
    check-cast v5, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 210
    :try_start_1
    move-object p0, v5

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 213
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p1

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->addOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 217
    const-string p1, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p0

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 218
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 82
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/project/ProjectDataStore$ContentMetadata;

    .line 84
    invoke-virtual {p0, v1, v3, p3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    move-object p4, p2

    check-cast p4, Ljava/lang/Number;

    invoke-virtual {p4}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long p4, v6, v8

    if-ltz p4, :cond_2

    goto :goto_1

    :cond_2
    move-object p2, v3

    :goto_1
    if-eqz p2, :cond_3

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    long-to-int p2, v6

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_2

    :cond_3
    move-object p2, v3

    :goto_2
    if-nez p2, :cond_5

    if-eqz p3, :cond_4

    .line 85
    invoke-virtual {p3, v0}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 86
    const-string p2, "_data=?"

    new-array p4, p1, [Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p4, v2

    invoke-virtual {p0, v1, p3, p2, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    .line 87
    move-object p2, p0

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lt p2, p1, :cond_4

    move-object p2, p0

    goto :goto_3

    :cond_4
    move-object p2, v3

    .line 210
    :cond_5
    :goto_3
    :try_start_2
    invoke-static {v5, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v3, p2

    goto :goto_4

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {v5, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_4
    if-eqz v3, :cond_6

    .line 81
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_6
    return v2
.end method

.method public final query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;
    .locals 18

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p8

    const-string v3, "context"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "projectName"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "storageType"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 186
    :try_start_0
    invoke-static {v0, v2, v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v5, p0

    .line 188
    iget-object v5, v5, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 189
    invoke-interface {v5, v4}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-nez v6, :cond_1

    .line 191
    new-instance v6, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v6, v0, v2, v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v6, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 190
    invoke-interface {v5, v4, v6}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object v6, v0

    .line 189
    :cond_1
    :goto_0
    check-cast v6, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    :try_start_1
    move-object v0, v6

    check-cast v0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 196
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object v1

    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->removeOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 198
    const-string v1, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 199
    check-cast v0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    .line 65
    const-string v9, "files"

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v15, p6

    move-object/from16 v17, p7

    .line 63
    invoke-virtual/range {v7 .. v17}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/database/Cursor;

    move-result-object v0

    .line 62
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/database/CursorUtils;->extract(Landroid/database/Cursor;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 191
    :try_start_2
    invoke-static {v6, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v3, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_4
    invoke-static {v6, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    return-object v3
.end method

.method public final query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;
    .locals 10

    const-string v0, "context"

    move-object v2, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectName"

    move-object v3, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    move-object/from16 v9, p7

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x0

    move-object v1, p0

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    .line 46
    invoke-virtual/range {v1 .. v9}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->query(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Landroid/os/CancellationSignal;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/database/Cursor;

    move-result-object v0

    return-object v0
.end method

.method public final update(Landroid/content/Context;Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)I
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "projectName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "storageType"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 224
    :try_start_0
    invoke-static {p1, p6, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getPrivateDatabaseDirectoryPath(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 226
    iget-object p0, p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->databases:Ljava/util/concurrent/ConcurrentMap;

    .line 227
    invoke-interface {p0, v1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1

    .line 229
    new-instance v2, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    invoke-direct {v2, p1, p6, p2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    check-cast v2, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 228
    invoke-interface {p0, v1, v2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p0

    .line 227
    :cond_1
    :goto_0
    check-cast v2, Ljava/io/Closeable;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 229
    :try_start_1
    move-object p0, v2

    check-cast p0, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;

    .line 234
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/DatabaseOpenHelper;->getOpenParams()Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    move-result-object p1

    const/high16 p2, 0x10000000

    invoke-virtual {p1, p2}, Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;->removeOpenFlags(I)Landroid/database/sqlite/SQLiteDatabase$OpenParams$Builder;

    .line 236
    const-string p1, "null cannot be cast to non-null type com.sonymobile.cinemapro.common.util.project.ProjectDatabaseOpenHelper"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object p1, p0

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    .line 237
    check-cast p0, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseOpenHelper;->open(Z)Landroid/database/sqlite/SQLiteDatabase;

    move-result-object p0

    .line 98
    const-string p1, "files"

    invoke-virtual {p0, p1, p3, p4, p5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 229
    :try_start_2
    invoke-static {v2, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, p0

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-static {v2, p0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1
    :try_end_4
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_1
    if-eqz v0, :cond_2

    .line 95
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return p0
.end method
