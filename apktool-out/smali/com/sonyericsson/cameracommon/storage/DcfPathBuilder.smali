.class public Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;
.super Ljava/lang/Object;
.source "DcfPathBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$ScanTask;,
        Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$ScanResult;,
        Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$ScanResultState;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "DcfPathBuilder"


# instance fields
.field private mScanExecutor:Ljava/util/concurrent/ExecutorService;

.field private mScanFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 66
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "DCF Path Builder"

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/ThreadUtil;->buildExecutor(Landroid/content/Context;Ljava/lang/String;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanExecutor:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method public static checkWritable(Landroid/content/Context;Landroid/net/Uri;)Z
    .locals 3

    .line 143
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->isDirectory(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 147
    :cond_0
    sget-object v0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$1;->$SwitchMap$com$sonymobile$cinemapro$common$util$storage$GrantCheckResult:[I

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->checkStorageWritable(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/storage/GrantCheckResult;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/common/util/storage/GrantCheckResult;->ordinal()I

    move-result v2

    aget v0, v0, v2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    return v1

    .line 149
    :cond_1
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->canWrite(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public startScan(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 6

    const-string v0, "Scan has submitted: "

    const-string v1, "Discard previous unread scan result. "

    const-string v2, "Now scanning. Ignore: "

    .line 76
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v3, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startScan is called: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 78
    :cond_0
    monitor-enter p0

    .line 80
    :try_start_0
    iget-object v3, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanFuture:Ljava/util/concurrent/Future;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    .line 81
    invoke-interface {v3}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 82
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_1

    .line 83
    new-array v2, v5, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v4

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    const/4 v1, 0x0

    .line 84
    iput-object v1, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanFuture:Ljava/util/concurrent/Future;

    goto :goto_0

    .line 86
    :cond_2
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_3

    new-array p1, v5, [Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v4

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 87
    :cond_3
    monitor-exit p0

    return-void

    .line 91
    :cond_4
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanFuture:Ljava/util/concurrent/Future;

    if-nez v1, :cond_5

    .line 92
    new-instance v1, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$ScanTask;

    invoke-direct {v1, p0, p1, p2}, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder$ScanTask;-><init>(Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 93
    iget-object p1, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanExecutor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/cameracommon/storage/DcfPathBuilder;->mScanFuture:Ljava/util/concurrent/Future;

    .line 94
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_5

    new-array p1, v5, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v4

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 96
    :cond_5
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
