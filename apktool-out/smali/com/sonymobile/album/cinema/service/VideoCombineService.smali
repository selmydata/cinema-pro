.class public Lcom/sonymobile/album/cinema/service/VideoCombineService;
.super Landroid/app/Service;
.source "VideoCombineService.java"


# static fields
.field private static final ACTION_COMBINE_FILES:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.COMBINE_FILES"

.field private static final BUFFER_SIZE:I = 0x400000

.field public static final ERROR:I = -0x1

.field public static final ERROR_STORAGE_FULL:I = -0x2

.field private static final EXTRA_CONTENT_INTENT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.CONTENT_INTENT"

.field private static final EXTRA_INPUT_FILES_URI:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.INPUT_FILES"

.field private static final EXTRA_INPUT_FORMAT:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.FORMAT"

.field public static final EXTRA_STORAGE_TYPE:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

.field private static final EXTRA_TASK_TAG:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.extra.TASK_TAG"

.field public static final MAX_PERCENT:I = 0x64

.field private static final MIN_REQUIRED_USABLE_SPACE:I = 0x500000

.field private static final NOTIFICATION_REPOST_SIZE:I = 0x6400000

.field private static final THREAD_GET_STAT_FS:Ljava/lang/String; = "GetStatFs"

.field public static final TIMEOUT_GET_STATFS:I = 0xdac


# instance fields
.field private final mBinder:Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;

.field private final mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mExecutor:Ljava/util/concurrent/ExecutorService;

.field private final mListener:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mProgress:I

.field private mServiceCommandManager:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

.field private mTag:Ljava/lang/String;

.field private final mTaskTags:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mTotal:I

.field private mTotalFileSize:J

