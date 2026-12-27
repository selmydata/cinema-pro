.class Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;
.super Ljava/lang/Object;
.source "CinemaListTopItemTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmTaskListener(Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;)Lcom/sonymobile/album/cinema/ui/TaskListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getTopItem()Lcom/sonymobile/album/cinema/ui/TopItem;
    .locals 7

    .line 48
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 52
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getGrantedStorageTypes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 53
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 57
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    new-array v4, v3, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 58
    invoke-interface {v0, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v2, v4, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->query(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object v2

    .line 59
    :try_start_0
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v5, 0x300

    const-string v6, "_id"

    if-eqz v4, :cond_4

    .line 60
    :try_start_1
    new-instance v0, Lcom/sonymobile/album/cinema/ui/TopItem;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/ui/TopItem;-><init>()V

    .line 61
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/sonymobile/album/cinema/ui/TopItem;->setCount(I)V

    .line 62
    invoke-virtual {v2, v6}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Lcom/sonymobile/album/cinema/ui/TopItem;->setId(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 64
    :try_start_2
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v3

    invoke-static {p0, v3, v4, v5}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getVideoThumbnail(Landroid/content/Context;JI)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/album/cinema/ui/TopItem;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_2

    .line 71
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_2
    return-object v0

    :catch_0
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_3
    return-object v1

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    .line 73
    :cond_5
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    new-array v3, v3, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 74
    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v2, v0, v1}, Lcom/sonymobile/album/cinema/ui/cinemalist/CinemaListDataRepository;->queryScreenGrab(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object v0

    .line 76
    :try_start_3
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 77
    new-instance v1, Lcom/sonymobile/album/cinema/ui/TopItem;

    invoke-direct {v1}, Lcom/sonymobile/album/cinema/ui/TopItem;-><init>()V

    .line 78
    invoke-virtual {v0, v6}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sonymobile/album/cinema/ui/TopItem;->setId(J)V

    .line 79
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mContext:Landroid/content/Context;

    .line 80
    invoke-virtual {v1}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v2

    invoke-static {p0, v2, v3, v5}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getImageThumbnail(Landroid/content/Context;JI)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 79
    invoke-virtual {v1, p0}, Lcom/sonymobile/album/cinema/ui/TopItem;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_6

    .line 83
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_6
    return-object v1

    :cond_7
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    :cond_8
    return-object v1

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_9

    .line 73
    :try_start_4
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9
    :goto_0
    throw p0

    :catchall_2
    move-exception p0

    if-eqz v2, :cond_a

    .line 57
    :try_start_5
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_1
    throw p0
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 34
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->getTopItem()Lcom/sonymobile/album/cinema/ui/TopItem;

    move-result-object v0

    .line 35
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask$1;-><init>(Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;Lcom/sonymobile/album/cinema/ui/TopItem;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method setTaskListener(Lcom/sonymobile/album/cinema/ui/TaskListener;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/CinemaListTopItemTask;->mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;

    return-void
.end method
