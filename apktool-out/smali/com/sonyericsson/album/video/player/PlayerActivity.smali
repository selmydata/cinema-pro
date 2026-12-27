.class public Lcom/sonyericsson/album/video/player/PlayerActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "PlayerActivity.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/PlayerServiceHandleable;
.implements Lcom/sonyericsson/album/video/player/PlayerTransitionManagerAccessible;
.implements Lcom/sonyericsson/album/video/common/ActionBarWrapper$IActionBarWrapperAccessible;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;
    }
.end annotation


# static fields
.field public static final EXTRA_LAUNCHED_FROM_MEIZU:Ljava/lang/String; = "launched_from_meizu"

.field public static final EXTRA_LAUNCH_FROM_ALBUM:Ljava/lang/String; = "launch_from_album"

.field public static final EXTRA_SHOW_OVER_LOCK_SCREEN:Ljava/lang/String; = "show_over_lock_screen"

.field private static final MEIZU_PACKAGE_NAME:Ljava/lang/String; = "com.fm.media.gallery.sony"

.field public static final REQUEST_LAUNCH_SETTINGS:I = 0x3ea

.field public static final REQUEST_STORAGE_ACCESS_PERMISSION:I = 0x3e9


# instance fields
.field private mActionBarWrapper:Lcom/sonyericsson/album/video/common/ActionBarWrapper;

.field private mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

.field private mDenyRequiredDialogCallback:Lcom/sonyericsson/album/video/security/PermissionDenyRequiredDialog$DenyRequiredDialogResultCallback;

.field private mIsAccessPermissionRequesting:Z

.field private mIsMultiWindowLaunched:Z

.field private mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

.field private mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

.field private mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

.field private mReqConnectConnectionHandler:Z

.field private mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

