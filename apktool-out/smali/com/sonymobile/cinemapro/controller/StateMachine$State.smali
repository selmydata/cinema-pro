.class Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.super Ljava/lang/Object;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "State"
.end annotation


# instance fields
.field protected mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 934
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 935
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method private onCaptureCompleted(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 2

    .line 1041
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$State;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private onCaptureFailed(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
    .locals 2

    .line 1050
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$State$2;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State$2;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$State;Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 0

    return-void
.end method

.method public exit()V
    .locals 0

    return-void
.end method

.method public getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;
    .locals 0

    .line 956
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-object p0
.end method

.method public varargs handleClearFocus([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleDialogClosed([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleFinalize([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleInitialize([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnCameraActivated([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnCameraDeviceClosed([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnCameraDeviceOpened([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnEvfFinalized([Ljava/lang/Object;)V
    .locals 0

    .line 1148
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopPreview()V

    return-void
.end method

.method public varargs handleOnEvfPrepared([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingLow([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnHeatedOverCoolingUltraLow([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnHeatedOverCritical([Ljava/lang/Object;)V
    .locals 4

    const/4 v0, 0x0

    .line 1000
    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 1002
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v0, p1, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V

    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {v1, v2, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1004
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    return-void
.end method

.method public varargs handleOnHeatedOverNormal([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnHeatedOverWarning([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnHeatedOverWarningExtra([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnReachBatteryLevelChanged([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnReachBatteryLimit([Ljava/lang/Object;)V
    .locals 4

    .line 1123
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1124
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    return-void
.end method

.method public varargs handleOnReachBatteryLow([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnRecordingError([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnRecordingStarted([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnStorageReadyStateChanged([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnStoreCompleted([Ljava/lang/Object;)V
    .locals 0

    .line 1067
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmIsSavingServiceRunning(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1068
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstopSavingService(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    :cond_0
    return-void
.end method

.method public varargs handleOnStoreRequested([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnTakePictureDone([Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x0

    .line 1018
    aget-object v0, p1, v0

    check-cast v0, Landroid/graphics/Bitmap;

    const/4 v1, 0x1

    .line 1019
    aget-object p1, p1, v1

    check-cast p1, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;

    .line 1021
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmGrabState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;)V

    .line 1022
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;->getCaptureCallback()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;

    move-result-object v1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    .line 1025
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->onCaptureFailed(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    return-void

    .line 1028
    :cond_0
    invoke-direct {p0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->onCaptureCompleted(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V

    .line 1032
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mcreatePhotoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;

    move-result-object p1

    .line 1034
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke id:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1035
    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;->getRequestId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 1034
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1037
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestStorePicture(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$PhotoSavingRequestBuilder;)V

    return-void
.end method

.method public varargs handleOnVideoRecordingDone([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handlePrepareWbCustom([Ljava/lang/Object;)V
    .locals 0

    .line 1159
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setSpotAe(Z)V

    return-void
.end method

.method public varargs handleProjectLoadTimeout([Ljava/lang/Object;)V
    .locals 2

    .line 1152
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance p1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1, v1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFatal;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZZLcom/sonymobile/cinemapro/controller/StateMachine$StateFatal-IA;)V

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleResume([Ljava/lang/Object;)V
    .locals 1

    .line 966
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraDisabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 967
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_USE_OF_CAMERA_RESTRICTED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public varargs handleResumeTimeout([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleSetTouchedPosition([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStartHistogramMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1197
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->startHistogramMonitoring()V

    return-void
.end method

.method public varargs handleStartPoseRotationMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1183
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->startPoseRotationMonitoring()V

    return-void
.end method

.method public varargs handleStartRecording([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStartWbCustomTrigger([Ljava/lang/Object;)V
    .locals 1

    .line 1167
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 1168
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->startWbCustomTrigger()V

    return-void
.end method

.method public varargs handleStartZoomMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1211
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->startZoomMonitoring()V

    return-void
.end method

.method public varargs handleStopHistogramMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1204
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopHistogramMonitoring()V

    return-void
.end method

.method public varargs handleStopPoseRotationMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1190
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopPoseRotationMonitoring()V

    return-void
.end method

.method public varargs handleStopRecording([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopWbCustomTrigger([Ljava/lang/Object;)V
    .locals 0

    .line 1175
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopWbCustomTrigger()V

    .line 1176
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setSpotAe(Z)V

    return-void
.end method

.method public varargs handleStopZoomMonitoring([Ljava/lang/Object;)V
    .locals 0

    .line 1218
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopZoomMonitoring()V

    return-void
.end method

.method public varargs handleStorageError([Ljava/lang/Object;)V
    .locals 3

    const/4 v0, 0x0

    .line 1081
    aget-object v1, p1, v0

    check-cast v1, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const/4 v2, 0x1

    .line 1082
    aget-object p1, p1, v2

    check-cast p1, Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;

    .line 1083
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, v1, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStorageErrorDetected(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Lcom/sonyericsson/cameracommon/storage/Storage$StorageState;Z)V

    return-void
.end method

.method public varargs handleStorageMounted([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleSwitchCamera([Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    .line 948
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-nez p0, :cond_0

    .line 949
    sget-object p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 951
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
