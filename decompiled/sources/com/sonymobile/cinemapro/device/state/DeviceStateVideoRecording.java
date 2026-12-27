package com.sonymobile.cinemapro.device.state;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.status.EachCameraStatusPublisher;
import com.sonymobile.cinemapro.status.eachcamera.DeviceStatus;
import com.sonymobile.cinemapro.status.eachcamera.PreviewMaxFps;
import com.sonymobile.cinemapro.status.eachcamera.PreviewResolution;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateVideoRecording extends DeviceStateVideoBase {
    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTrackingLost(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase
    protected boolean isRecording() {
        return true;
    }

    DeviceStateVideoRecording() {
        super("StateVideoRecording");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        CameraDeviceHandler.CameraSessionInfo openCloseStatusInfo = CameraDeviceHandler.CameraSessionInfo.getOpenCloseStatusInfo(deviceStateContext.getCameraInfo().getSessionId());
        if (openCloseStatusInfo == null) {
            if (CamLog.DEBUG) {
                CamLog.m79e("getOpenCloseStatusInfo is null.");
                return;
            }
            return;
        }
        CameraParameters parameters = openCloseStatusInfo.getParameters();
        if (parameters == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Camera is not available.");
                return;
            }
            return;
        }
        new EachCameraStatusPublisher(deviceStateContext.getApplicationContext(), parameters.getCameraId()).put(new PreviewResolution(parameters.getPreviewSize())).put(new PreviewMaxFps(PlatformCapability.getMaxPreviewFps(parameters.getCameraId()))).put(new DeviceStatus(DeviceStatus.Value.VIDEO_RECORDING)).publish();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateVideoStopRecording(false, true));
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        startObjectTracking(deviceStateContext, objArr);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        stopObjectTracking(deviceStateContext, objArr);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFaceDetection(DeviceStateContext deviceStateContext, Object... objArr) {
        if (deviceStateContext.removeFaceDetectionResultChecker() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("FaceDetection is already stopped.");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleChangeSelectedFace(DeviceStateContext deviceStateContext, Object... objArr) {
        changeSelectedFace(deviceStateContext, objArr);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopAudioRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        stopAudioRecording(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateVideoStopRecording(((Boolean) objArr[0]).booleanValue()));
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
        repeatingRequestForRecording(deviceStateContext, false);
    }
}
