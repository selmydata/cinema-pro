.class public Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;
.super Ljava/lang/Object;
.source "IddLaunchEventTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mContext:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 29
    iput-object p3, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 35
    iget-object v0, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 39
    :cond_0
    invoke-static {}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->create()Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mLaunchedFrom:Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->from(Lcom/sonymobile/cinemapro/common/util/idd/value/IddScreenName;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;

    move-result-object v0

    .line 41
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v3, 0x1

    new-array v4, v3, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const/4 v2, 0x0

    .line 42
    invoke-static {v1, v4, v2}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->query(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object v1

    .line 43
    :try_start_0
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->numberOfFinalFilms(Ljava/lang/Integer;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_1

    .line 44
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    .line 46
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEventTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, p0, v3, v2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->query(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object p0

    .line 48
    :try_start_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->numberOfProjects(Ljava/lang/Integer;)Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_2

    .line 49
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    .line 51
    :cond_2
    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/idd/event/IddLaunchEvent;->send()V

    return-void

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_3

    .line 46
    :try_start_2
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw v0

    :catchall_2
    move-exception p0

    if-eqz v1, :cond_4

    .line 41
    :try_start_3
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p0
.end method
