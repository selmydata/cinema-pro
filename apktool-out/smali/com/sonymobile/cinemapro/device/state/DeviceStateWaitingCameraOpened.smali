.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateWaitingCameraOpened.java"


# instance fields
.field private mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V
    .locals 1

    .line 32
    const-string v0, "StateWaitingCameraOpened"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 34
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    return-void
.end method


# virtual methods
.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 42
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCameraOpened(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 5

    .line 50
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p2

    .line 51
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 52
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    .line 55
    new-instance v2, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    invoke-direct {v2, v0, v1}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    new-instance v3, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object v4, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->POWER_ON:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {v3, v4}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    .line 56
    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object v2

    .line 57
    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 58
    new-instance v2, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;

    invoke-direct {v2, v0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;

    filled-new-array {v1}, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;-><init>([Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 59
    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 63
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 66
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 70
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 118
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 119
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 121
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    .line 122
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 121
    invoke-interface {v1, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onError(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;I)V

    .line 123
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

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
