.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateWaitingEvfPrepared.java"


# static fields
.field private static final WAITING_TIMEOUT:I = 0x1b58


# instance fields
.field private mIsAlreadySessionConfigured:Z


# direct methods
.method constructor <init>(Z)V
    .locals 1

    .line 29
    const-string v0, "StateWaitingEvfPrepared"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    .line 30
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->mIsAlreadySessionConfigured:Z

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    const/16 p0, 0x1b58

    .line 38
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->startDeferredSurfaceTimeout(I)V

    return-void
.end method

.method public exit(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 46
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->stopDeferredSurfaceTimeout()V

    return-void
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 54
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p1, 0x0

    .line 123
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x1

    .line 124
    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 125
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 62
    aget-object v0, p2, v0

    check-cast v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v1, 0x1

    .line 63
    aget-object p2, p2, v1

    check-cast p2, Landroid/view/Surface;

    .line 66
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->mIsAlreadySessionConfigured:Z

    if-eqz p1, :cond_0

    .line 69
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;

    invoke-direct {p1, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;-><init>(Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 71
    :cond_0
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingEvfPrepared;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 74
    :cond_1
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_2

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

    :cond_2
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
