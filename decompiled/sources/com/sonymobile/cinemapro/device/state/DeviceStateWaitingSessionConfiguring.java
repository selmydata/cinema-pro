package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraCaptureSession;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateWaitingSessionConfiguring extends DeviceState {
    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartPreview(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFaceDetection(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    DeviceStateWaitingSessionConfiguring() {
        super("StateWaitingSessionConfiguring");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
        if (deviceStateContext.getSurfaceInfo().setPreviewSurface(cameraSessionId, (Surface) objArr[1])) {
            setNextState(new DeviceStateWaitingDeferredSessionConfigured());
        } else if (CamLog.DEBUG) {
            CamLog.m77d("not set surface. id=" + cameraSessionId.toString());
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCaptureSessionConfigured(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraCaptureSession cameraCaptureSession = (CameraCaptureSession) objArr[0];
        if (cameraCaptureSession == null) {
            sendNotifyOtherError(deviceStateContext, deviceStateContext.getCameraInfo().getSessionId(), CameraDeviceHandler.ErrorCode.ERROR_ON_CONFIGURE_FAILED);
            setNextState(new DeviceStateError("Failed to create capture session.", CameraDeviceHandler.ErrorCode.ERROR_ON_CONFIGURE_FAILED.ordinal()));
        } else {
            deviceStateContext.createCaptureRequestDumper(cameraCaptureSession);
            deviceStateContext.getCaptureSessionInfo().captureSession = cameraCaptureSession;
            deviceStateContext.getCameraDeviceHandlerCallback().onConfigured(deviceStateContext.getCameraInfo().getSessionId(), cameraCaptureSession);
            setNextState(new DeviceStateWaitingEvfPrepared(true));
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        String str = (String) objArr[0];
        int iIntValue = ((Integer) objArr[1]).intValue();
        deviceStateContext.getCameraDeviceHandlerCallback().onError(deviceStateContext.getCameraInfo().getSessionId(), iIntValue);
        setNextState(new DeviceStateError(str, iIntValue));
    }
}
