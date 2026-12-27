package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraAccessException;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.util.CameraExtensionServiceUtil;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateInitialize extends DeviceState {
    DeviceStateInitialize() {
        super("StateInitialize");
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpen(DeviceStateContext deviceStateContext, Object... objArr) {
        PerfLog.HANDLE_CAMERA_OPEN.begin();
        CameraDeviceHandler.PreviewSessionRequest previewSessionRequest = (CameraDeviceHandler.PreviewSessionRequest) objArr[0];
        RecordingProfile recordingProfile = (RecordingProfile) objArr[1];
        boolean zBooleanValue = ((Boolean) objArr[2]).booleanValue();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        DeviceStateContext.CameraStateCallback cameraStateCallback = deviceStateContext.getCameraStateCallback();
        CameraExtensionServiceUtil.getInstance().bindService();
        CamLog.m77d("openCamera Process [IN]");
        PerfLog.OPEN_CAMERA.begin();
        try {
            deviceStateContext.getCameraManager().openCamera(cameraId.getCameraDeviceId(), cameraStateCallback, deviceStateContext.getCameraDeviceStatusThreadHandler());
            PerfLog.OPEN_CAMERA.end();
            deviceStateContext.getCameraDeviceHandlerCallback().onOpening(deviceStateContext.getCameraInfo().getSessionId());
            CamLog.m77d("openCamera Process. [OUT]");
            setNextState(new DeviceStateCameraOpening(previewSessionRequest, recordingProfile, zBooleanValue));
            PerfLog.HANDLE_CAMERA_OPEN.end();
        } catch (CameraAccessException | IllegalArgumentException e) {
            CamLog.m78e("OpenCameraTask() : Failed by CameraAccessException", e);
            sendNotifyOtherError(deviceStateContext, deviceStateContext.getCameraInfo().getSessionId(), CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            setNextState(new DeviceStateError("Failed by CameraAccessException.", CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN.ordinal()));
        } catch (SecurityException e2) {
            CamLog.m78e("OpenCameraTask() : Failed by SecurityException", e2);
            sendNotifyOtherError(deviceStateContext, deviceStateContext.getCameraInfo().getSessionId(), CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            setNextState(new DeviceStateError("Failed by CameraAccessException.", CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN.ordinal()));
        }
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
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        String str = (String) objArr[0];
        int iIntValue = ((Integer) objArr[1]).intValue();
        deviceStateContext.getCameraDeviceHandlerCallback().onError(deviceStateContext.getCameraInfo().getSessionId(), iIntValue);
        setNextState(new DeviceStateError(str, iIntValue));
    }
}
