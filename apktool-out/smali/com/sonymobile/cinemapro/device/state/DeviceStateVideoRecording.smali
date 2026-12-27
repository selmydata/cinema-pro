.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;
.super Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;
.source "DeviceStateVideoRecording.java"


# direct methods
.method constructor <init>()V
    .locals 1

    .line 26
    const-string v0, "StateVideoRecording"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 2

    .line 35
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getOpenCloseStatusInfo(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;

    move-result-object p0

    if-nez p0, :cond_1

    .line 38
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "getOpenCloseStatusInfo is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 42
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionInfo;->getParameters()Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p0

    if-nez p0, :cond_3

    .line 45
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

    const-string p0, "Camera is not available."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_2
    return-void

    .line 50
    :cond_3
    new-instance v0, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    new-instance p1, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;

    .line 51
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewSize()Landroid/graphics/Rect;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p1

    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;

    .line 52
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxPreviewFps(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p0

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;-><init>(I)V

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p0

    new-instance p1, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->VIDEO_RECORDING:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {p1, v0}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    .line 53
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p0

    .line 54
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    return-void
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    .line 62
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-direct {p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;-><init>(ZZ)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 142
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->changeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnObjectTrackingLost(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 70
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->startObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 150
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->stopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 102
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFaceDetectionResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 103
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "FaceDetection is already stopped."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 94
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->stopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x0

    .line 166
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 167
    new-instance p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;

    invoke-direct {p2, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;-><init>(Z)V

    invoke-virtual {p0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p2, 0x0

    .line 177
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;->repeatingRequestForRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V

    return-void
.end method

.method protected isRecording()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
