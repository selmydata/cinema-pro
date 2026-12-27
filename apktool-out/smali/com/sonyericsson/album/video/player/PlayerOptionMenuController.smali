.class public Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;
.super Ljava/lang/Object;
.source "PlayerOptionMenuController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;
    }
.end annotation


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private mCapability:Lcom/sonyericsson/album/video/player/Capability;

.field private mItemCinemaFlag:Landroid/view/MenuItem;

.field private mItemDelete:Landroid/view/MenuItem;

.field private mItemDetails:Landroid/view/MenuItem;

.field private mItemDisplaySettings:Landroid/view/MenuItem;

.field private mItemEditMovie:Landroid/view/MenuItem;

.field private mItemShareOption:Landroid/view/MenuItem;

.field private mItemSoundSettings:Landroid/view/MenuItem;

.field private mItemThrowOption:Landroid/view/MenuItem;

.field private mItemVideoEditor:Landroid/view/MenuItem;

.field private final mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

.field private final mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

.field private mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;


# direct methods
.method static bridge synthetic -$$Nest$mupdateMenusImpl(Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->updateMenusImpl()V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 77
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    .line 78
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

    .line 79
    new-instance p1, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-direct {p1}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;-><init>()V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    return-void

    .line 75
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "parameters must not be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private isDeletable()Z
    .locals 0

    .line 385
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/Capability;->isDeletable()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private isEditable()Z
    .locals 1

    .line 392
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 399
    :cond_0
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getVolumeName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    .line 400
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p0

    return p0
.end method

.method private isMenuEditMovieEnable()Z
    .locals 3

    .line 316
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    if-nez v0, :cond_0

    goto :goto_0

    .line 319
    :cond_0
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/Capability;->isEnableEditMovie()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 322
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->isCameraContent()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 325
    :cond_2
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 326
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    .line 327
    invoke-virtual {v2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v2

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    .line 328
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object p0

    .line 327
    invoke-static {v0, v2, p0}, Lcom/sonyericsson/album/video/common/IntentHelper;->isEditAppInstalled(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method private isMenuVideoEditorEnable()Z
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    if-nez v0, :cond_0

    goto :goto_0

    .line 341
    :cond_0
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/Capability;->isEnableEditMovie()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 344
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->isCameraContent()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 347
    :cond_2
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 348
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    .line 349
    invoke-virtual {v1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v1

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object p0

    .line 348
    invoke-static {v0, v1, p0}, Lcom/sonyericsson/album/video/common/IntentHelper;->isVideoEditorAppInstalled(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_3
    :goto_0
    return v1
.end method

.method private isSharable()Z
    .locals 3

    .line 359
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/Capability;->isSharable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    if-eqz v0, :cond_4

    .line 364
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 368
    :cond_1
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v2}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v2

    if-nez v2, :cond_2

    return v1

    .line 372
    :cond_2
    invoke-static {v0}, Lcom/sonyericsson/album/video/common/VideoTypeChecker;->isNotMediaStoreContent(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 375
    :cond_3
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/common/ShareManager;->isUriSharable(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0

    return p0

    :cond_4
    :goto_0
    return v1
.end method

.method private isSoundSettingsEnable()Z
    .locals 1

    .line 381
    sget-object v0, Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;->AUDIO_EFFECT_CONTROL_PANEL:Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;->isAvailable(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private isThrowEnable()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private onOptionDeleteSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 182
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

    if-eqz p0, :cond_0

    .line 183
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;->onDeleteSelected()V

    :cond_0
    return-void
.end method

.method private onOptionDetailsSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 188
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

    if-eqz p0, :cond_0

    .line 189
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;->onDetailsSelected()V

    :cond_0
    return-void
.end method

.method private onOptionDisplaySettingsSelected()V
    .locals 2

    .line 140
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.DISPLAY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 141
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-static {v1, v0}, Lcom/sonyericsson/album/video/common/IntentHelper;->isIntentAvailable(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 142
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 144
    :cond_0
    const-string p0, "Display setting is not available. May be restricted"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private onOptionEditMovieSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 150
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    .line 151
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMediaStoreUri()Landroid/net/Uri;

    move-result-object v0

    .line 152
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object p1

    .line 151
    invoke-static {p0, v0, p1}, Lcom/sonyericsson/album/video/common/IntentHelper;->startEditMovie(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 154
    const-string p0, "Can\'t find movie edit app"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private onOptionFavoriteSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 2

    .line 166
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getCinemaFlagged()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 167
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getRelativePath()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 169
    invoke-static {v0, v1}, Lcom/sonyericsson/album/idd/IddCinemaHelper;->trackFavoriteEventIfNeeded(Ljava/lang/String;Z)Z

    .line 173
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getCinemaFlagged()Z

    move-result v0

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->setCinemaFlagged(Z)V

    .line 174
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->updateMenus()V

    .line 176
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 177
    new-instance v1, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-direct {v1, p0, p1}, Lcom/sonyericsson/album/video/database/CinemaFlagUpdateTask;-><init>(Landroid/content/Context;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 178
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method private onOptionSoundSettingsSelected(I)V
    .locals 3

    .line 125
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

    if-eqz v0, :cond_0

    .line 126
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;->selectSoundSettings()V

    .line 128
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonyericsson.album.video.action.SOUND_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 129
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 130
    const-string v2, "key_audio_session_id"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 131
    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 132
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    .line 133
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/PlayerTransitionManagerAccessible$Accessor;->get(Ljava/lang/Object;)Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 135
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1, p0, v0}, Lcom/sonyericsson/album/video/player/PlayerTransitionManager;->start(Landroid/app/Activity;Landroid/content/Intent;)Z

    :cond_1
    return-void
.end method

.method private onOptionVideoEditorSelected()V
    .locals 0

    .line 160
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mListener:Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;

    if-eqz p0, :cond_0

    .line 161
    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$IOptionMenuActionListener;->onVideoEditorSelected()V

    :cond_0
    return-void
.end method

.method private startShare(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 202
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    if-nez v0, :cond_1

    .line 204
    const-string p0, "Uri must not be null!"

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->e(Ljava/lang/String;)V

    return-void

    .line 208
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object v1

    .line 209
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getRelativePath()Ljava/lang/String;

    move-result-object p1

    .line 208
    invoke-static {p0, v0, v1, p1}, Lcom/sonyericsson/album/video/common/ShareManager;->startShare(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private updateMenusImpl()V
    .locals 4

    .line 247
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemEditMovie:Landroid/view/MenuItem;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 248
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isEditMovieEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemEditMovie:Landroid/view/MenuItem;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isMenuEditMovieEnable()Z

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_0

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemEditMovie:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 255
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemVideoEditor:Landroid/view/MenuItem;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isEditable()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 256
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isVideoEditorEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 257
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemVideoEditor:Landroid/view/MenuItem;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isMenuVideoEditorEnable()Z

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_1

    .line 259
    :cond_2
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemVideoEditor:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 263
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isEditable()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 264
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isCinemaFlagEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 265
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getCinemaFlagged()Z

    move-result v0

    if-nez v0, :cond_4

    .line 266
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    sget v3, Lcom/sonyericsson/album/video/R$drawable;->actionbar_no_flag_icon:I

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 267
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    sget v3, Lcom/sonyericsson/album/video/R$string;->mv_acbar_add_flag_txt:I

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    goto :goto_2

    .line 269
    :cond_4
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    sget v3, Lcom/sonyericsson/album/video/R$drawable;->actionbar_flag_icon:I

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 270
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    sget v3, Lcom/sonyericsson/album/video/R$string;->mv_acbar_delete_flag_txt:I

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    .line 272
    :goto_2
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_3

    .line 274
    :cond_5
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 278
    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemThrowOption:Landroid/view/MenuItem;

    if-eqz v0, :cond_8

    .line 279
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isThrowEnabled()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 280
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemThrowOption:Landroid/view/MenuItem;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isThrowEnable()Z

    move-result v3

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_4

    .line 282
    :cond_7
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemThrowOption:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 286
    :cond_8
    :goto_4
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemShareOption:Landroid/view/MenuItem;

    if-eqz v0, :cond_a

    .line 287
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isShareEnabled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 288
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemShareOption:Landroid/view/MenuItem;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isSharable()Z

    move-result v3

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_5

    .line 290
    :cond_9
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemShareOption:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 294
    :cond_a
    :goto_5
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemSoundSettings:Landroid/view/MenuItem;

    if-eqz v0, :cond_c

    .line 295
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isSoundSettingsEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 296
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemSoundSettings:Landroid/view/MenuItem;

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isSoundSettingsEnable()Z

    move-result v3

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_6

    .line 298
    :cond_b
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemSoundSettings:Landroid/view/MenuItem;

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 302
    :cond_c
    :goto_6
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDisplaySettings:Landroid/view/MenuItem;

    if-eqz v0, :cond_d

    .line 303
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v3}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isDisplaySettingsEnabled()Z

    move-result v3

    invoke-interface {v0, v3}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 306
    :cond_d
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDelete:Landroid/view/MenuItem;

    if-eqz v0, :cond_f

    .line 307
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {v3}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isDeleteEnabled()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->isDeletable()Z

    move-result v3

    if-eqz v3, :cond_e

    move v1, v2

    :cond_e
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 310
    :cond_f
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDetails:Landroid/view/MenuItem;

    if-eqz v0, :cond_10

    .line 311
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->isDetailsEnabled()Z

    move-result p0

    invoke-interface {v0, p0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_10
    return-void
.end method


# virtual methods
.method public isHqButtonEnabled()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 83
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 84
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    .line 85
    sget v1, Lcom/sonyericsson/album/video/R$menu;->player:I

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 87
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_throw_option:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemThrowOption:Landroid/view/MenuItem;

    .line 88
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_share_option:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemShareOption:Landroid/view/MenuItem;

    .line 89
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_sound_settings_option:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemSoundSettings:Landroid/view/MenuItem;

    .line 90
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_display_settings_option:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDisplaySettings:Landroid/view/MenuItem;

    .line 91
    sget v0, Lcom/sonyericsson/album/video/R$id;->actionbar_edit_movie:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemEditMovie:Landroid/view/MenuItem;

    .line 92
    sget v0, Lcom/sonyericsson/album/video/R$id;->actionbar_video_editor:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemVideoEditor:Landroid/view/MenuItem;

    .line 93
    sget v0, Lcom/sonyericsson/album/video/R$id;->actionbar_cinema_flag:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemCinemaFlag:Landroid/view/MenuItem;

    .line 94
    sget v0, Lcom/sonyericsson/album/video/R$id;->actionbar_delete:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDelete:Landroid/view/MenuItem;

    .line 95
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_details:I

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mItemDetails:Landroid/view/MenuItem;

    const/4 p0, 0x1

    return p0
.end method

.method public onOptionsItemSelected(ILcom/sonyericsson/album/video/metadata/common/VideoMetadata;I)Z
    .locals 1

    .line 102
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_share_option:I

    if-ne p1, v0, :cond_0

    .line 103
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->startShare(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    goto :goto_0

    .line 104
    :cond_0
    sget v0, Lcom/sonyericsson/album/video/R$id;->menu_sound_settings_option:I

    if-ne p1, v0, :cond_1

    .line 105
    invoke-direct {p0, p3}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionSoundSettingsSelected(I)V

    goto :goto_0

    .line 106
    :cond_1
    sget p3, Lcom/sonyericsson/album/video/R$id;->menu_display_settings_option:I

    if-ne p1, p3, :cond_2

    .line 107
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionDisplaySettingsSelected()V

    goto :goto_0

    .line 108
    :cond_2
    sget p3, Lcom/sonyericsson/album/video/R$id;->actionbar_edit_movie:I

    if-ne p1, p3, :cond_3

    .line 109
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionEditMovieSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    goto :goto_0

    .line 110
    :cond_3
    sget p3, Lcom/sonyericsson/album/video/R$id;->actionbar_video_editor:I

    if-ne p1, p3, :cond_4

    .line 111
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionVideoEditorSelected()V

    goto :goto_0

    .line 112
    :cond_4
    sget p3, Lcom/sonyericsson/album/video/R$id;->actionbar_cinema_flag:I

    if-ne p1, p3, :cond_5

    .line 113
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionFavoriteSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    goto :goto_0

    .line 114
    :cond_5
    sget p3, Lcom/sonyericsson/album/video/R$id;->actionbar_delete:I

    if-ne p1, p3, :cond_6

    .line 115
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionDeleteSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    goto :goto_0

    .line 116
    :cond_6
    sget p3, Lcom/sonyericsson/album/video/R$id;->menu_details:I

    if-ne p1, p3, :cond_7

    .line 117
    invoke-direct {p0, p2}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->onOptionDetailsSelected(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public setMode(I)V
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mSettings:Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuSettings;->setMode(I)V

    return-void
.end method

.method public updateCapability(Lcom/sonyericsson/album/video/player/Capability;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    return-void
.end method

.method public updateMenus()V
    .locals 2

    .line 238
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mActivity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$1;

    invoke-direct {v1, p0}, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController$1;-><init>(Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public updateMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerOptionMenuController;->mVideoMetadata:Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    return-void
.end method
