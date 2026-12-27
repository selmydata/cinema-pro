.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateVideoRecording"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateVideoRecording"


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1825
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1826
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const/4 p0, 0x1

    .line 1827
    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 1

    .line 1832
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke StateVideoRecording"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1833
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->entry()V

    .line 1834
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mcheckThermalWarning(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method public varargs handleClearFocus([Ljava/lang/Object;)V
    .locals 0

    .line 1915
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->resetFocusModeAndCommit()V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingLow([Ljava/lang/Object;)V
    .locals 0

    .line 1879
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingUltraLow([Ljava/lang/Object;)V
    .locals 0

    .line 1884
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setUltraLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverCritical([Ljava/lang/Object;)V
    .locals 0

    .line 1895
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->handleOnHeatedOverCritical([Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnReachBatteryLimit([Ljava/lang/Object;)V
    .locals 6

    .line 1888
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 1889
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v1, v5}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V

    invoke-static {v0, v2, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1890
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    return-void
.end method

.method public varargs handleOnVideoRecordingDone([Ljava/lang/Object;)V
    .locals 3

    .line 1843
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1848
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 1849
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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

.method public varargs handleSetTouchedPosition([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 1905
    aget-object p1, p1, v0

    check-cast p1, Landroid/graphics/Rect;

    .line 1906
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1910
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusPositionAndCommit(Landroid/graphics/Rect;)V

    return-void
.end method

.method public varargs handleStartRecording([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopRecording([Ljava/lang/Object;)V
    .locals 3

    .line 1873
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1874
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    return-void
.end method

.method public varargs handleStorageError([Ljava/lang/Object;)V
    .locals 5

    const/4 v0, 0x0

    .line 1854
    aget-object v1, p1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v2, 0x1

    .line 1855
    aget-object p1, p1, v2

    check-cast p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    .line 1856
    sget-object v3, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;->CORRUPT:Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    if-ne p1, v3, :cond_1

    .line 1863
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Storage corruption : state = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 1864
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0

    .line 1866
    :cond_1
    :goto_0
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v3

    invoke-virtual {v3, v1, p1, v2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageErrorDetected(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Z)V

    .line 1867
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p1, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1868
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    return-void
.end method

.method protected isPaused()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method
