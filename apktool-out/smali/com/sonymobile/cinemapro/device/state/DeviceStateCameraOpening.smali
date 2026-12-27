.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateCameraOpening.java"


# instance fields
.field private final mIsUseDeferredSurface:Z

.field private mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Z)V
    .locals 1

    .line 41
    const-string v0, "StateCameraOpening"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    .line 42
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 43
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    .line 44
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mIsUseDeferredSurface:Z

    return-void
.end method


# virtual methods
.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 52
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCameraOpened(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 5

    .line 76
    sget-object p2, Lcom/sonymobile/cinemapro/common/util/PerfLog;->HANDLE_CAMERA_OPENED:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 77
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    .line 78
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 79
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    .line 82
    new-instance v2, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    invoke-direct {v2, p2, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    new-instance v3, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object v4, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->POWER_ON:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {v3, v4}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    .line 83
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object v2

    .line 84
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 85
    new-instance v2, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;

    invoke-direct {v2, p2}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;-><init>(Landroid/content/Context;)V

    new-instance p2, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;-><init>([Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 86
    invoke-virtual {v2, p2}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p2

    .line 87
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 90
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p2

    invoke-interface {p2, v1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 93
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 95
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mIsUseDeferredSurface:Z

    if-eqz p2, :cond_0

    .line 96
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfiguring;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 98
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 99
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/Surface;->isValid()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 102
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    :cond_1
    const/4 p2, -0x1

    .line 106
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "Not set surface."

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    .line 109
    :goto_0
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->HANDLE_CAMERA_OPENED:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p1, 0x0

    .line 117
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x1

    .line 118
    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 119
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 60
    aget-object v0, p2, v0

    check-cast v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v1, 0x1

    .line 61
    aget-object p2, p2, v1

    check-cast p2, Landroid/view/Surface;

    .line 63
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 65
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-direct {p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 67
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
