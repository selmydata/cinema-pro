package com.sonymobile.cinemapro.device.state;

import android.content.Context;
import android.graphics.Rect;
import android.hardware.camera2.CameraAccessException;
import android.hardware.camera2.CameraDevice;
import android.hardware.camera2.CaptureRequest;
import android.hardware.camera2.params.OutputConfiguration;
import android.hardware.camera2.params.SessionConfiguration;
import android.util.Size;
import android.view.Surface;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.device.CaptureRequestHolder;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.status.EachCameraStatusPublisher;
import com.sonymobile.cinemapro.status.GlobalCameraStatusPublisher;
import com.sonymobile.cinemapro.util.CameraExtensionServiceUtil;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Map;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
public abstract class DeviceState implements IDeviceState {
    private DeviceState mNextState = null;
    private String mStateName;

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void exit(DeviceStateContext deviceStateContext) {
    }

    DeviceState(String str) {
        this.mStateName = str;
    }

    protected void outputLogOfInvalidState(DeviceStateContext deviceStateContext) {
        String str = "This handle is invalid !!! Current State:[" + getName() + "]";
        if (DebugParameterUtils.INSTANCE.isDeviceStateTransitionRestrictEnabled(deviceStateContext.getApplicationContext())) {
            throw new IllegalStateException(str);
        }
        CamLog.m79e(str);
    }

    protected void setNextState(DeviceState deviceState) {
        this.mNextState = deviceState;
    }

    public DeviceState getNextState() {
        if (this.mNextState == null) {
            CamLog.m77d("Next state is not set.");
            this.mNextState = this;
        }
        return this.mNextState;
    }

    public String getName() {
        return this.mStateName;
    }

    public boolean equalsState(DeviceState deviceState) {
        return getName().equals(deviceState.getName());
    }

    protected void createVideoPreviewSession(DeviceStateContext deviceStateContext, CameraDeviceHandler.PreviewSessionRequest previewSessionRequest, RecordingProfile recordingProfile) {
        if (CamLog.DEBUG) {
            CamLog.m77d("createCaptureSession process [IN]");
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("executed request:" + previewSessionRequest);
        }
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        Surface previewSurface = deviceStateContext.getSurfaceInfo().getPreviewSurface();
        CameraDeviceHandler.CameraDeviceHandlerInquirer deviceHandler = deviceStateContext.getDeviceHandler();
        CameraParameters parameters = deviceHandler.getParameters(sessionId);
        if (parameters == null) {
            CamLog.m85w("CameraParameter is null.");
            return;
        }
        if (captureSessionInfo == null) {
            deviceStateContext.createCaptureSessionInfo();
            captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        }
        deviceStateContext.clearCaptureRequestDumper();
        boolean zIsHighSpeedFps = FpsUtil.INSTANCE.isHighSpeedFps(parameters.getCaptureFps());
        Size size = new Size(parameters.getPreviewSize().width(), parameters.getPreviewSize().height());
        ArrayList arrayList = new ArrayList();
        if (zIsHighSpeedFps) {
            captureSessionInfo.createOutputConfiguration(previewSurface);
        } else {
            captureSessionInfo.createOutputConfiguration(size);
        }
        arrayList.add(captureSessionInfo.outputConfiguration);
        deviceStateContext.getSurfaceInfo().setRecordingSurface(sessionId, RecordingProfile.setupRecordingSurface(recordingProfile));
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        if (recordingSurface != null) {
            arrayList.add(new OutputConfiguration(recordingSurface));
            if (captureSessionInfo.pastCaptureSession != null) {
                try {
                    captureSessionInfo.pastCaptureSession.abortCaptures();
                } catch (CameraAccessException e) {
                    CamLog.m78e("CreateCaptureSessionTask() : Failed by CameraAccessException", e);
                    if (!deviceHandler.isIgnoreCameraError()) {
                        CamLog.m84w("Failed in abortCaptures", e.getCause());
                    } else {
                        throw new RuntimeException("Failed in abortCaptures by CameraAccessException. Reason:", e.getCause());
                    }
                }
            }
            try {
                SessionConfiguration sessionConfiguration = new SessionConfiguration(zIsHighSpeedFps ? 1 : 0, arrayList, deviceStateContext.getCaptureSessionCallbackExecutor(), deviceStateContext.getConfigStateCallback());
                sessionConfiguration.setSessionParameters(deviceStateContext.createCaptureRequestHolder(1, new Surface[0]));
                cameraDevice.createCaptureSession(sessionConfiguration);
                if (deviceStateContext.getCaptureSessionInfo().pastCaptureSession != null) {
                    deviceStateContext.getCaptureSessionInfo().pastCaptureSession.close();
                    deviceStateContext.getCaptureSessionInfo().pastCaptureSession = null;
                }
                deviceStateContext.validateParameter(deviceStateContext.getCaptureRequestHolder());
            } catch (CameraAccessException e2) {
                CamLog.m78e("CreateCaptureSessionTask() : Failed by CameraAccessException", e2);
                if (!deviceHandler.isIgnoreCameraError() || deviceStateContext.getCameraErrorStatus().isErrorCaused()) {
                    CamLog.m84w("Failed in createCaptureSession", e2.getCause());
                } else {
                    throw new RuntimeException("Failed in createCaptureSession by CameraAccessException. Reason:", e2.getCause());
                }
            } catch (IllegalArgumentException e3) {
                if (previewSurface != null && zIsHighSpeedFps) {
                    CamLog.m84w("Failed in createCaptureSession, " + e3.getMessage(), e3.getCause());
                } else {
                    throw new RuntimeException("Failed in createCaptureSession by IllegalArgumentException. Reason:", e3.getCause());
                }
            } catch (IllegalStateException e4) {
                if (previewSurface != null && !previewSurface.isValid() && zIsHighSpeedFps) {
                    CamLog.m84w("Failed in createCaptureSession, " + e4.getMessage(), e4.getCause());
                } else {
                    throw new RuntimeException("Failed in createCaptureSession by IllegalStateException. Reason:", e4.getCause());
                }
            }
            if (CamLog.DEBUG) {
                CamLog.m77d("createCaptureSession process [OUT]");
                return;
            }
            return;
        }
        throw new RuntimeException("RecorderController does not create.");
    }