.field private mTotalWrittenSize:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmProgress(Lcom/sonymobile/album/cinema/service/VideoCombineService;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mProgress:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTag(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskTags(Lcom/sonymobile/album/cinema/service/VideoCombineService;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTaskTags:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTotal(Lcom/sonymobile/album/cinema/service/VideoCombineService;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotal:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mdoCombineVideos(Lcom/sonymobile/album/cinema/service/VideoCombineService;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->doCombineVideos(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lcom/sonymobile/album/cinema/service/VideoCombineService;Ljava/lang/String;II)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyProgress(Ljava/lang/String;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartForeground(Lcom/sonymobile/album/cinema/service/VideoCombineService;Landroid/app/PendingIntent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->startForeground(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 113
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    .line 115
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 116
    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTaskTags:Ljava/util/Set;

    .line 118
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 130
    new-instance v0, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService$1;-><init>(Lcom/sonymobile/album/cinema/service/VideoCombineService;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mBinder:Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;

    return-void
.end method

.method private combineVideos(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;)Landroid/net/Uri;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/app/PendingIntent;",
            ")",
            "Landroid/net/Uri;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/os/OperationCanceledException;
        }
    .end annotation

    .line 307
    :try_start_0
    invoke-direct/range {p0 .. p5}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->combineVideosImpl(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p3

    :catch_0
    move-exception p1

    .line 311
    invoke-static {p0, p3}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->deleteVideoFile(Landroid/content/Context;Landroid/net/Uri;)V

    .line 312
    throw p1
.end method

.method private combineVideosImpl(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/app/PendingIntent;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/os/OperationCanceledException;
        }
    .end annotation

    move-object/from16 v0, p2

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 323
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "rw"

    move-object/from16 v5, p3

    .line 324
    invoke-virtual {v3, v5, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-eqz v3, :cond_9

    .line 330
    :try_start_1
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    if-eqz v4, :cond_8

    .line 334
    new-instance v15, Landroid/media/MediaMuxer;

    invoke-direct {v15, v4, v1}, Landroid/media/MediaMuxer;-><init>(Ljava/io/FileDescriptor;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 336
    :try_start_2
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 337
    new-instance v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v4}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    const/high16 v5, 0x400000

    .line 338
    invoke-static {v5}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v16
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const-wide/16 v5, 0x0

    move-wide v12, v5

    move v5, v1

    .line 341
    :goto_0
    :try_start_3
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_4

    .line 342
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->throwIfCancelled()V

    move-object/from16 v14, p4

    .line 344
    invoke-virtual {v14, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/Uri;

    .line 345
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "r"

    .line 346
    invoke-virtual {v7, v6, v8}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;

    move-result-object v17

    if-nez v17, :cond_0

    goto :goto_3

    .line 351
    :cond_0
    invoke-virtual/range {v17 .. v17}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v11

    if-eqz v11, :cond_3

    if-eqz v0, :cond_1

    .line 352
    invoke-static {v11, v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->verifyMetadata(Ljava/io/FileDescriptor;Landroid/os/Bundle;)Z

    move-result v6

    if-nez v6, :cond_1

    goto :goto_2

    :cond_1
    if-nez v5, :cond_2

    move-object/from16 v10, p0

    .line 359
    invoke-direct {v10, v15, v11}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->initMuxer(Landroid/media/MediaMuxer;Ljava/io/FileDescriptor;)Ljava/util/Map;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 360
    invoke-virtual {v15}, Landroid/media/MediaMuxer;->start()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 v5, 0x1

    goto :goto_1

    :cond_2
    move-object/from16 v10, p0

    :goto_1
    move/from16 v18, v5

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    move-object v7, v15

    move-object v8, v2

    move-object v9, v4

    move-object/from16 v10, v16

    move-object/from16 v14, p5

    .line 364
    :try_start_4
    invoke-direct/range {v5 .. v14}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->outputVideoFile(Ljava/lang/String;Landroid/media/MediaMuxer;Ljava/util/Map;Landroid/media/MediaCodec$BufferInfo;Ljava/nio/ByteBuffer;Ljava/io/FileDescriptor;JLandroid/app/PendingIntent;)J

    move-result-wide v12

    .line 366
    invoke-virtual/range {v17 .. v17}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move/from16 v5, v18

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v4, v0

    move-object v2, v15

    move/from16 v1, v18

    goto :goto_6

    .line 354
    :cond_3
    :goto_2
    :try_start_5
    invoke-virtual/range {v17 .. v17}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    if-eqz v5, :cond_7

    if-eqz v3, :cond_5

    .line 373
    :try_start_6
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    move v1, v5

    move-object v2, v15

    goto :goto_8

    :cond_5
    :goto_4
    if-eqz v5, :cond_6

    .line 379
    :try_start_7
    invoke-virtual {v15}, Landroid/media/MediaMuxer;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 386
    :catch_0
    :cond_6
    :try_start_8
    invoke-virtual {v15}, Landroid/media/MediaMuxer;->release()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :catch_1
    return-void

    .line 370
    :cond_7
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid input file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception v0

    move-object v4, v0

    move v1, v5

    goto :goto_5

    :catchall_3
    move-exception v0

    move-object v4, v0

    :goto_5
    move-object v2, v15

    goto :goto_6

    .line 332
    :cond_8
    :try_start_a
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Invalid output file."

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_4
    move-exception v0

    move-object v4, v0

    goto :goto_6

    .line 327
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v4, "Failed open output file descriptor."

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :goto_6
    if-eqz v3, :cond_a

    .line 323
    :try_start_b
    invoke-virtual {v3}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object v3, v0

    :try_start_c
    invoke-virtual {v4, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_7
    throw v4
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    :catchall_6
    move-exception v0

    :goto_8
    if-eqz v2, :cond_c

    if-eqz v1, :cond_b

    .line 379
    :try_start_d
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->stop()V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_2

    .line 386
    :catch_2
    :cond_b
    :try_start_e
    invoke-virtual {v2}, Landroid/media/MediaMuxer;->release()V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3

    .line 391
    :catch_3
    :cond_c
    throw v0
.end method

.method private doCombineVideos(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")V"
        }
    .end annotation

    const/4 v0, -0x1

    const/4 v1, 0x0

    if-eqz p4, :cond_5

    .line 255
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-gtz v2, :cond_0

    goto/16 :goto_4

    .line 262
    :cond_0
    new-instance v2, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object v3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->START:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {v2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    const-wide/16 v2, 0x0

    .line 264
    iput-wide v2, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalFileSize:J

    .line 265
    iput-wide v2, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalWrittenSize:J

    const/16 v2, 0x64

    .line 266
    invoke-direct {p0, p1, v1, v2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyProgress(Ljava/lang/String;II)V

    .line 267
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/Uri;

    .line 268
    iget-wide v4, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalFileSize:J

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getApplication()Landroid/app/Application;

    move-result-object v6

    invoke-static {v6, v3}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getSizeMediaItem(Landroid/content/Context;Landroid/net/Uri;)J

    move-result-wide v6

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalFileSize:J

    goto :goto_0

    .line 270
    :cond_1
    iget-wide v3, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalFileSize:J

    const-wide/32 v5, 0x500000

    add-long/2addr v3, v5

    .line 272
    invoke-static {p0, p6}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getPathFromType(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Ljava/lang/String;

    move-result-object p6

    .line 273
    invoke-direct {p0, p6}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getStatFs(Ljava/lang/String;)Landroid/os/StatFs;

    move-result-object p6

    const/4 v1, -0x2

    if-eqz p6, :cond_4

    .line 275
    invoke-virtual {p6}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v5

    cmp-long v5, v5, v3

    if-gez v5, :cond_2

    goto :goto_3

    .line 282
    :cond_2
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    .line 283
    invoke-direct/range {p0 .. p5}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->combineVideos(Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;)Landroid/net/Uri;

    move-result-object p2

    .line 284
    invoke-direct {p0, p1, v2, v2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyProgress(Ljava/lang/String;II)V

    .line 285
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->updateSpecialType(Landroid/net/Uri;)V

    .line 286
    invoke-direct {p0, v5, v6}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->sleepUntilMinTime(J)V

    .line 287
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyCompleted(Ljava/lang/String;Landroid/net/Uri;)V

    .line 288
    new-instance p2, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p3, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->FINISH:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p5

    invoke-direct {p2, p3, p5}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V
    :try_end_0
    .catch Landroid/os/OperationCanceledException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 293
    :catch_0
    invoke-virtual {p6}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide p2

    cmp-long p2, p2, v3

    if-gez p2, :cond_3

    .line 294
    invoke-direct {p0, p1, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyError(Ljava/lang/String;I)V

    goto :goto_1

    .line 296
    :cond_3
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyError(Ljava/lang/String;I)V

    .line 298
    :goto_1
    new-instance p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    goto :goto_2

    :catch_1
    const/4 p2, 0x0

    .line 290
    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyCompleted(Ljava/lang/String;Landroid/net/Uri;)V

    .line 291
    new-instance p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->CANCEL:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    :goto_2
    return-void

    .line 276
    :cond_4
    :goto_3
    invoke-direct {p0, p1, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyError(Ljava/lang/String;I)V

    .line 277
    new-instance p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    return-void

    .line 256
    :cond_5
    :goto_4
    invoke-direct {p0, p1, v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyError(Ljava/lang/String;I)V

    .line 257
    new-instance p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->START:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-direct {p0, p1, v1}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    .line 258
    new-instance p0, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;->ERROR:Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;

    invoke-direct {p0, p1, v1}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;-><init>(Lcom/sonymobile/cinemapro/common/util/idd/value/IddCombineEventType;I)V

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/idd/event/IddCombineActionEvent;->send()V

    return-void
.end method

.method private getStatFs(Ljava/lang/String;)Landroid/os/StatFs;
    .locals 4

    .line 645
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "GetStatFs"

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object p0

    .line 646
    new-instance v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil$GetStatFsTask;

    invoke-direct {v0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil$GetStatFsTask;-><init>(Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    const/4 v0, 0x1

    .line 651
    :try_start_0
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0xdac

    invoke-interface {p1, v2, v3, v1}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/StatFs;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 657
    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 658
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :catch_0
    move-exception v1

    .line 655
    :try_start_1
    const-string v2, "GetStatFsTask failed."

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 653
    const-string v2, "GetStatFsTask has been interrupted."

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 657
    :goto_0
    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 658
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    const/4 v1, 0x0

    :goto_1
    return-object v1

    .line 657
    :goto_2
    invoke-interface {p1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 658
    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 659
    throw v1
.end method

.method private initMuxer(Landroid/media/MediaMuxer;Ljava/io/FileDescriptor;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/media/MediaMuxer;",
            "Ljava/io/FileDescriptor;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 451
    const-string p0, "rotation-degrees"

    const-string v0, "mime"

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 452
    new-instance v2, Landroid/media/MediaExtractor;

    invoke-direct {v2}, Landroid/media/MediaExtractor;-><init>()V

    .line 454
    :try_start_0
    invoke-virtual {v2, p2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 455
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result p2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p2, :cond_1

    .line 456
    invoke-virtual {v2, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v4

    .line 457
    invoke-virtual {p1, v4}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    .line 458
    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    invoke-virtual {v4, v0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "video/*"

    invoke-static {v5, v6}, Landroidx/core/content/MimeTypeFilter;->matches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 460
    invoke-virtual {v4, p0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 461
    invoke-virtual {v4, p0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v4

    .line 462
    invoke-virtual {p1, v4}, Landroid/media/MediaMuxer;->setOrientationHint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 467
    :cond_1
    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    return-object v1

    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Landroid/media/MediaExtractor;->release()V

    .line 468
    throw p0
.end method

.method private notifyCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 1

    .line 581
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    .line 583
    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;->onCompleted(Ljava/lang/String;Landroid/net/Uri;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyError(Ljava/lang/String;I)V
    .locals 1

    .line 591
    invoke-direct {p0, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->postErrorNotification(I)V

    .line 592
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    .line 594
    :try_start_0
    invoke-interface {v0, p1, p2}, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;->onError(Ljava/lang/String;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyProgress(Ljava/lang/String;II)V
    .locals 1

    .line 602
    iput-object p1, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTag:Ljava/lang/String;

    .line 603
    iput p2, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mProgress:I

    .line 604
    iput p3, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotal:I

    .line 605
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catch_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;

    .line 607
    :try_start_0
    invoke-interface {v0, p1, p2, p3}, Lcom/sonymobile/album/cinema/service/VideoCombineChangeListener;->onProgress(Ljava/lang/String;II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method private outputVideoFile(Ljava/lang/String;Landroid/media/MediaMuxer;Ljava/util/Map;Landroid/media/MediaCodec$BufferInfo;Ljava/nio/ByteBuffer;Ljava/io/FileDescriptor;JLandroid/app/PendingIntent;)J
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/media/MediaMuxer;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/media/MediaCodec$BufferInfo;",
            "Ljava/nio/ByteBuffer;",
            "Ljava/io/FileDescriptor;",
            "J",
            "Landroid/app/PendingIntent;",
            ")J"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Landroid/os/OperationCanceledException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    .line 488
    const-string v1, "durationUs"

    new-instance v11, Landroid/media/MediaExtractor;

    invoke-direct {v11}, Landroid/media/MediaExtractor;-><init>()V

    .line 493
    :try_start_0
    new-instance v12, Ljava/util/HashMap;

    invoke-direct {v12}, Ljava/util/HashMap;-><init>()V

    move-object/from16 v2, p6

    .line 494
    invoke-virtual {v11, v2}, Landroid/media/MediaExtractor;->setDataSource(Ljava/io/FileDescriptor;)V

    .line 495
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->getTrackCount()I

    move-result v2

    const-wide v3, 0x7fffffffffffffffL

    move-wide v6, v3

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 496
    invoke-virtual {v11, v3}, Landroid/media/MediaExtractor;->getTrackFormat(I)Landroid/media/MediaFormat;

    move-result-object v14

    .line 497
    const-string v15, "mime"

    invoke-virtual {v14, v15}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 498
    invoke-interface {v8, v15}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_0

    .line 499
    invoke-virtual {v11, v3}, Landroid/media/MediaExtractor;->selectTrack(I)V

    .line 500
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 501
    invoke-virtual {v14, v1}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    .line 503
    invoke-virtual {v14, v1}, Landroid/media/MediaFormat;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    goto :goto_0

    .line 508
    :cond_1
    invoke-interface {v12}, Ljava/util/Map;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    .line 576
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->release()V

    return-wide p7

    :cond_2
    const-wide/16 v1, 0x0

    const/4 v8, 0x0

    .line 519
    :goto_1
    :try_start_1
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->throwIfCancelled()V

    const/4 v9, 0x0

    .line 522
    invoke-virtual {v11, v10, v9}, Landroid/media/MediaExtractor;->readSampleData(Ljava/nio/ByteBuffer;I)I

    move-result v3

    move-object/from16 v13, p4

    iput v3, v13, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 524
    iget v3, v13, Landroid/media/MediaCodec$BufferInfo;->size:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz v3, :cond_3

    add-long v0, p7, v4

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    .line 576
    :goto_2
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->release()V

    return-wide v0

    :cond_3
    const-wide/16 v14, 0x0

    cmp-long v3, v1, v14

    if-eqz v3, :cond_5

    const-wide/32 v16, 0x6400000

    cmp-long v3, v1, v16

    if-lez v3, :cond_4

    goto :goto_3

    :cond_4
    move-wide/from16 v19, v4

    move-wide/from16 v16, v6

    goto :goto_4

    .line 534
    :cond_5
    :goto_3
    :try_start_2
    const-string v2, "0600_cinema_clip_combine"

    sget v16, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_notification_icn:I

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_notification_create_txt:I

    .line 538
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object v17

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_notification_text_creating_in_progress_txt:I

    .line 539
    invoke-virtual {v0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v3, 0xd

    move-object/from16 v1, p0

    move-wide/from16 v19, v4

    move/from16 v4, v16

    move-object/from16 v5, v17

    move-wide/from16 v16, v6

    move-object/from16 v6, v18

    move-object/from16 v7, p9

    .line 534
    invoke-static/range {v1 .. v7}, Lcom/sonymobile/album/cinema/util/NotificationUtils;->notify(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V

    move-wide v1, v14

    .line 543
    :goto_4
    iget v3, v13, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 544
    iget-wide v3, v0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalWrittenSize:J

    iget v5, v13, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    iput-wide v3, v0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalWrittenSize:J

    .line 546
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->getSampleTime()J

    move-result-wide v3

    cmp-long v5, v16, v3

    if-gez v5, :cond_6

    add-long v0, p7, v3

    goto :goto_2

    .line 557
    :cond_6
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->getSampleTrackIndex()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v12, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v6, p3

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_7

    add-long v3, p7, v3

    .line 560
    iput-wide v3, v13, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 561
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->getSampleFlags()I

    move-result v3

    iput v3, v13, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 562
    invoke-virtual/range {p5 .. p5}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 563
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object/from16 v4, p2

    invoke-virtual {v4, v3, v10, v13}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    goto :goto_5

    :cond_7
    move-object/from16 v4, p2

    .line 566
    :goto_5
    iget-wide v9, v0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalWrittenSize:J

    long-to-double v9, v9

    iget-wide v14, v0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTotalFileSize:J

    long-to-double v14, v14

    div-double/2addr v9, v14

    const-wide/high16 v14, 0x4059000000000000L    # 100.0

    mul-double/2addr v9, v14

    .line 567
    invoke-static {v9, v10}, Ljava/lang/Math;->floor(D)D

    move-result-wide v9

    double-to-int v3, v9

    if-eq v8, v3, :cond_8

    const/16 v5, 0x64

    move-object/from16 v7, p1

    .line 569
    invoke-direct {v0, v7, v3, v5}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->notifyProgress(Ljava/lang/String;II)V

    move v8, v3

    goto :goto_6

    :cond_8
    move-object/from16 v7, p1

    .line 573
    :goto_6
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->advance()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v10, p5

    move-wide/from16 v6, v16

    move-wide/from16 v4, v19

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    .line 576
    invoke-virtual {v11}, Landroid/media/MediaExtractor;->release()V

    .line 577
    throw v0
.end method

.method private postErrorNotification(I)V
    .locals 7

    const/4 v0, -0x2

    if-ne p1, v0, :cond_0

    .line 617
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_notification_memory_full_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 619
    :cond_0
    sget p1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_notification_creation_error_txt:I

    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v4, p1

    .line 621
    sget v3, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_notification_icn:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v1, "0600_cinema_clip_combine"

    const/4 v2, 0x1

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcom/sonymobile/album/cinema/util/NotificationUtils;->notify(Landroid/content/Context;Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)V

    return-void
.end method

.method private sleepUntilMinTime(J)V
    .locals 2

    .line 633
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p1

    const-wide/16 p0, 0x3e8

    cmp-long p2, v0, p0

    if-gez p2, :cond_0

    sub-long/2addr p0, v0

    .line 636
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Landroid/app/PendingIntent;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            "Landroid/net/Uri;",
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;",
            "Landroid/app/PendingIntent;",
            "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;",
            ")V"
        }
    .end annotation

    .line 158
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/sonymobile/album/cinema/service/VideoCombineService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 159
    const-string v1, "com.sonymobile.album.cinema.intent.action.COMBINE_FILES"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 160
    invoke-virtual {v0, p3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 161
    const-string p3, "com.sonymobile.album.cinema.intent.extra.TASK_TAG"

    invoke-virtual {v0, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 162
    const-string p1, "com.sonymobile.album.cinema.intent.extra.FORMAT"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    .line 163
    const-string p1, "com.sonymobile.album.cinema.intent.extra.INPUT_FILES"

    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 164
    const-string p1, "com.sonymobile.album.cinema.intent.extra.CONTENT_INTENT"

    invoke-virtual {v0, p1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 165
    const-string p1, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    invoke-virtual {v0, p1, p6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 166
    invoke-virtual {p0, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method private startForeground(Landroid/app/PendingIntent;)V
    .locals 6

    .line 243
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget v2, Lcom/sonymobile/album/cinema/R$drawable;->cine_arch_notification_icn:I

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cine_arch_notification_create_txt:I

    .line 246
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v1, Lcom/sonymobile/album/cinema/R$string;->cinema_arch_rec_notification_text_creating_in_progress_txt:I

    .line 247
    invoke-virtual {p0, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 243
    const-string v1, "0600_cinema_clip_combine"

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/sonymobile/album/cinema/util/NotificationUtils;->create(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;)Landroid/app/Notification;

    move-result-object p1

    const/16 v0, 0xd

    const/4 v1, 0x1

    .line 249
    invoke-virtual {p0, v0, p1, v1}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->startForeground(ILandroid/app/Notification;I)V

    return-void
.end method

.method private throwIfCancelled()V
    .locals 0

    .line 627
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    .line 628
    :cond_0
    new-instance p0, Landroid/os/OperationCanceledException;

    invoke-direct {p0}, Landroid/os/OperationCanceledException;-><init>()V

    throw p0
.end method

.method private updateSpecialType(Landroid/net/Uri;)V
    .locals 3

    .line 400
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 401
    sget-object v1, Lcom/sonymobile/providers/media/SpecialType;->CINEMA_PRO:Lcom/sonymobile/providers/media/SpecialType;

    invoke-virtual {v1}, Lcom/sonymobile/providers/media/SpecialType;->getSpecialTypeId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "special_type"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 402
    new-instance v1, Lcom/sonymobile/providers/media/ExtensionApi;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lcom/sonymobile/providers/media/ExtensionApi;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p0

    .line 404
    sget-object p1, Landroid/provider/MediaStore$Video$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-static {p1, p0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v1, p0, v0, p1, p1}, Lcom/sonymobile/providers/media/ExtensionApi;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    return-void
.end method

.method public static verifyMetadata(Ljava/io/FileDescriptor;Landroid/os/Bundle;)Z
    .locals 4

    .line 410
    new-instance v0, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v0}, Landroid/media/MediaMetadataRetriever;-><init>()V

    const/4 v1, 0x0

    .line 412
    :try_start_0
    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->setDataSource(Ljava/io/FileDescriptor;)V

    const/16 p0, 0xc

    .line 417
    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    .line 418
    const-string v2, "mime"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 419
    invoke-static {p0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p0, :cond_0

    .line 442
    :try_start_1
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return v1

    :cond_0
    const/16 p0, 0x12

    .line 423
    :try_start_2
    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    .line 424
    const-string v2, "width"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2, v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 425
    invoke-static {p0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p0, :cond_1

    .line 442
    :try_start_3
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    return v1

    :cond_1
    const/16 p0, 0x13

    .line 429
    :try_start_4
    invoke-virtual {v0, p0}, Landroid/media/MediaMetadataRetriever;->extractMetadata(I)Ljava/lang/String;

    move-result-object p0

    .line 430
    const-string v2, "height"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v3}, Ljava/util/Objects;->toString(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 431
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p0, :cond_2

    .line 442
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    :catch_2
    return v1

    :cond_2
    :try_start_6
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_3

    :catch_3
    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    :try_start_7
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_4

    .line 446
    :catch_4
    throw p0

    .line 442
    :catch_5
    :try_start_8
    invoke-virtual {v0}, Landroid/media/MediaMetadataRetriever;->release()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_6

    :catch_6
    return v1
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 181
    iget-object p0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mBinder:Lcom/sonymobile/album/cinema/service/IVideoCombineService$Stub;

    return-object p0
.end method

.method public onCreate()V
    .locals 3

    .line 171
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 172
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "AlbumCinema[ IDD]"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sonymobile/album/cinema/common/idd/IddManager;->init(Landroid/content/Context;Ljava/lang/String;Z)V

    .line 174
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

    invoke-direct {v0, p0}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;-><init>(Landroid/app/Service;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mServiceCommandManager:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

    .line 175
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mServiceCommandManager:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->destroy()V

    .line 233
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 234
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mListener:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x1

    .line 237
    invoke-virtual {p0, v0}, Lcom/sonymobile/album/cinema/service/VideoCombineService;->stopForeground(I)V

    .line 239
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 11

    if-eqz p1, :cond_0

    .line 187
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    .line 189
    :cond_1
    const-string v0, ""

    :goto_1
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "com.sonymobile.album.cinema.intent.action.COMBINE_FILES"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 221
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mServiceCommandManager:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->newCommand(Landroid/content/Intent;II)Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;->done()V

    goto :goto_2

    .line 192
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mServiceCommandManager:Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;

    .line 193
    invoke-virtual {v0, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->newCommand(Landroid/content/Intent;II)Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;

    move-result-object v9

    .line 194
    const-string v0, "com.sonymobile.album.cinema.intent.extra.TASK_TAG"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 195
    const-string v0, "com.sonymobile.album.cinema.intent.extra.FORMAT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    .line 196
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v6

    .line 197
    const-string v0, "com.sonymobile.album.cinema.intent.extra.INPUT_FILES"

    const-class v1, Landroid/net/Uri;

    .line 198
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v7

    .line 199
    const-string v0, "com.sonymobile.album.cinema.intent.extra.CONTENT_INTENT"

    const-class v1, Landroid/app/PendingIntent;

    .line 200
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/app/PendingIntent;

    .line 201
    const-string v0, "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE"

    const-class v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 202
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 203
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mTaskTags:Ljava/util/Set;

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 204
    iget-object v0, p0, Lcom/sonymobile/album/cinema/service/VideoCombineService;->mExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v10, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;

    move-object v1, v10

    move-object v2, p0

    invoke-direct/range {v1 .. v9}, Lcom/sonymobile/album/cinema/service/VideoCombineService$2;-><init>(Lcom/sonymobile/album/cinema/service/VideoCombineService;Landroid/app/PendingIntent;Ljava/lang/String;Landroid/os/Bundle;Landroid/net/Uri;Ljava/util/ArrayList;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;)V

    invoke-interface {v0, v10}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 226
    :goto_2
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p0

    return p0
.end method
