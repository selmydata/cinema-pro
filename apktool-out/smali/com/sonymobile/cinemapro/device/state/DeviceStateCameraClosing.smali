.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateCameraClosing.java"


# direct methods
.method constructor <init>()V
    .locals 1

    .line 17
    const-string v0, "StateCameraClosing"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 1

    .line 25
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    .line 28
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearResultCheckersForCameraClose()V

    .line 29
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureResultHolder()V

    .line 31
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;->closeCamera(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 32
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onClosed(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method public varargs handleFinalize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    aget-object p2, p2, v0

    check-cast p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 42
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    if-ne p2, p1, :cond_0

    .line 43
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateFinalize;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    :cond_0
    return-void
.end method

.method public varargs handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method