    protected void abortCaptures(DeviceStateContext deviceStateContext) {
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        if (captureSessionInfo.captureSession != null) {
            try {
                captureSessionInfo.captureSession.abortCaptures();
            } catch (CameraAccessException e) {
                CamLog.m78e("abortCaptures() : Failed to access camera", e);
            } catch (IllegalStateException e2) {
                CamLog.m78e("abortCaptures() : Camera is already closed", e2);
            }
        }
    }

    protected void closeCamera(DeviceStateContext deviceStateContext) {
        CamLog.m77d("closeCamera Process [IN]");
        Context applicationContext = deviceStateContext.getApplicationContext();
        CameraInfo.CameraId cameraId = deviceStateContext.getCameraInfo().getCameraId();
        CameraDevice cameraDevice = deviceStateContext.getCameraInfo().getCameraDevice();
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        deviceStateContext.getCameraDeviceHandlerCallback().onClosing(sessionId);
        deviceStateContext.releaseRecorder();
        if (cameraDevice == null) {
            deviceStateContext.getCameraStateCallback().onClosed(null);
        } else {
            try {
                if (captureSessionInfo == null) {
                    cameraDevice.close();
                    deviceStateContext.getCameraInfo().clearCameraDevice();
                } else {
                    try {
                        try {
                            if (captureSessionInfo.captureSession != null) {
                                if (CamLog.DEBUG) {
                                    CamLog.m77d("captureSession.stopPreview() in closing");
                                }
                                captureSessionInfo.captureSession.stopRepeating();
                                captureSessionInfo.pastCaptureSession = captureSessionInfo.captureSession;
                            }
                        } catch (IllegalStateException e) {
                            CamLog.m78e("CloseCameraTask() : Failed by IllegalStateException", e);
                        }
                    } catch (CameraAccessException e2) {
                        CamLog.m78e("CloseCameraTask() : Failed by CameraAccessException", e2);
                    }
                    captureSessionInfo.captureSession = null;
                    deviceStateContext.clearCaptureRequestDumper();
                    RecordingProfile.releaseEncoder();
                    if (captureSessionInfo.pastCaptureSession != null) {
                        try {
                            captureSessionInfo.pastCaptureSession.abortCaptures();
                        } catch (CameraAccessException e3) {
                            CamLog.m78e("abortCaptures() : Failed to access camera", e3);
                        } catch (IllegalStateException e4) {
                            CamLog.m78e("abortCaptures() : Camera is already closed", e4);
                        }
                    }
                    cameraDevice.close();
                    if (captureSessionInfo.pastCaptureSession != null) {
                        captureSessionInfo.pastCaptureSession.close();
                        captureSessionInfo.pastCaptureSession = null;
                    }
                    deviceStateContext.getCameraInfo().clearCameraDevice();
                }
            } catch (Throwable th) {
                captureSessionInfo.captureSession = null;
                deviceStateContext.clearCaptureRequestDumper();
                RecordingProfile.releaseEncoder();
                throw th;
            }
        }
        new EachCameraStatusPublisher(applicationContext, cameraId).putDefaultAll().publish();
        new GlobalCameraStatusPublisher(applicationContext).putDefaultAll().publish();
        CameraExtensionServiceUtil.getInstance().unBindService();
        CamLog.m77d("closeCamera Process [OUT]");
    }

