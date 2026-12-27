package com.sonymobile.cinemapro.device.state;

import android.content.Context;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.status.EachCameraStatusPublisher;
import com.sonymobile.cinemapro.status.GlobalCameraStatusPublisher;
import com.sonymobile.cinemapro.status.eachcamera.DeviceStatus;
import com.sonymobile.cinemapro.status.global.BuiltInCameraIds;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateWaitingCameraOpened extends DeviceState {
    private CameraDeviceHandler.PreviewSessionRequest mPreviewRequest;
    private RecordingProfile mRecordingProfile;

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

    DeviceStateWaitingCameraOpened(CameraDeviceHandler.PreviewSessionRequest previewSessionRequest, RecordingProfile recordingProfile) {
        super("StateWaitingCameraOpened");
        this.mPreviewRequest = previewSessionRequest;
        this.mRecordingProfile = recordingProfile;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpened(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        Context applicationContext = deviceStateContext.getApplicationContext();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        new EachCameraStatusPublisher(applicationContext, cameraId).put(new DeviceStatus(DeviceStatus.Value.POWER_ON)).publish();
        new GlobalCameraStatusPublisher(applicationContext).put(new BuiltInCameraIds(cameraId)).publish();
        deviceStateContext.getCameraDeviceHandlerCallback().onOpened(sessionId);
        createVideoPreviewSession(deviceStateContext, this.mPreviewRequest, this.mRecordingProfile);
        setNextState(new DeviceStateWaitingSessionConfigured());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        String str = (String) objArr[0];
        int iIntValue = ((Integer) objArr[1]).intValue();
        deviceStateContext.getCameraDeviceHandlerCallback().onError(deviceStateContext.getCameraInfo().getSessionId(), iIntValue);
        setNextState(new DeviceStateError(str, iIntValue));
    }
}
