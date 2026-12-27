.class public final Lcom/sonymobile/album/cinema/service/ProjectMigrationService;
.super Landroidx/core/app/JobIntentService;
.source "ProjectMigrationService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u0000 \u00072\u00020\u0001:\u0001\u0007B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0014\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/sonymobile/album/cinema/service/ProjectMigrationService;",
        "Landroidx/core/app/JobIntentService;",
        "()V",
        "onHandleWork",
        "",
        "intent",
        "Landroid/content/Intent;",
        "Companion",
        "archive_release"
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
.field public static final Companion:Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;

.field public static final JOB_ID:I = 0x3e8


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->Companion:Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/core/app/JobIntentService;-><init>()V

    return-void
.end method

.method public static final migrateProject(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->Companion:Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService$Companion;->migrateProject(Landroid/content/Context;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method


# virtual methods
.method protected onHandleWork(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    const-string v0, "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 48
    const-string v1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 47
    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-nez p1, :cond_1

    return-void

    :cond_1
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 49
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, p1, v1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 52
    sget-object v1, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->Companion:Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager$Companion;->getInstance()Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;

    move-result-object v1

    .line 53
    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    const-string v3, "migration"

    .line 52
    invoke-virtual {v1, v2, v3, v0, p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectDatabaseManager;->call(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/os/Bundle;

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/ProjectMigrationService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->URI_FILES:Landroid/net/Uri;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    :cond_2
    return-void
.end method
