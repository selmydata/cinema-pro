.class public final Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;
.super Ljava/lang/Object;
.source "MediaPlayerMonitor.java"


# instance fields
.field private mIsAvailable:Z

.field private mLockId:J

.field private mTimeout:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 20
    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z

    const-wide/16 v0, 0x7530

    .line 24
    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mTimeout:J

    return-void
.end method


# virtual methods
.method public final declared-synchronized acquireLock(J)Z
    .locals 4

    monitor-enter p0

    .line 34
    :try_start_0
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    cmp-long v0, v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 35
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 37
    :try_start_1
    iget-wide v2, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mTimeout:J

    invoke-virtual {p0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 39
    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 45
    :cond_0
    :goto_0
    iget-wide v2, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    cmp-long p1, v2, p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z

    if-eqz p1, :cond_1

    .line 46
    iput-boolean v1, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 47
    monitor-exit p0

    const/4 p0, 0x1

    return p0

    .line 50
    :cond_1
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized getLockId()J
    .locals 2

    monitor-enter p0

    .line 76
    :try_start_0
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized invalidateAndAcquireLock()J
    .locals 4

    monitor-enter p0

    .line 92
    :try_start_0
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    const/4 v2, 0x0

    .line 93
    iput-boolean v2, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized invalidateLock()V
    .locals 4

    monitor-enter p0

    .line 83
    :try_start_0
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized releaseLock(J)Z
    .locals 2

    monitor-enter p0

    .line 61
    :try_start_0
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mLockId:J

    cmp-long p1, v0, p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    .line 62
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mIsAvailable:Z

    .line 63
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 64
    monitor-exit p0

    return p1

    .line 66
    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized setTimeout(J)V
    .locals 0

    monitor-enter p0

    .line 98
    :try_start_0
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerMonitor;->mTimeout:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
