package com.sonymobile.cinemapro.device.state;

import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateNone extends DeviceState {
    public DeviceStateNone() {
        super("StateNone");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleInitialize(DeviceStateContext deviceStateContext, Object... objArr) {
        PerfLog.HANDLE_INITIALIZE.begin();
        deviceStateContext.createCameraInfo((CameraDeviceHandler.CameraSessionId) objArr[0], (CameraInfo.CameraId) objArr[1]);
        boolean zBooleanValue = ((Boolean) objArr[2]).booleanValue();
        deviceStateContext.setCallback((IDeviceStateMachineCallback) objArr[3]);
        if (zBooleanValue) {
            setNextState(new DeviceStatePendingCameraOpen());
        } else {
            setNextState(new DeviceStateInitialize());
        }
        PerfLog.HANDLE_INITIALIZE.end();
    }
}
