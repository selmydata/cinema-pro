.class Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;
.super Ljava/lang/Object;
.source "ClipBillboardView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LatestClipLoadTask"
.end annotation


# instance fields
.field private final mClipBillboardViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;",
            ">;"
        }
    .end annotation
.end field

.field private final mContextRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private final mProjectName:Ljava/lang/String;

.field private final mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClipBillboardViewRef(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Ljava/lang/ref/WeakReference;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProjectName(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mProjectName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageType(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    .locals 1

    .line 384
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 385
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mContextRef:Ljava/lang/ref/WeakReference;

    .line 386
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    .line 387
    iput-object p3, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 388
    iput-object p4, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mProjectName:Ljava/lang/String;

    return-void
.end method

.method private getUriDataList()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;",
            ">;"
        }
    .end annotation

    .line 407
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mContextRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    .line 408
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mClipBillboardViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;

    if-eqz v0, :cond_8

    if-nez v1, :cond_0

    goto/16 :goto_3

    .line 413
    :cond_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    .line 414
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 415
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mProjectName:Ljava/lang/String;

    .line 417
    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getProjectRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->VIDEO_FILE_NAME_PATTERN:Ljava/lang/String;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->mProjectName:Ljava/lang/String;

    .line 420
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/project/ProjectPathUtils;->getScreenGrabsRelativePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->IMAGE_FILE_NAME_PATTERN:Ljava/lang/String;

    move-object v2, v5

    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v12

    .line 423
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-static {}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$sfgetURI()Landroid/net/Uri;

    move-result-object v9

    invoke-static {}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView;->-$$Nest$sfgetPROJECTION()[Ljava/lang/String;

    move-result-object v10

    const-string v11, "(mime_type=\'video/mp4\' AND media_type=3 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? ) OR (mime_type=\'image/jpeg\' AND media_type=1 AND volume_name=? AND relative_path=? AND _display_name REGEXP ? )"

    const-string v13, "IFNULL(datetaken,date_modified*1000) DESC "

    .line 424
    invoke-virtual/range {v8 .. v13}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 425
    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_2

    .line 428
    :cond_1
    const-string v0, "_id"

    invoke-interface {p0, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    .line 429
    const-string v2, "_display_name"

    invoke-interface {p0, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    .line 430
    const-string v3, "media_type"

    invoke-interface {p0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 431
    const-string v4, "mime_type"

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v4

    .line 432
    const-string v5, "orientation"

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 433
    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 434
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 435
    invoke-interface {p0, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 436
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v9

    .line 437
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    if-ne v11, v7, :cond_2

    .line 439
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "SCREEN_GRABS/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_2
    move-object v13, v6

    .line 441
    invoke-interface {p0, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    .line 442
    new-instance v6, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;

    .line 443
    invoke-static {v11}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getMediaUri(I)Landroid/net/Uri;

    move-result-object v7

    invoke-static {v7, v9, v10}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v8

    move-object v7, v6

    invoke-direct/range {v7 .. v14}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$UriData;-><init>(Landroid/net/Uri;JILjava/lang/String;Ljava/lang/String;I)V

    .line 442
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    if-eqz p0, :cond_4

    .line 446
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    .line 447
    :cond_4
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object v1

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_5

    .line 423
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v0

    :cond_6
    :goto_2
    if-eqz p0, :cond_7

    .line 446
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    :cond_7
    return-object v1

    :cond_8
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 393
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;->getUriDataList()Ljava/util/List;

    move-result-object v0

    .line 394
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;

    invoke-direct {v2, p0, v0}, Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask$1;-><init>(Lcom/sonymobile/cinemapro/view/widget/ClipBillboardView$LatestClipLoadTask;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
