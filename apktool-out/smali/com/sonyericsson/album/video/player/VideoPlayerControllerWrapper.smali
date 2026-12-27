.class public Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;
.super Ljava/lang/Object;
.source "VideoPlayerControllerWrapper.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper$Params;
    }
.end annotation


# static fields
.field public static final SCALING_MODE_TO_FIT:I = 0x1

.field public static final SCALING_MODE_TO_FIT_WITH_CROP:I = 0x2


# instance fields
.field private mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    .locals 0

    .line 329
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 331
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->addListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 333
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 336
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public enableClosedCaption(Z)V
    .locals 0

    .line 404
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 406
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->enableClosedCaption(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 408
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 411
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public flashForward(I)V
    .locals 0

    .line 561
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 563
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->flashForward(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 565
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 568
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public flashRewind(I)V
    .locals 0

    .line 574
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 576
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->flashRewind(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 578
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 581
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getAudioSessionId()I
    .locals 0

    .line 462
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 464
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getAudioSessionId()I

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 466
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 469
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public getCurrentPosition()V
    .locals 0

    .line 548
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 550
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getCurrentPosition()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 552
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 555
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public getDuration()I
    .locals 0

    .line 417
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 419
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getDuration()I

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 421
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 424
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public getNowPlayingIntent()Landroid/content/Intent;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 615
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 617
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getNowPlayingIntent()Landroid/content/Intent;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 619
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 622
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPlaySpeed()F
    .locals 0

    .line 517
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 519
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getPlaySpeed()F

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 521
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 524
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public getPlaylistSeed()Lcom/sonyericsson/album/video/player/PlaylistSeed;
    .locals 0

    .line 503
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 505
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getPlaylistSeed()Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 507
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 510
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVideoConfig()Lcom/sonyericsson/album/video/player/controller/VideoConfig;
    .locals 0

    .line 588
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 590
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getVideoConfig()Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 592
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 595
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;
    .locals 0

    .line 355
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 357
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 359
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 362
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public hasClosedCaption()Z
    .locals 0

    .line 447
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 449
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->hasClosedCaption()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 451
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 454
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public hasSubtitle()Z
    .locals 0

    .line 432
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 434
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->hasSubtitle()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 436
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 439
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public isBuffering()Z
    .locals 0

    .line 223
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 225
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->isBuffering()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 227
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 230
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public isPlayOnAudioFocus()Z
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 87
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->isPlayOnAudioFocus()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 89
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 92
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public isPlaying()Z
    .locals 0

    .line 208
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 210
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->isPlaying()Z

    move-result p0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 212
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 215
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public isVideoPlayerControllerAvailable()Z
    .locals 0

    .line 530
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public nextTrack()V
    .locals 0

    .line 130
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 132
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->nextTrack()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 134
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 137
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public pause()V
    .locals 0

    .line 117
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 119
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->pause()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 121
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 124
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public play()V
    .locals 0

    .line 104
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 106
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->play()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 108
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 111
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public prevTrack()V
    .locals 0

    .line 143
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 145
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->prevTrack()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 147
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 150
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public removeListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    .locals 0

    .line 342
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 344
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->removeListener(Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 346
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 349
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public removeVideoDisplay(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 371
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    .line 374
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_1

    .line 376
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->removeVideoDisplay(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 378
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 381
    :cond_1
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public requestStreamMetadata()V
    .locals 0

    .line 316
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 318
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->requestStreamMetadata()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 320
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 323
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public requestVideoSize()V
    .locals 0

    .line 535
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 537
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->requestVideoSize()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 539
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 542
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public seekTo(I)V
    .locals 0

    .line 264
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 266
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->seekTo(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 268
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 271
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public selectStreamAndReset(II)V
    .locals 0

    .line 303
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 305
    :try_start_0
    invoke-interface {p0, p1, p2}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->selectStreamAndReset(II)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 307
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 310
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setClosedCaptionDisplay(Lcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    .locals 0

    .line 290
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 292
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setClosedCaptionDisplay(Lcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 294
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 297
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setMute(Z)V
    .locals 0

    .line 477
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 479
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setMute(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 481
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 484
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setPlaylistPosition(ILcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    .locals 0

    .line 156
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 158
    :try_start_0
    invoke-interface {p0, p1, p2}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setPlaylistPosition(ILcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 160
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 163
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setProgressRefreshInterval(I)V
    .locals 0

    .line 195
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 197
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setProgressRefreshInterval(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 199
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 202
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setSubtitleDisplay(Lcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    .locals 0

    .line 277
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 279
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setSubtitleDisplay(Lcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 281
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 284
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setSubtitleVisibility(Z)V
    .locals 0

    .line 602
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 604
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setSubtitleVisibility(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 606
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 609
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setVideoDisplay(ILcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 388
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p1

    .line 391
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_1

    .line 393
    :try_start_0
    invoke-interface {p0, p1, p2}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setVideoDisplay(ILcom/sonyericsson/album/video/player/service/SurfaceHolderWrapper;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 395
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 398
    :cond_1
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public setVideoPlayerController(Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    return-void
.end method

.method public setVideoScalingMode(I)V
    .locals 0

    .line 490
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 492
    :try_start_0
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->setVideoScalingMode(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 494
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 497
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public startSeek()V
    .locals 0

    .line 238
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 240
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->startSeek()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 242
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 245
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public stopSeek()V
    .locals 0

    .line 251
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 253
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->stopSeek()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 255
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 258
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public stopWinding()V
    .locals 0

    .line 169
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 171
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->stopWinding()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 173
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public togglePlayPause()V
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->mController:Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;

    if-eqz p0, :cond_0

    .line 184
    :try_start_0
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;->togglePlayPause()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 186
    :catch_0
    const-string p0, "Caught RemoteException!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto :goto_0

    .line 189
    :cond_0
    const-string p0, "Ignore since IVideoPlayerController sets null"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method
