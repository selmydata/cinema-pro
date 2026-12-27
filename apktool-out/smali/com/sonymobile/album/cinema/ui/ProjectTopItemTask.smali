.class Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;
.super Ljava/lang/Object;
.source "ProjectTopItemTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmTaskListener(Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;)Lcom/sonymobile/album/cinema/ui/TaskListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    return-void
.end method

.method private getTopItem()Lcom/sonymobile/album/cinema/ui/TopItem;
    .locals 8

    .line 49
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/PermissionUtils;->hasStoragePermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 55
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getGrantedStorageTypes(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 56
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 57
    iget-object v6, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    const/4 v7, 0x1

    .line 58
    invoke-static {v6, v5, v7, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->query(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;ZLandroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object v5

    .line 59
    :try_start_0
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 60
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getCount()I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/2addr v4, v6

    :cond_2
    if-eqz v5, :cond_1

    .line 62
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception p0

    if-eqz v5, :cond_3

    .line 57
    :try_start_1
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw p0

    .line 66
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 67
    new-instance v2, Lcom/sonymobile/album/cinema/ui/TopItem;

    invoke-direct {v2}, Lcom/sonymobile/album/cinema/ui/TopItem;-><init>()V

    .line 68
    invoke-virtual {v2, v4}, Lcom/sonymobile/album/cinema/ui/TopItem;->setCount(I)V

    .line 70
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    new-array v3, v3, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 72
    invoke-interface {v0, v3}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 71
    invoke-static {v4, v0, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectListDataRepository;->queryLatestProjectContents(Landroid/content/Context;[Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroidx/core/os/CancellationSignal;)Lcom/sonymobile/cinemapro/common/util/database/OptCursor;

    move-result-object v0

    .line 73
    :try_start_2
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 74
    const-string v3, "latest_data_id"

    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/sonymobile/album/cinema/ui/TopItem;->setId(J)V

    .line 75
    const-string v3, "latest_data_mime_type"

    invoke-virtual {v0, v3}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/sonymobile/album/cinema/ui/TopItem;->setMimeType(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_5
    if-eqz v0, :cond_8

    .line 78
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V

    goto :goto_3

    :catchall_2
    move-exception p0

    if-eqz v0, :cond_6

    .line 70
    :try_start_3
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/database/OptCursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_2
    throw p0

    :cond_7
    move-object v2, v1

    :cond_8
    :goto_3
    if-nez v2, :cond_9

    return-object v1

    .line 86
    :cond_9
    :try_start_4
    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/TopItem;->getMimeType()Ljava/lang/String;

    move-result-object v0

    const-string v3, "video/*"

    invoke-static {v0, v3}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    const/16 v3, 0x300

    if-eqz v0, :cond_a

    .line 87
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v4

    invoke-static {p0, v4, v5, v3}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getVideoThumbnail(Landroid/content/Context;JI)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/sonymobile/album/cinema/ui/TopItem;->setBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_4

    .line 90
    :cond_a
    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/TopItem;->getMimeType()Ljava/lang/String;

    move-result-object v0

    const-string v4, "image/*"

    invoke-static {v0, v4}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 91
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/ui/TopItem;->getId()J

    move-result-wide v4

    invoke-static {p0, v4, v5, v3}, Lcom/sonymobile/album/cinema/util/ThumbnailUtils;->getImageThumbnail(Landroid/content/Context;JI)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v2, p0}, Lcom/sonymobile/album/cinema/ui/TopItem;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    :cond_b
    :goto_4
    return-object v2

    :catch_0
    return-object v1
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 37
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->getTopItem()Lcom/sonymobile/album/cinema/ui/TopItem;

    move-result-object v0

    .line 38
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask$1;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask$1;-><init>(Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;Lcom/sonymobile/album/cinema/ui/TopItem;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method setTaskListener(Lcom/sonymobile/album/cinema/ui/TaskListener;)V
    .locals 0

    .line 103
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/ProjectTopItemTask;->mTaskListener:Lcom/sonymobile/album/cinema/ui/TaskListener;

    return-void
.end method
