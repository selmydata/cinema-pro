package com.sonymobile.cinemapro.device.state;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateError extends DeviceState {
    private int mErrorCode;
    private String mMessage;

    DeviceStateError(String str, int i) {
        super("StateError");
        this.mMessage = str;
        this.mErrorCode = i;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        CamLog.m79e("Error occurred.");
        CamLog.m79e("Error Message :" + this.mMessage + " Error Code :" + this.mErrorCode);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        if (CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN.ordinal() == this.mErrorCode) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera device is not opened.");
            }
            deviceStateContext.getCameraStateCallback().onClosed(null);
            return;
        }
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalize(DeviceStateContext deviceStateContext, Object... objArr) {
        if (((CameraDeviceHandler.CameraSessionId) objArr[0]) == deviceStateContext.getCameraInfo().getSessionId()) {
            setNextState(new DeviceStateFinalize());
        }
    }
}
