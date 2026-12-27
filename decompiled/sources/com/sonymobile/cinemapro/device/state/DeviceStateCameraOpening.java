package com.sonymobile.cinemapro.device.state;

import android.content.Context;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.status.EachCameraStatusPublisher;
import com.sonymobile.cinemapro.status.GlobalCameraStatusPublisher;
import com.sonymobile.cinemapro.status.eachcamera.DeviceStatus;
import com.sonymobile.cinemapro.status.global.BuiltInCameraIds;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateCameraOpening extends DeviceState {
    private final boolean mIsUseDeferredSurface;
    private CameraDeviceHandler.PreviewSessionRequest mPreviewRequest;
    private RecordingProfile mRecordingProfile;

    DeviceStateCameraOpening(CameraDeviceHandler.PreviewSessionRequest previewSessionRequest, RecordingProfile recordingProfile, boolean z) {
        super("StateCameraOpening");
        this.mPreviewRequest = previewSessionRequest;
        this.mRecordingProfile = recordingProfile;
        this.mIsUseDeferredSurface = z;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
        if (deviceStateContext.getSurfaceInfo().setPreviewSurface(cameraSessionId, (Surface) objArr[1])) {
            setNextState(new DeviceStateWaitingCameraOpened(this.mPreviewRequest, this.mRecordingProfile));
        } else if (CamLog.DEBUG) {
            CamLog.m77d("not set surface. id=" + cameraSessionId.toString());
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpened(DeviceStateContext deviceStateContext, Object... objArr) {
        PerfLog.HANDLE_CAMERA_OPENED.begin();
        Context applicationContext = deviceStateContext.getApplicationContext();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        new EachCameraStatusPublisher(applicationContext, cameraId).put(new DeviceStatus(DeviceStatus.Value.POWER_ON)).publish();
        new GlobalCameraStatusPublisher(applicationContext).put(new BuiltInCameraIds(cameraId)).publish();
        deviceStateContext.getCameraDeviceHandlerCallback().onOpened(sessionId);
        createVideoPreviewSession(deviceStateContext, this.mPreviewRequest, this.mRecordingProfile);
        if (this.mIsUseDeferredSurface) {
            setNextState(new DeviceStateWaitingSessionConfiguring());
        } else {
            DeviceStateContext.SurfaceInfo surfaceInfo = deviceStateContext.getSurfaceInfo();
            if (surfaceInfo != null && surfaceInfo.getPreviewSurface().isValid()) {
                setNextState(new DeviceStateWaitingSessionConfigured());
            } else {
                handleError(deviceStateContext, "Not set surface.", -1);
            }
        }
        PerfLog.HANDLE_CAMERA_OPENED.end();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateError((String) objArr[0], ((Integer) objArr[1]).intValue()));
    }
}
