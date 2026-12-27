.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateWarning"
.end annotation


# instance fields
.field private mIsMountNotified:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 2021
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    const/4 v0, 0x0

    .line 2022
    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 2023
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mcheckThermalWarning(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 2025
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 2026
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->mIsMountNotified:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 0

    .line 2031
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "invoke StateWarning"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleClearFocus([Ljava/lang/Object;)V
    .locals 0

    .line 2115
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->resetFocusModeAndCommit()V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingLow([Ljava/lang/Object;)V
    .locals 0

    .line 2036
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingUltraLow([Ljava/lang/Object;)V
    .locals 0

    .line 2041
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setUltraLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverWarningExtra([Ljava/lang/Object;)V
    .locals 0

    .line 2100
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->enableFpsLimitation()V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 2052
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZLcom/sonymobile/cinemapro/controller/StateMachine$StatePause-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleResume([Ljava/lang/Object;)V
    .locals 0

    .line 2047
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method public varargs handleSetTouchedPosition([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 2105
    aget-object p1, p1, v0

    check-cast p1, Landroid/graphics/Rect;

    .line 2106
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2110
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusPositionAndCommit(Landroid/graphics/Rect;)V

    return-void
.end method

.method public varargs handleStorageError([Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x0

    .line 2057
    aget-object v1, p1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v2, 0x1

    .line 2058
    aget-object p1, p1, v2

    check-cast p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    .line 2059
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v2

    invoke-virtual {v2, v1, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageErrorDetected(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Z)V

    .line 2060
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeStateByStorageError(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V

    return-void
.end method

.method public varargs handleStorageMounted([Ljava/lang/Object;)V
    .locals 2

    .line 2067
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->mIsMountNotified:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 2071
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->mIsMountNotified:Z

    const/4 v1, 0x0

    .line 2072
    aget-object v1, p1, v1

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    .line 2073
    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 2081
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageMounted()V

    if-eqz p1, :cond_1

    .line 2083
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    goto :goto_0

    .line 2085
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->isStorageAccessGranted(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 2086
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->onStorageMounted()V

    goto :goto_0

    .line 2088
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->startStorageAccessPermissionActivity(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)V

    :goto_0
    return-void
.end method

.method public varargs handleSwitchCamera([Ljava/lang/Object;)V
    .locals 0

    .line 2095
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mswitchCamera(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method
