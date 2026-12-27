package com.sonymobile.cinemapro.device.state;

import android.view.Surface;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonyericsson.cameracommon.utility.RecordingUtil;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.recorder.RecorderController;
import com.sonymobile.cinemapro.recorder.RecorderException;
import com.sonymobile.cinemapro.recorder.RecorderFactory;
import com.sonymobile.cinemapro.recorder.RecorderParameters;
import com.sonymobile.cinemapro.recorder.RecordingProfile;
import com.sonymobile.cinemapro.recorder.utility.Accessor;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateVideoStartRecording extends DeviceStateVideoBase {
    private boolean mIsiActEnabled;
    private boolean mNeedStartRecordingInEntry;
    private Object[] mObjects;

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTrackingLost(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase, com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartFocus(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase, com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFocus(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    DeviceStateVideoStartRecording(boolean z, Object... objArr) {
        super("StateVideoStartRecording");
        this.mNeedStartRecordingInEntry = z;
        this.mObjects = objArr;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        handlePrepareRecording(deviceStateContext, this.mObjects);
        if (this.mNeedStartRecordingInEntry) {
            handleStartRecording(deviceStateContext, new Object[0]);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        setNextState(new DeviceStateCameraClosing());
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
    public void handlePrepareRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder = (RequestFactory.VideoSavingRequestBuilder) objArr[0];
        boolean zBooleanValue = ((Boolean) objArr[1]).booleanValue();
        RecordingProfile recordingProfile = (RecordingProfile) objArr[2];
        if (recordingProfile == null) {
            CamLog.m79e("VideoProfile is null.");
            throw new RuntimeException("VideoProfile is null.");
        }
        Storage.StorageWriteNotifier storageWriteNotifier = (Storage.StorageWriteNotifier) objArr[3];
        Accessor accessor = (Accessor) objArr[4];
        deviceStateContext.setLastVideoSavingRequest(videoSavingRequestBuilder);
        CameraParameters parameters = deviceStateContext.getDeviceHandler().getParameters(deviceStateContext.getCameraInfo().getSessionId());
        if (parameters == null) {
            return;
        }
        RecorderFactory.Parameters parameters2 = new RecorderFactory.Parameters(deviceStateContext.getRecorderListener(), recordingProfile.getProgressInterval(), zBooleanValue, parameters.getVideoStabilizationMode());
        if (CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE.equals(parameters.getVideoStabilizationMode())) {
            this.mIsiActEnabled = true;
        }
        deviceStateContext.releaseRecorder();
        RecorderController recorderControllerCreate = RecorderFactory.create(deviceStateContext.getApplicationContext(), accessor, deviceStateContext.getUiThreadHandler(), parameters2, true);
        if (recorderControllerCreate == null) {
            CamLog.m79e("mVideoRecorder is null.");
            return;
        }
        deviceStateContext.setVideoRecorder(recorderControllerCreate);
        recorderControllerCreate.setStorageWriteNotifier(storageWriteNotifier);
        boolean z = !RecordingUtil.isAudioPolicyActive(deviceStateContext.getApplicationContext());
        if (recordingProfile.getVideoCaptureRate() != recordingProfile.getVideoFrameRate()) {
            z = false;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d(" audio-record-enabled:" + z);
        }
        RecorderParameters recorderParametersBuild = new RecorderParameters.Builder(recordingProfile, deviceStateContext.getLastVideoSavingRequest()).setLocation(videoSavingRequestBuilder.mCommonStatus.location).setMaxDuration((int) videoSavingRequestBuilder.mVideoStatus.maxDurationMills).setMaxFileSize(videoSavingRequestBuilder.mVideoStatus.maxFileSizeBytes).setMicrophoneEnabled(z).setOrientationHint(videoSavingRequestBuilder.mCommonStatus.orientation).setHdr(parameters.getVideoHdr() == VideoHdr.HDR_ON).setDataSpace(recordingProfile.getDataSpace()).build();
        Surface recordingSurface = deviceStateContext.getSurfaceInfo().getRecordingSurface();
        if (recordingSurface == null) {
            CamLog.m79e("mRecordingSurface is not created");
            throw new RuntimeException();
        }
        if (recorderControllerCreate.prepare(recorderParametersBuild, recordingSurface)) {
            return;
        }
        CamLog.m79e("Failed to prepare MediaRecorder.");
        deviceStateContext.releaseRecorder();
        if (this.mIsiActEnabled) {
            setIntelligentActiveTriggerToCancel(deviceStateContext);
        }
        deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        if (this.mIsiActEnabled) {
            setIntelligentActiveTrigger(deviceStateContext, 1, false);
        }
        repeatingRequestForRecording(deviceStateContext, true);
        deviceStateContext.setSavingRequestBuilder();
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnCaptureStarted(DeviceStateContext deviceStateContext, Object... objArr) {
        RecorderController videoRecorder = deviceStateContext.getVideoRecorder();
        if (videoRecorder == null) {
            CamLog.m79e("mVideoRecorder is null");
            return;
        }
        try {
            videoRecorder.start();
            setCameraAudioRestriction(deviceStateContext.getCameraInfo().getCameraDevice(), true);
            setNextState(new DeviceStateVideoRecording());
        } catch (RecorderException unused) {
            CamLog.m79e("mMediaRecorder.start() fail.");
            deviceStateContext.releaseRecorder();
            if (this.mIsiActEnabled) {
                setIntelligentActiveTriggerToCancel(deviceStateContext);
            }
            deviceStateContext.getCameraDeviceHandlerCallback().onStartRecordingFailed();
            RequestFactory.VideoSavingRequestBuilder lastVideoSavingRequest = deviceStateContext.getLastVideoSavingRequest();
            if (lastVideoSavingRequest.getRelativeFilePath() != null) {
                try {
                    MediaUtils.deleteVideoFile(deviceStateContext.getApplicationContext(), lastVideoSavingRequest.getStorageType(), lastVideoSavingRequest.getRelativeFilePath());
                } catch (Exception unused2) {
                    CamLog.m79e("startRecording: [Unable to delete empty media file.]");
                }
            }
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        stopRecorder(deviceStateContext);
        setNextState(new DeviceStateVideoPreview(true));
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
        repeatingRequestForRecording(deviceStateContext, true);
    }
}
