.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateWaitingSessionConfiguring.java"


# direct methods
.method constructor <init>()V
    .locals 1

    .line 28
    const-string v0, "StateWaitingSessionConfiguring"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 36
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCaptureSessionConfigured(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 62
    aget-object p2, p2, v0

    check-cast p2, Landroid/hardware/camera2/CameraCaptureSession;

    if-nez p2, :cond_0

    .line 64
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p2

    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CONFIGURE_FAILED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 66
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CONFIGURE_FAILED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    .line 67
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ordinal()I

    move-result p2

    const-string v0, "Failed to create capture session."

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    .line 66
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    .line 71
    :cond_0
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->createCaptureRequestDumper(Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 72
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v0

    iput-object p2, v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 74
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    .line 75
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    invoke-interface {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onConfigured(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 77
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;-><init>(Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 125
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 126
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 128
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    .line 129
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 128
    invoke-interface {v1, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onError(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;I)V

    .line 130
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 44
    aget-object v0, p2, v0

    check-cast v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v1, 0x1

    .line 46
    aget-object p2, p2, v1

    check-cast p2, Landroid/view/Surface;

    .line 49
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 51
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 53
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "not set surface. id="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public varargs handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method
