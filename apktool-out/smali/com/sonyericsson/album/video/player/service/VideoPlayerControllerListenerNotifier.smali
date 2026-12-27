.class public Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;
.super Ljava/lang/Object;
.source "VideoPlayerControllerListenerNotifier.java"


# instance fields
.field private mIsEnable:Z

.field private final mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    .line 28
    new-instance v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerListBuilder;

    invoke-direct {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerListBuilder;-><init>()V

    .line 29
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerListBuilder;->build()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    return-void
.end method

.method private getAllListeners()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;",
            ">;"
        }
    .end annotation

    .line 399
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 400
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    monitor-enter v1

    .line 401
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 402
    monitor-exit v1

    return-object v0

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method addListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 40
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    monitor-enter v0

    .line 41
    :try_start_0
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 42
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method forceNotifiyOnRelease()V
    .locals 2

    .line 354
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 356
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 357
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onRelease()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method isListenerEmpty()Z
    .locals 1

    .line 393
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    monitor-enter v0

    .line 394
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 395
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method notifyOnBuffering()V
    .locals 2

    .line 101
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 104
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 106
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 107
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onBuffering()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 110
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnDurationChanged(I)V
    .locals 1

    .line 171
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 176
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 177
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onDurationChange(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 180
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnFlashCompleted(IZ)V
    .locals 1

    .line 365
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 368
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 370
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 371
    invoke-interface {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onFlashCompleted(IZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 374
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnInfo(II)V
    .locals 1

    .line 311
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 314
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 316
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 317
    invoke-interface {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onInfo(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 320
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnLoadingVideo()V
    .locals 2

    .line 143
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 148
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 149
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onLoadingVideo()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnMediaPlaybackControlAction(I)V
    .locals 1

    .line 379
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 382
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 384
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 385
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onMediaPlaybackControlAction(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 388
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnMetadataUpdated(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 1

    .line 297
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 302
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 303
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onMetadataUpdated(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 306
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlayableRangeUpdated(I)V
    .locals 1

    .line 199
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 204
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 205
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlayableRangeUpdated(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 208
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlaybackError(Landroid/os/Bundle;)V
    .locals 1

    .line 115
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 120
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 121
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlaybackError(Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 124
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlaybackFinished()V
    .locals 2

    .line 185
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 190
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 191
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlaybackFinished()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlaybackPaused()V
    .locals 2

    .line 87
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 91
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 92
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 93
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlaybackPaused()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 96
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlaybackReady(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;ZZII)V
    .locals 7

    .line 58
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 61
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 63
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 64
    invoke-interface/range {v1 .. v6}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlaybackReady(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;ZZII)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 68
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnPlaybackStarted()V
    .locals 2

    .line 73
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 78
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 79
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onPlaybackStarted()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnProgressUpdated(I)V
    .locals 1

    .line 129
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 132
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 134
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 135
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onProgressUpdated(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 138
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnRequestStreamMetadataCompleted(Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V
    .locals 1

    .line 213
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 216
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 218
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 219
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onRequestStreamMetadataCompleted(Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 222
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnRequestVideoSize(II)V
    .locals 1

    .line 325
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 328
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 330
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 331
    invoke-interface {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onRequestVideoSize(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 334
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnStartWinding(FZ)V
    .locals 1

    .line 255
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 258
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 260
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 261
    invoke-interface {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onStartWinding(FZ)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 264
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnStopSeek(I)V
    .locals 1

    .line 339
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 342
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 344
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 345
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onStopSeek(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 348
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnStopWinding()V
    .locals 2

    .line 269
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 272
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 274
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 275
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onStopWinding()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnTrackChangeStarted()V
    .locals 2

    .line 227
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 230
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 232
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 233
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onTrackChangeStarted()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnTrackChanged(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 1

    .line 241
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 244
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 246
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 247
    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onTrackChanged(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 250
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Notification is failed. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnVideoSizeChanged(II)V
    .locals 1

    .line 157
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 160
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 162
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 163
    invoke-interface {v0, p1, p2}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onVideoSizeChanged(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 166
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Notification is failed. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method notifyOnWinding()V
    .locals 2

    .line 283
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    if-nez v0, :cond_0

    return-void

    .line 286
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->getAllListeners()Ljava/util/List;

    move-result-object p0

    .line 288
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;

    .line 289
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;->onWinding()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 292
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Notification is failed. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method removeListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    monitor-enter v0

    .line 52
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mListeners:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 53
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method setEnable(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerNotifier;->mIsEnable:Z

    return-void
.end method
