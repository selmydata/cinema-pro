.class public Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStatePendingCameraOpen.java"


# instance fields
.field private mIsUseDeferredSurface:Z

.field private mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 29
    const-string v0, "StatePendingCameraOpen"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 22
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mIsUseDeferredSurface:Z

    return-void
.end method


# virtual methods
.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 48
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;->onClosed(Landroid/hardware/camera2/CameraDevice;)V

    .line 49
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCameraOpen(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x0

    .line 37
    aget-object p1, p2, p1

    check-cast p1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    const/4 p1, 0x1

    .line 38
    aget-object p1, p2, p1

    check-cast p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    const/4 p1, 0x2

    .line 39
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mIsUseDeferredSurface:Z

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 131
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 132
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 134
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    .line 135
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 134
    invoke-interface {v1, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onError(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;I)V

    .line 136
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p0, 0x0

    .line 117
    aget-object p0, p2, p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v0, 0x1

    .line 118
    aget-object p2, p2, v0

    check-cast p2, Landroid/view/Surface;

    .line 121
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1, p0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 122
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

.method public varargs handleFinalize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 5

    .line 57
    const-string v0, "Failed by CameraAccessException."

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    const/4 v1, 0x0

    .line 58
    aget-object p2, p2, v1

    check-cast p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 60
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    if-ne v1, p2, :cond_0

    .line 61
    const-string p1, "current session is closed."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 62
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    .line 68
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    move-result-object v1

    .line 69
    invoke-static {}, Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;->getInstance()Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;->bindService()V

    .line 71
    const-string v2, "openCamera Process [IN]"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 73
    :try_start_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraManager()Landroid/hardware/camera2/CameraManager;

    move-result-object v2

    .line 74
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->getCameraDeviceId()Ljava/lang/String;

    move-result-object v3

    .line 76
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceStatusThreadHandler()Landroid/os/Handler;

    move-result-object v4

    .line 73
    invoke-virtual {v2, v3, v1, v4}, Landroid/hardware/camera2/CameraManager;->openCamera(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;Landroid/os/Handler;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 95
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onOpening(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 97
    const-string p2, "openCamera Process. [OUT]"

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 100
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 101
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 104
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-direct {p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingCameraOpened;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 107
    :cond_1
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mPreviewRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->mIsUseDeferredSurface:Z

    invoke-direct {p1, p2, v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraOpening;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    :goto_0
    return-void

    :catch_0
    move-exception v1

    .line 87
    const-string v2, "Failed by CameraAccessException"

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 88
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, p2, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 90
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    .line 91
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ordinal()I

    move-result p2

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    .line 90
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    :catch_1
    move-exception v1

    .line 79
    const-string v2, "Failed by SecurityException"

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 80
    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, p2, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 82
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    .line 83
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ordinal()I

    move-result p2

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    .line 82
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStatePendingCameraOpen;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method