    protected void stopPreview(DeviceStateContext deviceStateContext, Object obj) {
        CamLog.m77d("stopPreview Process [IN]");
        CameraDeviceHandler.CameraSessionId sessionId = deviceStateContext.getCameraInfo().getSessionId();
        DeviceStateContext.CaptureSessionInfo captureSessionInfo = deviceStateContext.getCaptureSessionInfo();
        if (captureSessionInfo != null) {
            try {
                try {
                    if (captureSessionInfo.captureSession != null) {
                        if (CamLog.DEBUG) {
                            CamLog.m77d("mCaptureSession.stopRepeating() in stopPreview");
                        }
                        captureSessionInfo.captureSession.stopRepeating();
                        captureSessionInfo.pastCaptureSession = captureSessionInfo.captureSession;
                    }
                } catch (CameraAccessException | IllegalStateException e) {
                    CamLog.m78e("StopPreviewTask: Close session failed: ", e);
                }
                captureSessionInfo.captureSession = null;
                captureSessionInfo.outputConfiguration = null;
                deviceStateContext.clearCaptureRequestDumper();
                deviceStateContext.getSurfaceInfo().setPreviewSurface(sessionId, null);
                deviceStateContext.clearCaptureResultHolder();
            } catch (Throwable th) {
                captureSessionInfo.captureSession = null;
                captureSessionInfo.outputConfiguration = null;
                deviceStateContext.clearCaptureRequestDumper();
                deviceStateContext.getSurfaceInfo().setPreviewSurface(sessionId, null);
                deviceStateContext.clearCaptureResultHolder();
                throw th;
            }
        }
        CamLog.m77d("stopPreview Process [OUT]");
    }

    protected Rect get1x1RectOnActiveArrayCoordinate(CameraInfo.CameraId cameraId, int i, int i2) {
        Rect activeArraySize = PlatformCapability.getActiveArraySize(cameraId);
        int i3 = i + 1;
        int i4 = i2 + 1;
        if (activeArraySize.contains(i3, i4)) {
            return new Rect(i, i2, i3, i4);
        }
        if (activeArraySize.contains(i, i2)) {
            return new Rect(i - 1, i2 - 1, i, i2);
        }
        int iCenterX = activeArraySize.centerX();
        int iCenterY = activeArraySize.centerY();
        return new Rect(iCenterX, iCenterY, iCenterX + 1, iCenterY + 1);
    }

    protected void sendNotifyCaptureRequestHolderUpdated(DeviceStateContext deviceStateContext, CaptureRequestHolder captureRequestHolder, CaptureRequest.Key key, Object obj) {
        captureRequestHolder.set(key, obj);
        deviceStateContext.getCameraDeviceHandlerCallback().onUpdatedCaptureRequestHolder(key, obj);
    }

    protected void sendNotifyCaptureRequestHolderUpdated(DeviceStateContext deviceStateContext, CaptureRequestHolder captureRequestHolder, Map<CaptureRequest.Key, Object> map) {
        for (CaptureRequest.Key key : map.keySet()) {
            sendNotifyCaptureRequestHolderUpdated(deviceStateContext, captureRequestHolder, key, map.get(key));
        }
    }

    protected void sendNotifyOtherError(DeviceStateContext deviceStateContext, CameraDeviceHandler.CameraSessionId cameraSessionId, CameraDeviceHandler.ErrorCode errorCode) {
        deviceStateContext.getCameraErrorStatus().setOtherError();
        deviceStateContext.getCameraDeviceHandlerCallback().onCameraOtherErrorDetected(cameraSessionId, errorCode);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleInitialize(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpen(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalize(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleEvfPrepared(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraOpened(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCaptureSessionReady(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCaptureSessionConfigured(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCreateSession(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartPreview(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalizePreview(DeviceStateContext deviceStateContext, Object... objArr) {
        Object obj;
        if (objArr == null || (obj = objArr[0]) == null) {
            return;
        }
        ((CountDownLatch) obj).countDown();
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnCaptureStarted(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTrackingLost(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleChangeSelectedFace(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopObjectTracking(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartFaceDetection(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFaceDetection(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartMonitorPoseRotation(DeviceStateContext deviceStateContext, Object... objArr) {
        if (deviceStateContext.setPoseRotationResultChecker() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("PoseRotation is already running.");
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopMonitorPoseRotation(DeviceStateContext deviceStateContext, Object... objArr) {
        if (deviceStateContext.removePoseRotationResultChecker() || !CamLog.DEBUG) {
            return;
        }
        CamLog.m77d("PoseRotation is already stopped.");
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartHistogramMonitoring(DeviceStateContext deviceStateContext, Object... objArr) {
        if (PlatformCapability.isHistogramSupported(deviceStateContext.getCameraInfo().getCameraId())) {
            if (deviceStateContext.setHistogramResultChecker() || !CamLog.DEBUG) {
                return;
            }
            CamLog.m77d("Histogram monitor is already running.");
            return;
        }
        deviceStateContext.removeHistogramResultChecker();
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopHistogramMonitoring(DeviceStateContext deviceStateContext, Object... objArr) {
        deviceStateContext.removeHistogramResultChecker();
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handlePrepareRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopAudioRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnRecordingDone(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleError(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateError((String) objArr[0], ((Integer) objArr[1]).intValue()));
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartWbCustom(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopWbCustom(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleChangeZoomRatio(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopMonitorZoom(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartFocus(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFocus(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnRecordingStopped(DeviceStateContext deviceStateContext, Object... objArr) {
        outputLogOfInvalidState(deviceStateContext);
    }
}
