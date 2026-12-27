.class public interface abstract Lcom/sonymobile/cinemapro/device/state/IDeviceState;
.super Ljava/lang/Object;
.source "IDeviceState.java"


# virtual methods
.method public abstract entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
.end method

.method public abstract exit(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
.end method

.method public varargs abstract handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleCameraOpen(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleCameraOpened(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleCaptureSessionConfigured(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleCaptureSessionReady(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleChangeZoomRatio(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleCreateSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleFinalize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleFinalizePreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleInitialize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleOnCaptureStarted(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleOnObjectTrackingLost(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleOnRecordingDone(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleOnRecordingStopped(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStartWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleStopWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method

.method public varargs abstract handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
.end method
