.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateVideoReady"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateVideoReady"


# instance fields
.field private mBeforeState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1606
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1607
    monitor-enter p1

    .line 1608
    :try_start_0
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->mBeforeState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    .line 1609
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1610
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_READY:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void

    :catchall_0
    move-exception p0

    .line 1609
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private requestStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
    .locals 4

    .line 1680
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->START_REC:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1682
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->canPushStoreRequest(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1686
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;->getType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->playSound(I)V

    .line 1688
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mpauseAudioPlaybackForRecord(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1691
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording-IA;)V

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1694
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {v1, v2, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;)V

    .line 1695
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$StartRecordingTask;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1697
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->START_REC:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 3

    .line 1615
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1616
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mcheckThermalWarning(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1619
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1620
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 1621
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1623
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1626
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->hasDeviceError()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 1631
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->mBeforeState:Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    instance-of v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmProjectInfo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    move-result-object v0

    .line 1632
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1633
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mshowMaxClipErrorDialog(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    :cond_4
    return-void
.end method

.method public varargs handleClearFocus([Ljava/lang/Object;)V
    .locals 0

    .line 1729
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->resetFocusModeAndCommit()V

    return-void
.end method

.method public varargs handleOnEvfPrepared([Ljava/lang/Object;)V
    .locals 1

    .line 1639
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    aget-object p1, p1, v0

    check-cast p1, Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$msetEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingLow([Ljava/lang/Object;)V
    .locals 0

    .line 1707
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingUltraLow([Ljava/lang/Object;)V
    .locals 0

    .line 1712
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setUltraLowPower()V

    return-void
.end method

.method public varargs handleOnHeatedOverWarningExtra([Ljava/lang/Object;)V
    .locals 0

    .line 1702
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->enableFpsLimitation()V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1644
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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

    .line 1719
    aget-object p1, p1, v0

    check-cast p1, Landroid/graphics/Rect;

    .line 1720
    invoke-virtual {p1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1724
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusPositionAndCommit(Landroid/graphics/Rect;)V

    return-void
.end method

.method public varargs handleStartRecording([Ljava/lang/Object;)V
    .locals 2

    if-eqz p1, :cond_1

    .line 1663
    array-length v0, p1

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 1664
    aget-object p1, p1, v0

    check-cast p1, Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;

    .line 1671
    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/project/CinemaProject;->isClipReachedMax(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1672
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mshowMaxClipErrorDialog(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    return-void

    .line 1676
    :cond_0
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->requestStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V

    return-void

    .line 1667
    :cond_1
    const-string p0, "Cannot start recording because project info is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void
.end method

.method public varargs handleStorageError([Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x0

    .line 1649
    aget-object v1, p1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v2, 0x1

    .line 1650
    aget-object p1, p1, v2

    check-cast p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    .line 1651
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v2

    invoke-virtual {v2, v1, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageErrorDetected(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Z)V

    .line 1652
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeStateByStorageError(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;)V

    return-void
.end method

.method public varargs handleSwitchCamera([Ljava/lang/Object;)V
    .locals 0

    .line 1657
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoReady;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mswitchCamera(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method