.field private final mStoragePermissionListener:Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmConnectionHandler(Lcom/sonyericsson/album/video/player/PlayerActivity;)Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDenyRequiredDialogCallback(Lcom/sonyericsson/album/video/player/PlayerActivity;)Lcom/sonyericsson/album/video/security/PermissionDenyRequiredDialog$DenyRequiredDialogResultCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mDenyRequiredDialogCallback:Lcom/sonyericsson/album/video/security/PermissionDenyRequiredDialog$DenyRequiredDialogResultCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPermissionManager(Lcom/sonyericsson/album/video/player/PlayerActivity;)Lcom/sonyericsson/album/video/security/PermissionManager;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetStorageType(Lcom/sonyericsson/album/video/player/PlayerActivity;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartStorageAccessPermission(Lcom/sonyericsson/album/video/player/PlayerActivity;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startStorageAccessPermission(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 79
    new-instance v0, Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;-><init>(Lcom/sonyericsson/album/video/player/PlayerActivity;Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener-IA;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mStoragePermissionListener:Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mReqConnectConnectionHandler:Z

    .line 96
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsAccessPermissionRequesting:Z

    .line 98
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsMultiWindowLaunched:Z

    .line 100
    new-instance v0, Lcom/sonyericsson/album/video/player/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/video/player/PlayerActivity$1;-><init>(Lcom/sonyericsson/album/video/player/PlayerActivity;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mDenyRequiredDialogCallback:Lcom/sonyericsson/album/video/security/PermissionDenyRequiredDialog$DenyRequiredDialogResultCallback;

    return-void
.end method

.method private arePermissionGranted()Z
    .locals 1

    .line 491
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

    const/4 v0, 0x3

    .line 492
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/security/PermissionManager;->checkPermissions(I)Lcom/sonyericsson/album/video/security/PermissionManager$ResultList;

    move-result-object p0

    .line 493
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/security/PermissionManager$ResultList;->isAllGranted()Z

    move-result p0

    return p0
.end method

.method private doResume()V
    .locals 2

    .line 250
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsMultiWindowLaunched:Z

    if-nez v0, :cond_0

    .line 251
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->launchMultiWindow()V

    return-void

    .line 254
    :cond_0
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mReqConnectConnectionHandler:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 255
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->connect()V

    .line 256
    iput-boolean v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mReqConnectConnectionHandler:Z

    .line 259
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    if-eqz v0, :cond_2

    .line 260
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;->setFragmentTransactionAllowed(Z)V

    .line 262
    :cond_2
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-eqz p0, :cond_3

    .line 263
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onResume()V

    :cond_3
    return-void
.end method

.method private getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;
    .locals 1

    .line 417
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p0

    const-string v0, "PlayerFragment"

    invoke-virtual {p0, v0}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/album/video/player/PlayerFragment;

    return-object p0
.end method

.method private getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
    .locals 2

    .line 497
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 498
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/sonyericsson/album/video/common/UriConverter;->convertPhotosUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 500
    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->getCinemaMediaItems(Landroid/content/Context;Landroid/net/Uri;)Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;

    move-result-object p0

    .line 501
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/media/CinemaMediaItemData;->getVolumeName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getStorageTypeFromVolumeName(Ljava/lang/String;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method private isInvalidIntent(Landroid/content/Intent;)Z
    .locals 0

    if-eqz p1, :cond_1

    .line 191
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private isInvalidUri()Z
    .locals 1

    .line 198
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonyericsson/album/video/common/UriConverter;->convertPhotosUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private launchMultiWindow()V
    .locals 3

    const/4 v0, 0x1

    .line 516
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsMultiWindowLaunched:Z

    .line 517
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 518
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-class v2, Lcom/sonyericsson/album/video/player/MultiWindowActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v1, 0x2000000

    .line 519
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 520
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startActivity(Landroid/content/Intent;)V

    .line 521
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->finish()V

    return-void
.end method

.method private setShowOverLockScreen(Z)V
    .locals 1

    .line 303
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/high16 v0, 0x80000

    if-eqz p1, :cond_0

    .line 305
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    goto :goto_0

    .line 307
    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/Window;->clearFlags(I)V

    :goto_0
    return-void
.end method

.method private showToast(I)V
    .locals 1

    .line 401
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    invoke-static {v0, p0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 402
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private startStorageAccessPermission(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V
    .locals 1

    .line 507
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsAccessPermissionRequesting:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->UNKNOWN:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-eq p1, v0, :cond_0

    .line 509
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;->newIntent(Ljava/lang/String;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x3e9

    .line 510
    invoke-virtual {p0, p1, v0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startActivityForResult(Landroid/content/Intent;I)V

    const/4 p1, 0x1

    .line 511
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsAccessPermissionRequesting:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public getActionBarWrapper()Lcom/sonyericsson/album/video/common/ActionBarWrapper;
    .locals 0

    .line 427
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mActionBarWrapper:Lcom/sonyericsson/album/video/common/ActionBarWrapper;

    return-object p0
.end method

.method public getPlayerTransitionManager()Lcom/sonyericsson/album/video/player/PlayerTransitionManager;
    .locals 0

    .line 422
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    return-object p0
.end method

.method public getServiceConnectionHandler()Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;
    .locals 0

    .line 397
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    return-object p0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 432
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x3e9

    if-eq p1, p3, :cond_3

    const/16 p2, 0x3ea

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 441
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->arePermissionGranted()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 442
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 443
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->setPermissionStatus(Z)V

    goto :goto_0

    .line 445
    :cond_1
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startStorageAccessPermission(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    goto :goto_0

    .line 448
    :cond_2
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->finish()V

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    .line 435
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsAccessPermissionRequesting:Z

    const/4 p1, 0x2

    if-ne p2, p1, :cond_4

    .line 437
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->finish()V

    :cond_4
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 354
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 356
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mActionBarWrapper:Lcom/sonyericsson/album/video/common/ActionBarWrapper;

    if-eqz p0, :cond_0

    .line 357
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/common/ActionBarWrapper;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 121
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->init(Landroid/content/Context;)V

    .line 122
    invoke-static {}, Lcom/sonyericsson/album/video/common/VideoPerformanceReporter;->startMeasure()V

    .line 123
    sget-object v0, Lcom/sonyericsson/album/video/common/VideoPerformanceReporter$Trace;->ACTIVITY_ON_CREATE:Lcom/sonyericsson/album/video/common/VideoPerformanceReporter$Trace;

    invoke-static {v0}, Lcom/sonyericsson/album/video/common/VideoPerformanceReporter;->printElapsedTime(Lcom/sonyericsson/album/video/common/VideoPerformanceReporter$Trace;)V

    .line 125
    invoke-static {}, Lcom/sonyericsson/album/video/common/Config;->logVersionName()V

    .line 127
    sget v0, Lcom/sonyericsson/album/video/R$style;->Theme_Dark_Player:I

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setTheme(I)V

    .line 128
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 130
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 131
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->isInvalidIntent(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 132
    sget p1, Lcom/sonyericsson/album/video/R$string;->video_playback_error_generic_failure_txt:I

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->showToast(I)V

    .line 133
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->finish()V

    return-void

    .line 139
    :cond_0
    const-string v0, "accept_cta_privacy_policy"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    .line 140
    invoke-static {}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->getInstance()Lcom/sonyericsson/album/idd/common/DataSenderManager;

    move-result-object v1

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/sonyericsson/album/idd/common/DataSenderManager;->setIddEnabled(Z)V

    .line 144
    :cond_1
    new-instance v0, Lcom/sonyericsson/album/video/security/PermissionManager;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/video/security/PermissionManager;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

    .line 145
    new-instance v0, Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    sget v1, Lcom/sonyericsson/album/video/R$id;->main_content:I

    invoke-direct {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerTransitionManager;-><init>(I)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    .line 146
    new-instance v0, Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    iget-object v3, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    invoke-direct {v0, p0, v1, v3}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;-><init>(Landroid/app/Activity;Landroid/app/FragmentManager;Lcom/sonyericsson/album/video/player/PlayerTransitionManager;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    .line 149
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->initPlayback(Landroid/content/Intent;)V

    .line 151
    sget p1, Lcom/sonyericsson/album/video/R$layout;->video_activity:I

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setContentView(I)V

    .line 153
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "screen_orientation_sensor"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x4

    .line 154
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setRequestedOrientation(I)V

    goto :goto_0

    :cond_2
    const/4 p1, -0x1

    .line 156
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setRequestedOrientation(I)V

    .line 159
    :goto_0
    sget p1, Lcom/sonyericsson/album/video/R$id;->toolbar:I

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    .line 160
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 162
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object p1

    if-nez p1, :cond_3

    .line 163
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "key_check_remote_playback"

    .line 164
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 165
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "com.fm.media.gallery.sony"

    .line 166
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getCallingPackage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 165
    const-string v2, "launched_from_meizu"

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 167
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerTransitionManager:Lcom/sonyericsson/album/video/player/PlayerTransitionManager;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Lcom/sonyericsson/album/video/player/PlayerTransitionManager;->start(Landroid/app/Activity;Landroid/content/Intent;)Z

    .line 170
    :cond_3
    new-instance p1, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    invoke-direct {p1, p0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    .line 172
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->arePermissionGranted()Z

    move-result p1

    if-nez p1, :cond_4

    .line 173
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    invoke-virtual {p1, v1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->setPermissionStatus(Z)V

    .line 174
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

    const/4 v0, 0x3

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mStoragePermissionListener:Lcom/sonyericsson/album/video/player/PlayerActivity$StoragePermissionListener;

    invoke-virtual {p1, v0, v2}, Lcom/sonyericsson/album/video/security/PermissionManager;->requestPermissions(ILcom/sonyericsson/album/video/security/IPermissionListener;)V

    goto :goto_1

    .line 177
    :cond_4
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    .line 178
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 179
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->setPermissionStatus(Z)V

    .line 180
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startStorageAccessPermission(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    .line 183
    :cond_5
    :goto_1
    iput-boolean v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mReqConnectConnectionHandler:Z

    .line 185
    new-instance p1, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    invoke-direct {p1, p0}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    .line 187
    new-instance p1, Lcom/sonyericsson/album/video/common/ActionBarWrapper;

    sget v0, Lcom/sonyericsson/album/video/R$id;->main_content:I

    invoke-direct {p1, p0, v0}, Lcom/sonyericsson/album/video/common/ActionBarWrapper;-><init>(Landroid/app/Activity;I)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mActionBarWrapper:Lcom/sonyericsson/album/video/common/ActionBarWrapper;

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 329
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 334
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 335
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->finishPlayback()V

    .line 336
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    .line 339
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    if-eqz v0, :cond_1

    .line 340
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->disconnect()V

    .line 341
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    .line 344
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    if-eqz v0, :cond_2

    .line 345
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;->unregister()V

    .line 346
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    .line 349
    :cond_2
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mActionBarWrapper:Lcom/sonyericsson/album/video/common/ActionBarWrapper;

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 366
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-nez v0, :cond_0

    .line 367
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 369
    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 378
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 379
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getPlayerFragment()Lcom/sonyericsson/album/video/player/PlayerFragment;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;->BACK_KEY:Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/PlayerFragment;->sendPlayerClosedEvent(Lcom/sonymobile/cinemapro/common/util/idd/IddUtilCommon$ClosedBy;)V

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-nez v0, :cond_1

    .line 382
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0

    .line 384
    :cond_1
    invoke-virtual {v0, p1, p2}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    const/16 v0, 0x6c

    if-ne p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 392
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p0

    return p0
.end method

.method public onMultiWindowModeChanged(Z)V
    .locals 0

    .line 483
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onMultiWindowModeChanged(Z)V

    if-eqz p1, :cond_0

    .line 484
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 485
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->arePermissionGranted()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-boolean p1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsMultiWindowLaunched:Z

    if-nez p1, :cond_0

    .line 486
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->launchMultiWindow()V

    :cond_0
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 0

    .line 407
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 412
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->finish()V

    .line 413
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/PlayerActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    .line 269
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 274
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-eqz p0, :cond_0

    .line 275
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onPause()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPermissionManager:Lcom/sonyericsson/album/video/security/PermissionManager;

    invoke-virtual {v0, p1, p2, p3}, Lcom/sonyericsson/album/video/security/PermissionManager;->onRequestPermissionsResult(I[Ljava/lang/String;[I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 461
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 218
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 223
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1004

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 226
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->arePermissionGranted()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 228
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->isInvalidUri()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 232
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mConnectionHandler:Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;

    invoke-virtual {v1, v0}, Lcom/sonyericsson/album/video/player/service/VideoPlayerServiceConnectionHandler;->setPermissionStatus(Z)V

    if-eqz v0, :cond_1

    .line 235
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->doResume()V

    goto :goto_1

    .line 236
    :cond_1
    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mIsAccessPermissionRequesting:Z

    if-nez v0, :cond_2

    .line 238
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onError()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 203
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 208
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-eqz v0, :cond_0

    .line 209
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 211
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    .line 212
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;->setFragmentTransactionAllowed(Z)V

    :cond_1
    return-void
.end method

.method public onStart()V
    .locals 4

    .line 281
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 283
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 284
    const-string v1, "show_over_lock_screen"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    .line 285
    const-string v3, "launch_from_album"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v1, :cond_0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 287
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/PlayerActivity;->setShowOverLockScreen(Z)V

    .line 294
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-eqz v0, :cond_1

    .line 295
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onStart()V

    .line 297
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    if-eqz p0, :cond_2

    .line 298
    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;->register()V

    :cond_2
    return-void
.end method

.method public onStop()V
    .locals 1

    .line 313
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 319
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mPlayerFragmentController:Lcom/sonyericsson/album/video/player/PlayerFragmentController;

    if-eqz v0, :cond_0

    .line 320
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlayerFragmentController;->onStop()V

    .line 322
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerActivity;->mShutdownBroadcastReceiver:Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;

    if-eqz p0, :cond_1

    const/4 v0, 0x0

    .line 323
    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/player/ShutdownBroadcastReceiver;->setFragmentTransactionAllowed(Z)V

    :cond_1
    return-void
.end method
