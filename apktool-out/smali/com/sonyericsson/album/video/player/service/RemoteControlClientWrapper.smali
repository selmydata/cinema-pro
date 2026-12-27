.class public Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;
.super Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;
.source "RemoteControlClientWrapper.java"


# instance fields
.field private final mClient:Landroid/media/RemoteControlClient;

.field private final mControlHolder:Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;

.field private mCurrentPosition:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCurrentPosition(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;)I
    .locals 0

    iget p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mCurrentPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyAction(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->notifyAction(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mseekTo(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->seekTo(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePlayState(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;IIF)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->updatePlayState(IIF)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/service/MediaPlaybackController;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 34
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mControlHolder:Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;

    .line 35
    new-instance p2, Landroid/media/RemoteControlClient;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->getMediaButtonReceiverIntent(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/media/RemoteControlClient;-><init>(Landroid/app/PendingIntent;)V

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    .line 36
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->setPlaybackPositionUpdateListener()V

    const/16 p0, 0x1ff

    .line 47
    invoke-virtual {p2, p0}, Landroid/media/RemoteControlClient;->setTransportControlFlags(I)V

    return-void

    .line 32
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Null parameter is not allowed"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private notifyAction(I)V
    .locals 1

    .line 151
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mControlHolder:Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;->getPlayerController()Lcom/sonyericsson/album/video/player/service/VideoPlayerController;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 154
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerController;->mediaPlaybackControlAction(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 157
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "failed to onAction. "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private seekTo(J)V
    .locals 0

    .line 141
    :try_start_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mControlHolder:Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerHolder;->getPlayerController()Lcom/sonyericsson/album/video/player/service/VideoPlayerController;

    move-result-object p0

    if-eqz p0, :cond_0

    long-to-int p1, p1

    .line 143
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerController;->seekTo(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 146
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "failed to execute seekTo. "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private setPlaybackPositionUpdateListener()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    new-instance v1, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;

    invoke-direct {v1, p0}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper$1;-><init>(Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;)V

    invoke-virtual {v0, v1}, Landroid/media/RemoteControlClient;->setPlaybackPositionUpdateListener(Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;)V

    return-void
.end method

.method private updatePlayState(IIF)V
    .locals 2

    .line 120
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    int-to-long v0, p2

    invoke-virtual {p0, p1, v0, v1, p3}, Landroid/media/RemoteControlClient;->setPlaybackState(IJF)V

    return-void
.end method


# virtual methods
.method public register(Landroid/media/AudioManager;)V
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mReceiverComponentName:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->registerMediaButtonEventReceiver(Landroid/content/ComponentName;)V

    .line 53
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    invoke-virtual {p1, p0}, Landroid/media/AudioManager;->registerRemoteControlClient(Landroid/media/RemoteControlClient;)V

    return-void
.end method

.method public release()V
    .locals 1

    .line 64
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/media/RemoteControlClient;->setPlaybackPositionUpdateListener(Landroid/media/RemoteControlClient$OnPlaybackPositionUpdateListener;)V

    return-void
.end method

.method public setCurrentPosition(I)V
    .locals 0

    .line 112
    iput p1, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mCurrentPosition:I

    return-void
.end method

.method public setPlaybackState(IIF)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/4 v0, 0x0

    goto :goto_0

    :pswitch_0
    const/16 v0, 0x9

    goto :goto_0

    :pswitch_1
    const/16 v0, 0x8

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x5

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x3

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_6
    const/4 v0, 0x1

    .line 106
    :goto_0
    invoke-direct {p0, v0, p2, p3}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->updatePlayState(IIF)V

    .line 107
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->notifyAction(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public unregister(Landroid/media/AudioManager;)V
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mClient:Landroid/media/RemoteControlClient;

    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->unregisterRemoteControlClient(Landroid/media/RemoteControlClient;)V

    .line 59
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mReceiverComponentName:Landroid/content/ComponentName;

    invoke-virtual {p1, p0}, Landroid/media/AudioManager;->unregisterMediaButtonEventReceiver(Landroid/content/ComponentName;)V

    return-void
.end method

.method public updateCurrentPosition(I)V
    .locals 0

    .line 69
    iput p1, p0, Lcom/sonyericsson/album/video/player/service/RemoteControlClientWrapper;->mCurrentPosition:I

    return-void
.end method
