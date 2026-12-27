.class Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CameraDeviceHandlerCallbackImpl"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 3322
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method


# virtual methods
.method public onCameraActivated(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 3360
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_ACTIVATED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCameraClosed(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 3355
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_DEVICE_CLOSED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCameraOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 3350
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_CAMERA_DEVICE_OPENED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public onCaptureRequested()V
    .locals 1

    .line 3365
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3366
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onCaptureRequested()V

    :cond_0
    return-void
.end method

.method public onDeviceError()V
    .locals 2

    .line 3327
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3331
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x1

    .line 3332
    invoke-static {v1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 3334
    invoke-virtual {v0}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3336
    const-string v0, "ERROR:[Screen backlight is ON."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 3337
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3342
    :cond_1
    const-string v0, "ERROR:[Screen backlight is OFF. Force close application.]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 3344
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->finishAndKillProcess()V

    :goto_0
    return-void
.end method

.method public onFocusRangeChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;)V
    .locals 3

    .line 3503
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3504
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningReceived()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 3508
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->getDistance()F

    move-result v0

    const/4 v1, 0x0

    .line 3509
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-ltz v1, :cond_2

    .line 3510
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;->getFocusRangeKnobPosition(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;F)F

    move-result v0

    goto :goto_0

    :cond_2
    const/high16 v0, -0x40800000    # -1.0f

    .line 3515
    :goto_0
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "convert focus distance {"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3516
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->getDistance()F

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "} to range {"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 3515
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3519
    :cond_3
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 3520
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    float-to-int v0, v0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->isSuccess()Z

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onFocusRangeChanged(IZ)V

    :cond_4
    return-void
.end method

.method public onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 1

    .line 3540
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3541
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    :cond_0
    return-void
.end method

.method public onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 1

    .line 3547
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3548
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    :cond_0
    return-void
.end method

.method public onPreviewStarted()V
    .locals 2

    .line 3372
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    .line 3373
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->hideBlackScreen()V

    return-void
.end method

.method public onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 1

    .line 3496
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3497
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    :cond_0
    return-void
.end method

.method public onRecordError(II)V
    .locals 2

    .line 3429
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ERROR:MediaRecorder ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 3430
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 3433
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    monitor-enter p1

    .line 3434
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, p2

    .line 3437
    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 3439
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_RECORDING_ERROR:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array p2, p2, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 3437
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public onRecordFinished(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 3

    .line 3451
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke result:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3452
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "invoke onRecordFinished"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3453
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    const/4 p1, 0x4

    if-eq v0, p1, :cond_2

    goto :goto_0

    .line 3473
    :cond_2
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->start()V

    .line 3474
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p2, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_RECORDING_ERROR:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v0, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3455
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->onVideoRecordingDone()V

    .line 3457
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStopRecording()V

    .line 3459
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->start()V

    .line 3462
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestStoreVideo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    goto :goto_0

    .line 3468
    :cond_4
    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    new-array p1, v2, [Ljava/lang/Object;

    invoke-static {p2, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 3469
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 3481
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmRecordDuration(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/Optional;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmRecordDuration(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->isPresent()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 3483
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 3484
    invoke-static {p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentRecordingStopOperation(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;

    move-result-object p2

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmRecordDuration(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/Optional;

    move-result-object p0

    .line 3485
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->intValue()I

    move-result p0

    .line 3483
    invoke-virtual {p1, p2, p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendRecordingEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$StopOperation;I)V

    :cond_5
    return-void
.end method

.method public onRecordProgress(J)V
    .locals 2

    .line 3445
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke progressMillis:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3446
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    long-to-int p1, p1

    int-to-long p1, p1

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mupdateRecordingProgress(Lcom/sonymobile/cinemapro/controller/StateMachine;J)V

    return-void
.end method

.method public onRecordingStarted(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 3380
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmLastVideoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mupdateDateTaken(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$RequestBuilder;)V

    .line 3382
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendStaticEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3385
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public onStartRecordingFailed()V
    .locals 2

    .line 3405
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3406
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$2;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTakePictureDone(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
    .locals 1

    .line 3491
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_TAKE_PICTURE_DONE:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    return-void
.end method

.method public onWbStatusChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V
    .locals 1

    .line 3526
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3527
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onWbCustomStateChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V

    :cond_0
    return-void
.end method

.method public onZoomRatioChanged(F)V
    .locals 1

    .line 3533
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3534
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onZoomChanged(F)V

    :cond_0
    return-void
.end method
