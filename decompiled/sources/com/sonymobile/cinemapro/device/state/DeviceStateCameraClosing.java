package com.sonymobile.cinemapro.device.state;

import com.sonymobile.cinemapro.device.CameraDeviceHandler;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateCameraClosing extends DeviceState {
    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopRecording(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    DeviceStateCameraClosing() {
        super("StateCameraClosing");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        deviceStateContext.clearResultCheckersForCameraClose();
        deviceStateContext.clearCaptureResultHolder();
        closeCamera(deviceStateContext);
        deviceStateContext.getCameraDeviceHandlerCallback().onClosed(sessionId);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalize(DeviceStateContext deviceStateContext, Object... objArr) {
        if (((CameraDeviceHandler.CameraSessionId) objArr[0]) == deviceStateContext.getCameraInfo().getSessionId()) {
            setNextState(new DeviceStateFinalize());
        }
    }
}
