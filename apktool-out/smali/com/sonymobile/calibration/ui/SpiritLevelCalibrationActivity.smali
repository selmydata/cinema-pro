.class public Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;
.super Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;
.source "SpiritLevelCalibrationActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;,
        Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;
    }
.end annotation


# static fields
.field private static final ACTION_CAMERA_HEATED_OVER_CRITICAL:Ljava/lang/String; = "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

.field private static final sUiThreadHandler:Landroid/os/Handler;


# instance fields
.field private final REQUESTED_PERMISSIONS:[Ljava/lang/String;

.field private mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

.field private mSpiritLevelCalibrationFragment:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

.field private mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->sUiThreadHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;-><init>()V

    .line 56
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->getPermissionList()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    return-void
.end method

.method public static arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 4

    .line 337
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 338
    invoke-virtual {p0, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private getPermissionList()[Ljava/lang/String;
    .locals 3

    .line 351
    const-string p0, "android.permission.READ_MEDIA_IMAGES"

    const-string v0, "android.permission.READ_MEDIA_VIDEO"

    const-string v1, "android.permission.CAMERA"

    const-string v2, "android.permission.RECORD_AUDIO"

    filled-new-array {v1, v2, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final getUiThreadHandler()Landroid/os/Handler;
    .locals 1

    .line 317
    sget-object v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->sUiThreadHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static isIgnoreKey(I)Z
    .locals 1

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_0

    const/16 v0, 0x50

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private registerThermalAlertReceiver()V
    .locals 3

    .line 177
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    if-nez v0, :cond_0

    .line 178
    new-instance v0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$1;)V

    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    .line 179
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 180
    const-string v1, "com.sonyericsson.psm.action.CAMERA_HEATED_OVER_CRITICAL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 181
    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    const/4 v2, 0x2

    invoke-virtual {p0, v1, v0, v2}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private unRegisterThermalAlertReceiver()V
    .locals 1

    .line 186
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    if-eqz v0, :cond_0

    .line 187
    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 188
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mThermalAlertReceiver:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$ThermalAlertReceiver;

    :cond_0
    return-void
.end method


# virtual methods
.method public disablePreviewScreenshots()V
    .locals 1

    const/4 v0, 0x0

    .line 324
    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->setRecentsScreenshotEnabled(Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 60
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    sget v0, Lcom/sonymobile/calibration/lib/R$layout;->activity_calibration_main:I

    invoke-virtual {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->setContentView(I)V

    .line 63
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/ActivityExtensionsKt;->getActivityRootView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/ViewExtensionsKt;->reserveSystemBarMargin(Landroid/view/View;)V

    if-nez p1, :cond_0

    .line 65
    invoke-static {}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;->newInstance()Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mSpiritLevelCalibrationFragment:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    .line 66
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    sget v0, Lcom/sonymobile/calibration/lib/R$id;->container:I

    iget-object v1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mSpiritLevelCalibrationFragment:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationFragment;

    .line 67
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentTransaction;->replace(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    move-result-object p1

    .line 68
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    .line 70
    :cond_0
    new-instance p1, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    invoke-direct {p1, p0, p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;-><init>(Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    .line 71
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->registerThermalAlertReceiver()V

    .line 72
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->disablePreviewScreenshots()V

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 116
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onDestroy()V

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    .line 118
    invoke-direct {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->unRegisterThermalAlertReceiver()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 123
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 126
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 129
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 145
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 148
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 151
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 134
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 137
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->isIgnoreKey(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 140
    :cond_1
    invoke-super {p0, p1, p2}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public final onPause()V
    .locals 1

    .line 108
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    if-eqz v0, :cond_0

    .line 109
    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;->disableAutoPowerOffTimer()V

    .line 111
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onPause()V

    return-void
.end method

.method public final onResume()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->REQUESTED_PERMISSIONS:[Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->arePermissionsGranted(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 88
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 89
    invoke-virtual {v0}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 91
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 92
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    .line 96
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    if-eqz v0, :cond_2

    .line 97
    invoke-virtual {v0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;->enableAutoPowerOffTimer()V

    goto :goto_0

    .line 100
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->finish()V

    .line 103
    :cond_2
    :goto_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onResume()V

    return-void
.end method

.method public onUserInteraction()V
    .locals 0

    .line 78
    invoke-super {p0}, Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;->onUserInteraction()V

    .line 80
    iget-object p0, p0, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity;->mAutoPowerOffTimer:Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;

    if-eqz p0, :cond_0

    .line 81
    invoke-virtual {p0}, Lcom/sonymobile/calibration/ui/SpiritLevelCalibrationActivity$AutoPowerOffTimer;->restartAutoPowerOffTimer()V

    :cond_0
    return-void
.end method
