.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateWaitingDeferredSessionConfigured.java"


# instance fields
.field protected mIsStartRequested:Z

.field private mIsStopRequested:Z

.field protected mSavingPrepareRecordingObjects:[Ljava/lang/Object;

.field private mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

.field private mSavingStopPreviewObject:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 36
    const-string v0, "StateWaitingDeferredSessionConfigured"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 26
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    .line 27
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingStopPreviewObject:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 28
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStopRequested:Z

    .line 29
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    .line 30
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStartRequested:Z

    return-void
.end method


# virtual methods
.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 45
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCaptureSessionConfigured(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 7

    const/4 v0, 0x0

    .line 77
    aget-object p2, p2, v0

    check-cast p2, Landroid/hardware/camera2/CameraCaptureSession;

    .line 78
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    if-nez p2, :cond_0

    .line 80
    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CONFIGURE_FAILED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 82
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CONFIGURE_FAILED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    .line 83
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ordinal()I

    move-result p2

    const-string v0, "Failed to create capture session."

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    .line 82
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    .line 87
    :cond_0
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->createCaptureRequestDumper(Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 88
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v1

    iput-object p2, v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 90
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    if-eqz v1, :cond_2

    .line 91
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "recreate session. request="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 92
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    .line 91
    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 94
    :cond_1
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    const/4 p1, 0x0

    .line 96
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 97
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    return-void

    .line 102
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 103
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p1

    invoke-interface {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onConfigured(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 105
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    iget-boolean v4, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStartRequested:Z

    iget-object v5, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingStopPreviewObject:Ljava/lang/Object;

    iget-boolean v6, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStopRequested:Z

    const/4 v2, 0x1

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;-><init>(Z[Ljava/lang/Object;ZLjava/lang/Object;Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    :cond_3
    const/4 p2, -0x1

    .line 109
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string v0, "Failed to open camera."

    filled-new-array {v0, p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public varargs handleCreateSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x0

    .line 68
    aget-object p1, p2, p1

    check-cast p1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    const/4 p1, 0x1

    .line 69
    aget-object p1, p2, p1

    check-cast p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p1, 0x0

    .line 159
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x1

    .line 160
    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 161
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p0, 0x0

    .line 53
    aget-object p0, p2, p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x1

    .line 54
    aget-object p2, p2, v0

    check-cast p2, Landroid/view/Surface;

    .line 57
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 58
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "not set surface. id="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 169
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    return-void
.end method

.method public varargs handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x1

    .line 177
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStartRequested:Z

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

    const/4 p1, 0x1

    .line 126
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mIsStopRequested:Z

    const/4 p1, 0x0

    .line 127
    aget-object p1, p2, p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;->mSavingStopPreviewObject:Ljava/lang/Object;

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method
