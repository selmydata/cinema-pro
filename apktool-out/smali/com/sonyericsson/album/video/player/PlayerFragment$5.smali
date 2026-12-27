.class Lcom/sonyericsson/album/video/player/PlayerFragment$5;
.super Ljava/lang/Object;
.source "PlayerFragment.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;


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

    .line 385
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDeleteSelected()V
    .locals 5

    .line 431
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmIsSavedInstanceStateCalled(Lcom/sonyericsson/album/video/player/PlayerFragment;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmActivity(Lcom/sonyericsson/album/video/player/PlayerFragment;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 435
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    .line 436
    new-instance v1, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v2}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmActivity(Lcom/sonyericsson/album/video/player/PlayerFragment;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v3}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v3

    new-instance v4, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;

    invoke-direct {v4, p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment$5$1;-><init>(Lcom/sonyericsson/album/video/player/PlayerFragment$5;Ljava/lang/String;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;-><init>(Landroid/app/Activity;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/player/DeleteDialogCreator$DeleteDialogListener;)V

    .line 450
    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/DeleteDialogCreator;->create()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onDetailsSelected()V
    .locals 2

    .line 455
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 458
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerDetailsFragment;->newInstance(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)Lcom/sonyericsson/album/video/player/PlayerDetailsFragment;

    move-result-object v0

    .line 459
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmActivity(Lcom/sonyericsson/album/video/player/PlayerFragment;)Landroid/app/Activity;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const-string v1, "details_fragment"

    invoke-virtual {v0, p0, v1}, Lcom/sonyericsson/album/video/player/PlayerDetailsFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public onVideoEditorSelected()V
    .locals 12

    .line 396
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmActivity(Lcom/sonyericsson/album/video/player/PlayerFragment;)Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    .line 397
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 401
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    .line 402
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object v0

    .line 403
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object v1

    .line 404
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getRelativePath()Ljava/lang/String;

    move-result-object v2

    .line 405
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_3

    if-eqz v2, :cond_3

    if-nez v0, :cond_1

    goto :goto_0

    .line 410
    :cond_1
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mgetEditSavePath(Lcom/sonyericsson/album/video/player/PlayerFragment;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 411
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const-string v4, "SCREEN_GRABS"

    invoke-static {v2, v4}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->concat(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$mgetEditSavePath(Lcom/sonyericsson/album/video/player/PlayerFragment;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 414
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    .line 415
    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v3, "PlayerFragment"

    invoke-virtual {v1, v3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object v5

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v1

    .line 416
    invoke-virtual {v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v6

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmVideoMetadata(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object v7

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmPlayerResumeParams(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerResumeParams;

    move-result-object p0

    .line 417
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->getPlayPosition()I

    move-result p0

    int-to-long v8, p0

    .line 415
    invoke-static/range {v5 .. v11}, Lcom/sonyericsson/album/video/common/IntentHelper;->startVideoEditor(Landroid/app/Fragment;Landroid/net/Uri;Ljava/lang/String;JLjava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    .line 419
    const-string p0, "Can\'t find photo capture app"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    goto :goto_0

    .line 421
    :cond_2
    invoke-static {v2}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->trackScreenGrabEventIfNeeded(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 422
    invoke-static {}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->create()Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;

    move-result-object p0

    const-string v1, "-edited-"

    .line 423
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 422
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->setIsFirstTrim(Z)Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;

    move-result-object p0

    .line 424
    invoke-virtual {p0}, Lcom/sonyericsson/album/idd/IddCinemaLaunchEditorEvent;->trackEvent()V

    :cond_3
    :goto_0
    return-void
.end method

.method public selectSoundSettings()V
    .locals 1

    .line 388
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 389
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fgetmControllerView(Lcom/sonyericsson/album/video/player/PlayerFragment;)Lcom/sonyericsson/album/video/player/PlayerControllerView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerControllerView;->showSeekBarOnly()V

    .line 391
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerFragment$5;->this$0:Lcom/sonyericsson/album/video/player/PlayerFragment;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerFragment;->-$$Nest$fputmUserIsNavigatingSoundMenu(Lcom/sonyericsson/album/video/player/PlayerFragment;Z)V

    return-void
.end method
