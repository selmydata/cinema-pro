package com.sonymobile.cinemapro.device.state;

import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CaptureRequest;
import android.os.SystemClock;
import android.view.Surface;
import com.sonymobile.camera.device.SomcCaptureRequestKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.device.CaptureRequestHolder;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecorderException;
import com.sonymobile.cinemapro.util.FpsUtil;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class DeviceStateVideoBase extends DeviceState {
    private static boolean mIntelligentActiveFlushRequested = false;

    protected void doCapture(DeviceStateContext deviceStateContext, int i) {
    }

    protected boolean isRecording() {
        return false;
    }

    DeviceStateVideoBase(String str) {
        super(str);
    }

    protected void startObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        int iIntValue = ((Integer) objArr[0]).intValue();
        int iIntValue2 = ((Integer) objArr[1]).intValue();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        deviceStateContext.setObjectTrackingResultChecker();
        Rect rect = get1x1RectOnActiveArrayCoordinate(cameraId, iIntValue, iIntValue2);
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER, 1);
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER_AREA, new int[]{rect.left, rect.top, rect.right, rect.bottom});
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER);
    }

    protected void stopObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        if (!deviceStateContext.removeObjectTrackingResultChecker()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("ObjectTracking is already stopped.");
            }
        } else {
            CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
            captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER, 2);
            setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER);
        }
    }

    protected void changeSelectedFace(DeviceStateContext deviceStateContext, Object... objArr) {
        int iIntValue = ((Integer) objArr[0]).intValue();
        int iIntValue2 = ((Integer) objArr[1]).intValue();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        Rect rect = get1x1RectOnActiveArrayCoordinate(cameraId, iIntValue, iIntValue2);
        int[] iArr = {rect.left, rect.top, rect.right, rect.bottom};
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER, 1);
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER_AREA, iArr);
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, null);
    }

    /* JADX WARN: Code duplicated, block: B:73:0x01ed  */
    /* JADX WARN: Code duplicated, block: B:84:? A[RETURN, SYNTHETIC] */
    protected void repeatingRequestForRecording(DeviceStateContext deviceStateContext, boolean z) {
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(sessionId);
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, FpsUtil.INSTANCE.getConvertedFpsRange(parameters.getPreviewFpsRange(), parameters.getCameraId(), parameters.getVideoSize(), true));
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.SENSOR_FRAME_DURATION, Long.valueOf(FpsUtil.INSTANCE.getConvertedFrameDuration(parameters.getFrameDuration(), true)));
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        CaptureRequest captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(cameraDevice, 3, previewSurface, recordingSurface);
        if (captureRequestCreateCaptureRequest == null) {
            CamLog.m79e("SetRecordingRequestTask : CaptureRequest cannot be created. mCaptureSurface is not null.");
            deviceStateContext.releaseRecorder();
            if (z) {
                setIntelligentActiveTriggerToCancel(deviceStateContext);
                deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
                return;
            }
            return;
        }
        List<CaptureRequest> arrayList = new ArrayList<>();
        CameraCaptureSession cameraCaptureSession = deviceStateContext.getCaptureSessionInfo().captureSession;
        if (cameraCaptureSession == null) {
            CamLog.m77d("CaptureSession is not set. need to create capture session.");
            return;
        }
        if (FpsUtil.INSTANCE.isHighSpeedFps(parameters.getCaptureFps())) {
            if (CamLog.DEBUG) {
                CamLog.m77d(">=120FPS : ([P,V],V,V,V)");
            }
            try {
                arrayList = ((CameraConstrainedHighSpeedCaptureSession) cameraCaptureSession).createHighSpeedRequestList(captureRequestCreateCaptureRequest);
            } catch (CameraAccessException e) {
                CamLog.m78e("SetRecordingRequestTask: Failed to create high speed Request list.", e);
                setIntelligentActiveTriggerToCancel(deviceStateContext);
                deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
                return;
            } catch (IllegalArgumentException e2) {
                if (!previewSurface.isValid()) {
                    CamLog.m85w("SetRepeatingRequestTask : Preview surface is not valid, so the request is refused.");
                } else {
                    throw e2;
                }
            }
        } else {
            CaptureRequest captureRequestCreateCaptureRequest2 = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(cameraDevice, 3, recordingSurface);
            if (captureRequestCreateCaptureRequest2 == null) {
                CamLog.m81i("SetRecordingRequestTask : CaptureRequest cannot be created. mRecordingSurface is not null.");
                setIntelligentActiveTriggerToCancel(deviceStateContext);
                deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
                return;
            } else {
                int iCeil = (int) Math.ceil(((double) parameters.getCaptureFps()) / 30.0d);
                int i = 0;
                while (i < iCeil) {
                    arrayList.add(i == 0 ? captureRequestCreateCaptureRequest : captureRequestCreateCaptureRequest2);
                    i++;
                }
            }
        }
        try {
            if (CamLog.VERBOSE) {
                CamLog.m77d("T1 setRepeatingBurst uptimeMillis:" + SystemClock.uptimeMillis());
            }
            cameraCaptureSession.setRepeatingBurstRequests(arrayList, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback(true, z));
            deviceStateContext.validateParameter(captureRequestHolderCopyCaptureRequestHolder);
            if (CamLog.DEBUG) {
                deviceStateContext.updateCaptureRequestDumper(arrayList.get(0));
            }
        } catch (CameraAccessException e3) {
            if (!deviceStateContext.getDeviceHandler().isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in setRepeatingRequest", e3);
            }
            if (deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in setRepeatingRequest", e3);
            } else if (!previewSurface.isValid()) {
                CamLog.m77d("setRepeatingRequest : mPreviewSurface is invalid.(after performing set repeating request)");
            } else if (!recordingSurface.isValid()) {
                CamLog.m77d("setRepeatingRequest : recordingSurface is invalid.(after performing set repeating request)");
            } else {
                if (e3.getReason() == 3) {
                    CamLog.m77d("Failed in setRepeatingRequest  by CameraAccessException. Reason:" + e3.getReason());
                    if (isRecording()) {
                        stopOnCameraError(deviceStateContext);
                    }
                    sendNotifyOtherError(deviceStateContext, sessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_ERROR);
                }
                deviceStateContext.releaseRecorder();
                if (z) {
                    setIntelligentActiveTriggerToCancel(deviceStateContext);
                    deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
                }
            }
            deviceStateContext.releaseRecorder();
            if (z) {
                setIntelligentActiveTriggerToCancel(deviceStateContext);
                deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
            }
        } catch (IllegalArgumentException e4) {
            deviceStateContext.releaseRecorder();
            if (z) {
                setIntelligentActiveTriggerToCancel(deviceStateContext);
                deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
            }
            CamLog.m84w("Failed in setRepeatingRequest.", e4);
        }
    }

    protected void setOneTimeRequest(DeviceStateContext deviceStateContext, CaptureRequestHolder captureRequestHolder, Object obj) {
        CaptureRequest captureRequestCreateCaptureRequest;
        CamLog.m77d("setOneTimeRequest Process [IN]");
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        CameraDeviceHandler.CameraDeviceHandlerInquirer deviceHandler = deviceStateContext.getDeviceHandler();
        if (previewSurface == null) {
            CamLog.m77d("SetOneTimeRequestTask : mPreviewSurface is null.");
            return;
        }
        if (!previewSurface.isValid()) {
            CamLog.m77d("SetOneTimeRequestTask : mPreviewSurface is invalid.(before creating capture request)");
            return;
        }
        if (captureSessionInfo == null || captureSessionInfo.captureSession == null) {
            CamLog.m77d("CaptureSessionInfo or CaptureSession is null");
            return;
        }
        if (captureSessionInfo.outputConfiguration != null && captureSessionInfo.outputConfiguration.getSurface() == null) {
            captureSessionInfo.outputConfiguration.addSurface(previewSurface);
            try {
                captureSessionInfo.captureSession.finalizeOutputConfigurations(Arrays.asList(captureSessionInfo.outputConfiguration));
                captureSessionInfo.outputConfiguration = null;
            } catch (CameraAccessException unused) {
                CamLog.m79e("SetOneTimeRequestTask: finalizeOutputConfigurations failed.");
                if (isRecording()) {
                    stopOnCameraError(deviceStateContext);
                }
                sendNotifyOtherError(deviceStateContext, sessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_ERROR);
                return;
            }
        }
        if (!isRecording()) {
            captureRequestCreateCaptureRequest = captureRequestHolder.createCaptureRequest(cameraDevice, 1, previewSurface);
        } else {
            captureRequestCreateCaptureRequest = captureRequestHolder.createCaptureRequest(cameraDevice, 3, previewSurface, recordingSurface);
        }
        if (captureRequestCreateCaptureRequest == null) {
            CamLog.m79e("SetOneTimeRequestTask : CaptureRequest cannot be created.");
            return;
        }
        if (!previewSurface.isValid()) {
            CamLog.m77d("SetOneTimeRequestTask : mPreviewSurface is invalid.(before performing capture)");
            return;
        }
        try {
            if (CamLog.VERBOSE) {
                CamLog.m77d("T3 capture() uptimeMillis:" + SystemClock.uptimeMillis());
            }
            if (captureSessionInfo.captureSession instanceof CameraConstrainedHighSpeedCaptureSession) {
                captureSessionInfo.captureSession.captureBurstRequests(((CameraConstrainedHighSpeedCaptureSession) captureSessionInfo.captureSession).createHighSpeedRequestList(captureRequestCreateCaptureRequest), deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            } else {
                captureSessionInfo.captureSession.captureSingleRequest(captureRequestCreateCaptureRequest, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            }
            deviceStateContext.validateParameter(captureRequestHolder);
            if (CamLog.DEBUG) {
                deviceStateContext.updateCaptureRequestDumper(captureRequestCreateCaptureRequest);
            }
        } catch (CameraAccessException e) {
            if (!deviceHandler.isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in SetOneTimeRequestTask", e);
            } else if (!previewSurface.isValid()) {
                CamLog.m77d("SetOneTimeRequestTask : mPreviewSurface is invalid.(after performing capture)");
            } else {
                throw new RuntimeException("Failed in SetOneTimeRequestTask by CameraAccessException. Reason:" + e.getReason());
            }
        } catch (IllegalArgumentException e2) {
            CamLog.m84w("Failed in SetOneTimeRequestTask.", e2);
        }
        CamLog.m77d("setOneTimeRequest Process [OUT]");
    }

    protected void setRepeatingRequestFlushRecording(DeviceStateContext deviceStateContext) {
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        CameraCaptureSession cameraCaptureSession = deviceStateContext.getCaptureSessionInfo().captureSession;
        if (cameraCaptureSession == null) {
            CamLog.m77d("CaptureSession is not set. need to create capture session.");
            return;
        }
        setIntelligentActiveTrigger(deviceStateContext, 2, true);
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(deviceStateContext.getCameraInfo().getSessionId());
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, FpsUtil.INSTANCE.getConvertedFpsRange(parameters.getPreviewFpsRange(), parameters.getCameraId(), parameters.getVideoSize(), false));
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.SENSOR_FRAME_DURATION, Long.valueOf(FpsUtil.INSTANCE.getConvertedFrameDuration(parameters.getFrameDuration(), false)));
        ArrayList arrayList = new ArrayList();
        arrayList.add(captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(cameraDevice, 3, recordingSurface));
        try {
            if (CamLog.DEBUG) {
                CamLog.m77d("setRepeatingBurstRequests for iAct: ([V])");
            }
            cameraCaptureSession.setRepeatingBurstRequests(arrayList, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            deviceStateContext.validateParameter(captureRequestHolderCopyCaptureRequestHolder);
            if (CamLog.DEBUG) {
                deviceStateContext.updateCaptureRequestDumper(arrayList.get(0));
            }
        } catch (CameraAccessException e) {
            if (!recordingSurface.isValid()) {
                CamLog.m77d("setRepeatingRequest : mRecordingSurface is invalid.(after performing set repeating request)");
            } else if (e.getReason() == 3) {
                CamLog.m77d("Failed in setRepeatingRequest  by CameraAccessException. Reason:" + e.getReason());
                sendNotifyOtherError(deviceStateContext, deviceStateContext.getCameraInfo().getSessionId(), CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            }
            setIntelligentActiveTriggerToCancel(deviceStateContext);
            deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
        } catch (IllegalArgumentException e2) {
            if (!recordingSurface.isValid()) {
                CamLog.m77d("setRepeatingRequest : mRecordingSurface is invalid.(after performing set repeating request)");
            } else {
                CamLog.m76d("Failed in setRepeatingRequest.", e2);
            }
            setIntelligentActiveTriggerToCancel(deviceStateContext);
            deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
        }
    }

    private void stopOnCameraError(DeviceStateContext deviceStateContext) {
        try {
            deviceStateContext.getVideoRecorder().stopOnCameraError();
        } catch (RecorderException e) {
            CamLog.m79e("Stop recording by Camera error fail." + e.getMessage());
        }
    }

    protected void stopAudioRecording(DeviceStateContext deviceStateContext) {
        deviceStateContext.getVideoRecorder().stopAudioRecording();
    }

    protected void stopRecorder(DeviceStateContext deviceStateContext) {
        RecorderController videoRecorder = deviceStateContext.getVideoRecorder();
        if (videoRecorder == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Recorder doesn't exists, so this request is refused.");
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("invoked recording:" + videoRecorder.isRecording() + " paused:" + videoRecorder.isPaused());
        }
        if (videoRecorder.isRecording() || videoRecorder.isPaused()) {
            try {
                CamLog.m77d("invoke Recorder.stop.");
                videoRecorder.stop();
                setCameraAudioRestriction(deviceStateContext.getCameraInfo().getCameraDevice(), false);
            } catch (RecorderException unused) {
                throw new RuntimeException("stopRecording():[Failed to stop MediaRecorder.]");
            }
        }
    }

    protected void setCameraAudioRestriction(CameraDevice cameraDevice, boolean z) {
        try {
            cameraDevice.setCameraAudioRestriction(z ? 3 : 0);
        } catch (CameraAccessException e) {
            CamLog.m78e("Failed in setCameraAudioRestriction.", e);
        }
    }

    protected void setIntelligentActiveTriggerToCancel(DeviceStateContext deviceStateContext) {
        setIntelligentActiveTrigger(deviceStateContext, 3, true);
    }

    protected void setIntelligentActiveTrigger(DeviceStateContext deviceStateContext, int i, boolean z) {
        CaptureRequest captureRequestCreateCaptureRequest;
        if (i == 1) {
            CamLog.m77d("start");
            mIntelligentActiveFlushRequested = false;
        } else if (i == 2) {
            CamLog.m77d("flush");
            if (mIntelligentActiveFlushRequested) {
                CamLog.m77d("already flush");
                return;
            }
            mIntelligentActiveFlushRequested = true;
        }
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_INTELLIGENT_ACTIVE_TRIGGER, Integer.valueOf(i));
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        CameraDeviceHandler.CameraDeviceHandlerInquirer deviceHandler = deviceStateContext.getDeviceHandler();
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(deviceStateContext.getCameraInfo().getSessionId());
        boolean z2 = i == 1;
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, FpsUtil.INSTANCE.getConvertedFpsRange(parameters.getPreviewFpsRange(), parameters.getCameraId(), parameters.getVideoSize(), z2));
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.SENSOR_FRAME_DURATION, Long.valueOf(FpsUtil.INSTANCE.getConvertedFrameDuration(parameters.getFrameDuration(), z2)));
        if (z) {
            CamLog.m77d("Video surface only.");
            captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(cameraDevice, 3, recordingSurface);
        } else {
            Surface[] surfaceArr = {previewSurface, recordingSurface};
            if (CamLog.DEBUG) {
                CamLog.m77d("Preview surface is valid.");
            }
            captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(cameraDevice, 3, surfaceArr);
        }
        if (captureRequestCreateCaptureRequest == null) {
            CamLog.m79e("SetOneTimeRequestTask : CaptureRequest cannot be created.");
            return;
        }
        try {
            if (CamLog.DEBUG) {
                CamLog.m77d("capture()");
            }
            captureSessionInfo.captureSession.captureSingleRequest(captureRequestCreateCaptureRequest, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            deviceStateContext.validateParameter(captureRequestHolderCopyCaptureRequestHolder);
            if (CamLog.DEBUG) {
                deviceStateContext.updateCaptureRequestDumper(captureRequestCreateCaptureRequest);
            }
        } catch (CameraAccessException e) {
            if (!deviceHandler.isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in SetOneTimeRequestTask", e);
            } else {
                if (!previewSurface.isValid()) {
                    CamLog.m77d("SetOneTimeRequestTask : mPreviewSurface is invalid.(after performing capture)");
                    return;
                }
                throw new RuntimeException("Failed in SetOneTimeRequestTask by CameraAccessException. Reason:" + e.getReason());
            }
        } catch (IllegalArgumentException e2) {
            CamLog.m84w("Failed in SetOneTimeRequestTask.", e2);
        }
    }

    private void flushRecording(DeviceStateContext deviceStateContext) {
        if (CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE.equals(deviceStateContext.getDeviceHandler().getParameters(deviceStateContext.getCameraInfo().getSessionId()).getVideoStabilizationMode())) {
            setIntelligentActiveTrigger(deviceStateContext, 2, true);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr) {
        deviceStateContext.setZoomChecker();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleChangeZoomRatio(DeviceStateContext deviceStateContext, Object... objArr) {
        CaptureRequest captureRequestCreateCaptureRequest;
        CaptureRequest captureRequestCreateCaptureRequest2;
        float[] fArr = (float[]) objArr[0];
        boolean zBooleanValue = ((Boolean) objArr[1]).booleanValue();
        if (deviceStateContext.getCaptureSessionInfo().captureSession instanceof CameraConstrainedHighSpeedCaptureSession) {
            return;
        }
        ArrayList arrayList = new ArrayList();
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        Surface[] surfaceArr = {previewSurface, recordingSurface};
        Surface[] surfaceArr2 = {recordingSurface};
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        CameraDeviceHandler.CameraDeviceHandlerInquirer deviceHandler = deviceStateContext.getDeviceHandler();
        CameraParameters parameters = deviceHandler.getParameters(deviceStateContext.getCameraInfo().getSessionId());
        if (fArr.length > 1) {
            for (int i = 0; i < fArr.length; i++) {
                captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_ZOOM_RATIO, Float.valueOf(fArr[i]));
                if (!isRecording()) {
                    captureRequestCreateCaptureRequest2 = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(deviceStateContext.getCameraInfo().getCameraDevice(), 1, previewSurface);
                } else {
                    captureRequestCreateCaptureRequest2 = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(deviceStateContext.getCameraInfo().getCameraDevice(), 3, (i % 2 == 1 && parameters.getCaptureFps() == 60) ? surfaceArr2 : surfaceArr);
                }
                arrayList.add(captureRequestCreateCaptureRequest2);
            }
        } else {
            captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_ZOOM_RATIO, Float.valueOf(fArr[0]));
            if (!isRecording()) {
                captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(deviceStateContext.getCameraInfo().getCameraDevice(), 1, previewSurface);
            } else {
                if (zBooleanValue) {
                    surfaceArr = surfaceArr2;
                }
                captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(deviceStateContext.getCameraInfo().getCameraDevice(), 3, surfaceArr);
            }
            arrayList.add(captureRequestCreateCaptureRequest);
        }
        if (arrayList.isEmpty()) {
            CamLog.m79e("handleChangeZoomRatio : CaptureRequest cannot be created.");
            return;
        }
        if (!previewSurface.isValid()) {
            CamLog.m77d("handleChangeZoomRatio : previewSurface is invalid.(before performing capture)");
            return;
        }
        try {
            if (arrayList.size() > 1) {
                deviceStateContext.getCaptureSessionInfo().captureSession.captureBurstRequests(arrayList, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            } else {
                deviceStateContext.getCaptureSessionInfo().captureSession.captureSingleRequest((CaptureRequest) arrayList.get(0), deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
            }
        } catch (CameraAccessException e) {
            if (!deviceHandler.isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in handleChangeZoomRatio", e);
            } else {
                if (!previewSurface.isValid()) {
                    CamLog.m77d("handleChangeZoomRatio : mPreviewSurface is invalid.(after performing capture)");
                    return;
                }
                throw new RuntimeException("Failed in handleChangeZoomRatio by CameraAccessException. Reason:" + e.getReason());
            }
        } catch (IllegalArgumentException e2) {
            CamLog.m84w("Failed in handleChangeZoomRatio.", e2);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr) {
        deviceStateContext.removeZoomChecker();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartFocus(DeviceStateContext deviceStateContext, Object... objArr) {
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        deviceStateContext.setFocusResultChecker();
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AF_MODE, 1);
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AF_TRIGGER, 1);
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, null);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFocus(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(deviceStateContext.getCameraInfo().getSessionId());
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        if (!CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO.equals(parameters.getFocusMode())) {
            captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AF_TRIGGER, 2);
        }
        deviceStateContext.removeFocusResultChecker();
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, null);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnRecordingStopped(DeviceStateContext deviceStateContext, Object... objArr) {
        flushRecording(deviceStateContext);
    }
}
