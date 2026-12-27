package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraCaptureSession;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.recorder.RecordingProfile;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateWaitingDeferredSessionConfigured extends DeviceState {
    protected boolean mIsStartRequested;
    private boolean mIsStopRequested;
    protected Object[] mSavingPrepareRecordingObjects;
    private CameraDeviceHandler.PreviewSessionRequest mSavingPreviewSessionRequest;
    private RecordingProfile mSavingRecordingProfile;
    private Object mSavingStopPreviewObject;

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
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    DeviceStateWaitingDeferredSessionConfigured() {
        super("StateWaitingDeferredSessionConfigured");
        this.mSavingPreviewSessionRequest = null;
        this.mSavingRecordingProfile = null;
        this.mSavingStopPreviewObject = null;
        this.mIsStopRequested = false;
        this.mSavingPrepareRecordingObjects = null;
        this.mIsStartRequested = false;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
        if (deviceStateContext.getSurfaceInfo().setPreviewSurface(cameraSessionId, (Surface) objArr[1]) || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("not set surface. id=" + cameraSessionId.toString());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCreateSession(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mSavingPreviewSessionRequest = (CameraDeviceHandler.PreviewSessionRequest) objArr[0];
        this.mSavingRecordingProfile = (RecordingProfile) objArr[1];
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCaptureSessionConfigured(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraCaptureSession cameraCaptureSession = (CameraCaptureSession) objArr[0];
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        if (cameraCaptureSession == null) {
            sendNotifyOtherError(deviceStateContext, sessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CONFIGURE_FAILED);
            setNextState(new DeviceStateError("Failed to create capture session.", CameraDeviceHandler.ErrorCode.ERROR_ON_CONFIGURE_FAILED.ordinal()));
            return;
        }
        deviceStateContext.createCaptureRequestDumper(cameraCaptureSession);
        deviceStateContext.getCaptureSessionInfo().captureSession = cameraCaptureSession;
        if (this.mSavingPreviewSessionRequest != null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("recreate session. request=" + this.mSavingPreviewSessionRequest.toString());
            }
            createVideoPreviewSession(deviceStateContext, this.mSavingPreviewSessionRequest, this.mSavingRecordingProfile);
            this.mSavingPreviewSessionRequest = null;
            this.mSavingRecordingProfile = null;
            return;
        }
        if (deviceStateContext.getSurfaceInfo() != null) {
            deviceStateContext.getCameraDeviceHandlerCallback().onConfigured(sessionId, cameraCaptureSession);
            setNextState(new DeviceStateVideoPreview(true, this.mSavingPrepareRecordingObjects, this.mIsStartRequested, this.mSavingStopPreviewObject, this.mIsStopRequested));
        } else {
            handleError(deviceStateContext, "Failed to open camera.", -1);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mIsStopRequested = true;
        this.mSavingStopPreviewObject = objArr[0];
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateError((String) objArr[0], ((Integer) objArr[1]).intValue()));
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handlePrepareRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mSavingPrepareRecordingObjects = objArr;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mIsStartRequested = true;
    }
}
