package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraAccessException;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.util.CameraExtensionServiceUtil;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStatePendingCameraOpen extends DeviceState {
    private boolean mIsUseDeferredSurface;
    private CameraDeviceHandler.PreviewSessionRequest mPreviewRequest;
    private RecordingProfile mRecordingProfile;

    DeviceStatePendingCameraOpen() {
        super("StatePendingCameraOpen");
        this.mPreviewRequest = null;
        this.mRecordingProfile = null;
        this.mIsUseDeferredSurface = false;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpen(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mPreviewRequest = (CameraDeviceHandler.PreviewSessionRequest) objArr[0];
        this.mRecordingProfile = (RecordingProfile) objArr[1];
        this.mIsUseDeferredSurface = ((Boolean) objArr[2]).booleanValue();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        deviceStateContext.getCameraStateCallback().onClosed(null);
        setNextState(new DeviceStateFinalize());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalize(DeviceStateContext deviceStateContext, Object... objArr) {
        deviceStateContext.getDeviceHandler();
        CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
        if (deviceStateContext.getCameraInfo().getSessionId() == cameraSessionId) {
            CamLog.m77d("current session is closed.");
            setNextState(new DeviceStateFinalize());
            return;
        }
        DeviceStateContext.CameraStateCallback cameraStateCallback = deviceStateContext.getCameraStateCallback();
        CameraExtensionServiceUtil.getInstance().bindService();
        CamLog.m77d("openCamera Process [IN]");
        try {
            deviceStateContext.getCameraManager().openCamera(deviceStateContext.getCameraInfo().getCameraId().getCameraDeviceId(), cameraStateCallback, deviceStateContext.getCameraDeviceStatusThreadHandler());
            deviceStateContext.getCameraDeviceHandlerCallback().onOpening(cameraSessionId);
            CamLog.m77d("openCamera Process. [OUT]");
            Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
            if (previewSurface != null && previewSurface.isValid()) {
                setNextState(new DeviceStateWaitingCameraOpened(this.mPreviewRequest, this.mRecordingProfile));
            } else {
                setNextState(new DeviceStateCameraOpening(this.mPreviewRequest, this.mRecordingProfile, this.mIsUseDeferredSurface));
            }
        } catch (CameraAccessException | IllegalArgumentException e) {
            CamLog.m78e("Failed by CameraAccessException", e);
            sendNotifyOtherError(deviceStateContext, cameraSessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            setNextState(new DeviceStateError("Failed by CameraAccessException.", CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN.ordinal()));
        } catch (SecurityException e2) {
            CamLog.m78e("Failed by SecurityException", e2);
            sendNotifyOtherError(deviceStateContext, cameraSessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            setNextState(new DeviceStateError("Failed by CameraAccessException.", CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN.ordinal()));
        }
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
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        String str = (String) objArr[0];
        int iIntValue = ((Integer) objArr[1]).intValue();
        deviceStateContext.getCameraDeviceHandlerCallback().onError(deviceStateContext.getCameraInfo().getSessionId(), iIntValue);
        setNextState(new DeviceStateError(str, iIntValue));
    }
}
