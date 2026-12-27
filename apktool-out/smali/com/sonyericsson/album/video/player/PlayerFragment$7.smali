.class Lcom/sonyericsson/album/video/player/PlayerFragment$7;
.super Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerWrapper;
.source "PlayerFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonyericsson/album/video/player/PlayerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;


# direct methods
.method constructor <init>(Lcom/sonyericsson/album/video/player/PlayerFragment;)V
    .locals 0

    .line 594
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerControllerListenerWrapper;-><init>()V

    return-void
.end method

.method private updateMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 1

    if-eqz p1, :cond_1

    .line 763
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 764
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 765
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object p1

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->updateMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 767
    :cond_0
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mupdateVideoMetadataToOptionMenuController(Lcom/sonyericsson/album/video/player/PlayerFragment;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 769
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mprepareOptionsMenu(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    return-void
.end method


# virtual methods
.method public onBuffering()V
    .locals 1

    .line 656
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mshowCenterLoading(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    .line 658
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misPlayingOnDevice(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 659
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mshowControllers(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    :cond_0
    return-void
.end method

.method public onDurationChange(I)V
    .locals 0

    .line 665
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->setDuration(I)V

    return-void
.end method

.method public onFlashCompleted(IZ)V
    .locals 0

    return-void
.end method

.method public onLoadingVideo()V
    .locals 1

    .line 632
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->stopObservePagerOnTouch()V

    .line 633
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setPageScrollEnable(Z)V

    return-void
.end method

.method public onMetadataUpdated(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 755
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->updateMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    return-void
.end method

.method public onPlayableRangeUpdated(I)V
    .locals 0

    .line 715
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->setDownloadPercent(I)V

    return-void
.end method

.method public onPlaybackError(Landroid/os/Bundle;)V
    .locals 0

    .line 705
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->onPlaybackError(Landroid/os/Bundle;)V

    return-void
.end method

.method public onPlaybackFinished()V
    .locals 1

    .line 641
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->isWinding()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 642
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->pause()V

    return-void

    .line 646
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mneedRewindOnPlaybackEnd(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 647
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mfinishMe(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    .line 648
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->getDuration()I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->setPlayPosition(I)V

    goto :goto_0

    .line 650
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mshowControllers(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    :goto_0
    return-void
.end method

.method public onPlaybackPaused()V
    .locals 3

    .line 673
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setCenterBufferingIconVisibility(I)V

    .line 675
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mshowControllers(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    .line 677
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misPlayingOnDevice(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misValidVideoSize(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setScalingEnable(Z)V

    .line 678
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->startObservePagerOnTouch()V

    return-void
.end method

.method public onPlaybackReady(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;ZZII)V
    .locals 0

    .line 602
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setScalingEnable(Z)V

    .line 603
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$msetupPlayer(Lcom/sonyericsson/album/video/player/PlayerFragment;Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;)V

    .line 604
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$msetPlaybackStatus(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    return-void
.end method

.method public onPlaybackStarted()V
    .locals 4

    .line 613
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misPlayingOnDevice(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misValidVideoSize(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setScalingEnable(Z)V

    .line 615
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$misPlayingOnDevice(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 616
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmIsStartingRemotePlayback(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 617
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0, v3}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmIsStartingRemotePlayback(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    .line 618
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0, v2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mshowControllers(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    .line 619
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mhideLoadingIndicator(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    goto :goto_1

    .line 622
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/16 v1, 0xbb8

    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mhideControllers(Lcom/sonyericsson/album/video/player/PlayerFragment;I)V

    .line 625
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setCenterBufferingIconVisibility(I)V

    .line 627
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->startObservePagerOnTouch()V

    return-void
.end method

.method public onProgressUpdated(I)V
    .locals 0

    .line 710
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->setPlayPosition(I)V

    return-void
.end method

.method public onRelease()V
    .locals 2

    .line 683
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->isVideoPlayerControllerAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 688
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->setVideoPlayerController(Lcom/sonyericsson/album/video/player/service/IVideoPlayerController;)V

    .line 690
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setCenterBufferingIconVisibility(I)V

    .line 692
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmIsReadyToPlay(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    return-void
.end method

.method public onRequestStreamMetadataCompleted(Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V
    .locals 0

    return-void
.end method

.method public onTrackChangeStarted()V
    .locals 2

    .line 723
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmIsTrackChanging(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    .line 724
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setPageScrollEnable(Z)V

    .line 726
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmLoadingViewController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/LoadingViewController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 727
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmLoadingViewController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/LoadingViewController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/LoadingViewController;->showLoadingIndicator()V

    .line 730
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->resetVideoSurfaceView()V

    .line 731
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->clearAll()V

    .line 732
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mdestroyControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)V

    return-void
.end method

.method public onTrackChanged(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 4

    .line 740
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 741
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mupdateVideoMetadataToOptionMenuController(Lcom/sonyericsson/album/video/player/PlayerFragment;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 742
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlaylistSeed(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlaylistSeed;->getParams()Lcom/sonyericsson/album/video/player/PlaylistSeedParams;

    move-result-object v0

    .line 743
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    .line 744
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getTrackNumber()I

    move-result v2

    .line 745
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getDatabaseId()I

    move-result p1

    if-eqz v1, :cond_0

    .line 746
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-virtual {v3}, Lcom/sonyericsson/album/video/player/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getDisplayNameMediaItem(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 744
    :goto_0
    invoke-virtual {v0, v2, p1, v1}, Lcom/sonyericsson/album/video/player/PlaylistSeedParams;->updateStartPosition(IILjava/lang/String;)V

    .line 748
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmIsTrackChanging(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    .line 749
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->setStretchVideo(Z)V

    .line 750
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerViewsController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerViewsController;

    move-result-object p1

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$7;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmController(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/VideoPlayerControllerWrapper;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/sonyericsson/album/video/player/PlayerViewsController;->moveCurrentPagePosition(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    return-void
.end method
