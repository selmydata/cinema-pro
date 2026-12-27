package com.sonymobile.cinemapro.device.state;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateFinalize extends DeviceState {
    DeviceStateFinalize() {
        super("StateFinalize");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        deviceStateContext.clearSurfaceInfo();
        deviceStateContext.stopDeferredSurfaceTimeout();
        deviceStateContext.clearCaptureSessionInfo();
        deviceStateContext.quitDeviceThread();
        deviceStateContext.getCameraDeviceHandlerCallback().onClosed(deviceStateContext.getCameraInfo().getSessionId());
    }
}
