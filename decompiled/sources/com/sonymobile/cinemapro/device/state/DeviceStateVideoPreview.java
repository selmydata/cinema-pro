package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CameraConstrainedHighSpeedCaptureSession;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.OutputConfiguration;
import android.view.Surface;
import com.sonymobile.camera.device.SomcCaptureRequestKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.PerfLog;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.device.CaptureRequestHolder;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.status.EachCameraStatusPublisher;
import com.sonymobile.cinemapro.status.eachcamera.DeviceStatus;
import com.sonymobile.cinemapro.status.eachcamera.Hdr;
import com.sonymobile.cinemapro.status.eachcamera.PreviewMaxFps;
import com.sonymobile.cinemapro.status.eachcamera.PreviewResolution;
import com.sonymobile.cinemapro.status.eachcamera.VideoRecordingFps;
import com.sonymobile.cinemapro.status.eachcamera.VideoResolution;
import com.sonymobile.cinemapro.status.eachcamera.VideoStabilizerStatus;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateVideoPreview extends DeviceStateVideoBase {
    protected boolean mIsStartRequested;
    private boolean mIsStopRequested;
    private boolean mNeedRepeatingRequestInEntry;
    protected Object[] mSavingPrepareRecordingObjects;
    private CameraDeviceHandler.PreviewSessionRequest mSavingPreviewSessionRequest;
    private RecordingProfile mSavingRecordingProfile;
    private Object mSavingStopPreviewObject;

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCaptureSessionReady(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTrackingLost(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    DeviceStateVideoPreview() {
        this(false);
    }

    DeviceStateVideoPreview(boolean z) {
        super("StateVideoPreview");
        this.mSavingPreviewSessionRequest = null;
        this.mSavingRecordingProfile = null;
        this.mSavingStopPreviewObject = null;
        this.mIsStopRequested = false;
        this.mSavingPrepareRecordingObjects = null;
        this.mIsStartRequested = false;
        this.mNeedRepeatingRequestInEntry = z;
    }

    DeviceStateVideoPreview(boolean z, Object[] objArr, boolean z2, Object obj, boolean z3) {
        super("StateVideoPreview");
        this.mSavingPreviewSessionRequest = null;
        this.mSavingRecordingProfile = null;
        this.mNeedRepeatingRequestInEntry = z;
        this.mSavingPrepareRecordingObjects = objArr;
        this.mIsStartRequested = z2;
        this.mSavingStopPreviewObject = obj;
        this.mIsStopRequested = z3;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        if (this.mIsStopRequested) {
            handleStopPreview(deviceStateContext, this.mSavingStopPreviewObject);
            return;
        }
        new EachCameraStatusPublisher(deviceStateContext.getApplicationContext(), deviceStateContext.getCameraInfo().getCameraId()).put(new DeviceStatus(DeviceStatus.Value.VIDEO_PREVIEW)).publish();
        if (this.mNeedRepeatingRequestInEntry) {
            handleStartPreview(deviceStateContext, new Object[0]);
        }
        Object[] objArr = this.mSavingPrepareRecordingObjects;
        if (objArr != null) {
            handlePrepareRecording(deviceStateContext, objArr);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.CameraSessionId cameraSessionId = (CameraDeviceHandler.CameraSessionId) objArr[0];
        if (deviceStateContext.getSurfaceInfo().setPreviewSurface(cameraSessionId, (Surface) objArr[1])) {
            CameraDeviceHandler.PreviewSessionRequest previewSessionRequest = this.mSavingPreviewSessionRequest;
            if (previewSessionRequest != null) {
                createVideoPreviewSession(deviceStateContext, previewSessionRequest, this.mSavingRecordingProfile);
                setNextState(new DeviceStateWaitingSessionConfigured());
                return;
            }
            return;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("not set surface. id=" + cameraSessionId.toString());
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCreateSession(DeviceStateContext deviceStateContext, Object... objArr) {
        CameraDeviceHandler.PreviewSessionRequest previewSessionRequest = (CameraDeviceHandler.PreviewSessionRequest) objArr[0];
        RecordingProfile recordingProfile = (RecordingProfile) objArr[1];
        if (!recordingProfile.isHighSpeedRecording()) {
            createVideoPreviewSession(deviceStateContext, previewSessionRequest, recordingProfile);
            setNextState(new DeviceStateWaitingDeferredSessionConfigured());
            return;
        }
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        if (previewSurface != null && previewSurface.isValid()) {
            createVideoPreviewSession(deviceStateContext, previewSessionRequest, recordingProfile);
            setNextState(new DeviceStateWaitingSessionConfigured());
        } else {
            this.mSavingPreviewSessionRequest = previewSessionRequest;
            this.mSavingRecordingProfile = recordingProfile;
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
        stopPreview(deviceStateContext, objArr[0]);
    }

    /* JADX WARN: Code duplicated, block: B:88:0x01cc  */
    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartPreview(DeviceStateContext deviceStateContext, Object... objArr) {
        if (CamLog.DEBUG) {
            CamLog.m77d("repeatingRequest process [IN]");
        }
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        if (previewSurface == null) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Preview surface is not created, so the request is refused.");
                return;
            }
            return;
        }
        if (!previewSurface.isValid()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Preview surface is not valid, so the request is refused.");
                return;
            }
            return;
        }
        CameraCaptureSession cameraCaptureSession = deviceStateContext.getCaptureSessionInfo().captureSession;
        if (cameraCaptureSession == null) {
            CamLog.m77d("CaptureSession is not set. need to create capture session.");
            return;
        }
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(sessionId);
        OutputConfiguration outputConfiguration = deviceStateContext.getCaptureSessionInfo().outputConfiguration;
        if (outputConfiguration != null) {
            if (!FpsUtil.INSTANCE.isHighSpeedFps(parameters.getCaptureFps())) {
                try {
                    outputConfiguration.addSurface(previewSurface);
                    try {
                        cameraCaptureSession.finalizeOutputConfigurations(Arrays.asList(outputConfiguration));
                    } catch (CameraAccessException unused) {
                        CamLog.m79e("finalizeOutputConfigurations failed.");
                        sendNotifyOtherError(deviceStateContext, sessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
                        return;
                    } catch (IllegalArgumentException e) {
                        if (previewSurface.isValid()) {
                            throw e;
                        }
                        CamLog.m85w("Preview surface is not valid, so the request is refused.");
                        return;
                    }
                } catch (IllegalArgumentException e2) {
                    if (previewSurface.isValid()) {
                        throw e2;
                    }
                    CamLog.m85w("Preview surface is not valid, so the request is refused.");
                    return;
                }
            }
            deviceStateContext.getCaptureSessionInfo().outputConfiguration = null;
        }
        ArrayList arrayList = new ArrayList();
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.CONTROL_AE_TARGET_FPS_RANGE, FpsUtil.INSTANCE.getConvertedFpsRange(parameters.getPreviewFpsRange(), parameters.getCameraId(), parameters.getVideoSize(), false));
        captureRequestHolderCopyCaptureRequestHolder.set(CaptureRequest.SENSOR_FRAME_DURATION, Long.valueOf(FpsUtil.INSTANCE.getConvertedFrameDuration(parameters.getFrameDuration(), false)));
        CaptureRequest captureRequestCreateCaptureRequest = captureRequestHolderCopyCaptureRequestHolder.createCaptureRequest(deviceStateContext.getCameraInfo().getCameraDevice(), 1, previewSurface);
        if (captureRequestCreateCaptureRequest == null) {
            CamLog.m79e("SetRepeatingRequestTask : CaptureRequest cannot be created. mCaptureSurface is null.");
            return;
        }
        if (!FpsUtil.INSTANCE.isHighSpeedFps(parameters.getCaptureFps())) {
            arrayList.add(captureRequestCreateCaptureRequest);
        } else if (!(cameraCaptureSession instanceof CameraConstrainedHighSpeedCaptureSession)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Capture session is not valid, so the request is refused.");
                return;
            }
            return;
        } else {
            try {
                arrayList.add(((CameraConstrainedHighSpeedCaptureSession) cameraCaptureSession).createHighSpeedRequestList(captureRequestCreateCaptureRequest).get(0));
            } catch (CameraAccessException e3) {
                CamLog.m78e("SetRepeatingRequestTask : Failed to create high speed Request list.", e3);
            } catch (IllegalArgumentException | UnsupportedOperationException e4) {
                if (previewSurface.isValid()) {
                    throw e4;
                }
                CamLog.m85w("SetRepeatingRequestTask : Preview surface is not valid, so the request is refused.");
            }
        }
        if (!previewSurface.isValid()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("Preview surface is not valid, so the request is refused.");
                return;
            }
            return;
        }
        PerfLog.SET_REPEATING_BURST_REQUEST.begin();
        try {
            try {
                if (CamLog.DEBUG) {
                    CamLog.m77d("setRepeatingBurst() requestNum:" + arrayList.size());
                }
                cameraCaptureSession.setRepeatingBurstRequests(arrayList, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getCaptureSessionCallback());
                deviceStateContext.validateParameter(deviceStateContext.getCaptureRequestHolder());
                if (CamLog.DEBUG) {
                    deviceStateContext.updateCaptureRequestDumper(arrayList.get(0));
                }
                updateCameraStatus(deviceStateContext, parameters);
                if (deviceStateContext.needCheckRepeatingRequest()) {
                    deviceStateContext.getCameraDeviceHandlerCallback().onCaptureRequested();
                }
            } catch (Throwable th) {
                if (deviceStateContext.needCheckRepeatingRequest()) {
                    deviceStateContext.getCameraDeviceHandlerCallback().onCaptureRequested();
                }
                deviceStateContext.setNeedCheckRepeatingRequest(false);
                throw th;
            }
        } catch (CameraAccessException e5) {
            if (!deviceStateContext.getDeviceHandler().isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                CamLog.m84w("Failed in setRepeatingRequest", e5);
            } else if (!previewSurface.isValid()) {
                CamLog.m77d("setRepeatingRequest : mPreviewSurface is invalid.(after performing set repeating request)");
            } else {
                if (e5.getReason() != 3) {
                    throw new RuntimeException("Failed in setRepeatingRequest by CameraAccessException. Reason:" + e5.getReason());
                }
                CamLog.m77d("Failed in setRepeatingRequest  by CameraAccessException. Reason:" + e5.getReason());
                sendNotifyOtherError(deviceStateContext, sessionId, CameraDeviceHandler.ErrorCode.ERROR_ON_CAMERA_OPEN);
            }
            if (deviceStateContext.needCheckRepeatingRequest()) {
                deviceStateContext.getCameraDeviceHandlerCallback().onCaptureRequested();
            }
        } catch (IllegalArgumentException e6) {
            CamLog.m84w("Failed in setRepeatingRequest.", e6);
            if (deviceStateContext.needCheckRepeatingRequest()) {
                deviceStateContext.getCameraDeviceHandlerCallback().onCaptureRequested();
            }
        }
        deviceStateContext.setNeedCheckRepeatingRequest(false);
        PerfLog.SET_REPEATING_BURST_REQUEST.end();
        if (CamLog.DEBUG) {
            CamLog.m77d("repeatingRequest process [OUT]");
        }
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
    public void handleStartFaceDetection(DeviceStateContext deviceStateContext, Object... objArr) {
        if (deviceStateContext.setFaceDetectionResultChecker() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("FaceDetection is already running.");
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
    public void handleStartWbCustom(DeviceStateContext deviceStateContext, Object... objArr) {
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        deviceStateContext.setCustomWbResultChecker();
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_WB_CUSTOM_TRIGGER, 1);
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, null);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopWbCustom(DeviceStateContext deviceStateContext, Object... objArr) {
        CaptureRequestHolder captureRequestHolderCopyCaptureRequestHolder = deviceStateContext.copyCaptureRequestHolder();
        deviceStateContext.removeCustomWbResultChecker();
        captureRequestHolderCopyCaptureRequestHolder.set(SomcCaptureRequestKeys.SONYMOBILE_CONTROL_WB_CUSTOM_TRIGGER, 2);
        setOneTimeRequest(deviceStateContext, captureRequestHolderCopyCaptureRequestHolder, null);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handlePrepareRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateVideoStartRecording(this.mIsStartRequested, objArr));
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
        handleStartPreview(deviceStateContext, new Object[0]);
    }

    private void updateCameraStatus(DeviceStateContext deviceStateContext, CameraParameters cameraParameters) {
        if (cameraParameters == null) {
            return;
        }
        EachCameraStatusPublisher eachCameraStatusPublisher = new EachCameraStatusPublisher(deviceStateContext.getApplicationContext(), cameraParameters.getCameraId());
        eachCameraStatusPublisher.put(new DeviceStatus(DeviceStatus.Value.VIDEO_PREVIEW));
        eachCameraStatusPublisher.put(new PreviewResolution(cameraParameters.getPreviewSize()));
        eachCameraStatusPublisher.put(new VideoResolution(cameraParameters.getVideoSize().getVideoRect()));
        eachCameraStatusPublisher.put(new PreviewMaxFps(PlatformCapability.getMaxPreviewFps(cameraParameters.getCameraId())));
        eachCameraStatusPublisher.put(VideoStabilizerStatus.fromCameraParameter(cameraParameters.getVideoStabilizationMode()));
        eachCameraStatusPublisher.put(new VideoRecordingFps(cameraParameters.getCaptureFps()));
        eachCameraStatusPublisher.put(new Hdr(Hdr.fromCameraParameter(cameraParameters.getVideoHdr())));
        eachCameraStatusPublisher.publish();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        String str = (String) objArr[0];
        int iIntValue = ((Integer) objArr[1]).intValue();
        deviceStateContext.getCameraDeviceHandlerCallback().onError(deviceStateContext.getCameraInfo().getSessionId(), iIntValue);
        setNextState(new DeviceStateError(str, iIntValue));
    }
}
