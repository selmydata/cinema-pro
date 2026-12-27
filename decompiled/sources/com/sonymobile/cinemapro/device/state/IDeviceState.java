package com.sonymobile.cinemapro.device.state;

/* JADX INFO: loaded from: classes.dex */
public interface IDeviceState {
    void entry(DeviceStateContext deviceStateContext);

    void exit(DeviceStateContext deviceStateContext);

    void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr);

    void handleCameraOpen(DeviceStateContext deviceStateContext, Object... objArr);

    void handleCameraOpened(DeviceStateContext deviceStateContext, Object... objArr);

    void handleCaptureSessionConfigured(DeviceStateContext deviceStateContext, Object... objArr);

    void handleCaptureSessionReady(DeviceStateContext deviceStateContext, Object... objArr);

    void handleChangeSelectedFace(DeviceStateContext deviceStateContext, Object... objArr);

    void handleChangeZoomRatio(DeviceStateContext deviceStateContext, Object... objArr);

    void handleCreateSession(DeviceStateContext deviceStateContext, Object... objArr);

    void handleError(DeviceStateContext deviceStateContext, Object... objArr);

    void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr);

    void handleFinalize(DeviceStateContext deviceStateContext, Object... objArr);

    void handleFinalizePreview(DeviceStateContext deviceStateContext, Object... objArr);

    void handleInitialize(DeviceStateContext deviceStateContext, Object... objArr);

    void handleOnCaptureStarted(DeviceStateContext deviceStateContext, Object... objArr);

    void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr);

    void handleOnObjectTrackingLost(DeviceStateContext deviceStateContext, Object... objArr);

    void handleOnRecordingDone(DeviceStateContext deviceStateContext, Object... objArr);

    void handleOnRecordingStopped(DeviceStateContext deviceStateContext, Object... objArr);

    void handlePrepareRecording(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartFaceDetection(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartFocus(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartHistogramMonitoring(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartMonitorPoseRotation(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartObjectTracking(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartPreview(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartRecording(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStartWbCustom(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopAudioRecording(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopFaceDetection(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopFocus(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopHistogramMonitoring(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopMonitorPoseRotation(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopObjectTracking(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopRecording(DeviceStateContext deviceStateContext, Object... objArr);

    void handleStopWbCustom(DeviceStateContext deviceStateContext, Object... objArr);

    void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr);
}
