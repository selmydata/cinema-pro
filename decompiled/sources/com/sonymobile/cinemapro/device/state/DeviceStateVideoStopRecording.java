package com.sonymobile.cinemapro.device.state;

import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateVideoStopRecording extends DeviceStateVideoBase {
    private boolean mIsClose;
    private boolean mIsNeedFlush;

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnObjectTracked(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase, com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStartFocus(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase, com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopFocus(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleStopPreview(DeviceStateContext deviceStateContext, Object... objArr) {
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceStateVideoBase
    protected boolean isRecording() {
        return true;
    }

    DeviceStateVideoStopRecording(boolean z) {
        super("StateVideoStopRecording");
        this.mIsNeedFlush = z;
        this.mIsClose = false;
    }

    DeviceStateVideoStopRecording(boolean z, boolean z2) {
        super("StateVideoStopRecording");
        this.mIsNeedFlush = z;
        this.mIsClose = z2;
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void entry(DeviceStateContext deviceStateContext) {
        stopRecorder(deviceStateContext);
        if (this.mIsNeedFlush) {
            setRepeatingRequestFlushRecording(deviceStateContext);
        }
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleCameraClose(DeviceStateContext deviceStateContext, Object... objArr) {
        this.mIsClose = true;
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
    public void handleStopAudioRecording(DeviceStateContext deviceStateContext, Object... objArr) {
        stopAudioRecording(deviceStateContext);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleFinalizePreview(DeviceStateContext deviceStateContext, Object... objArr) {
        abortCaptures(deviceStateContext);
        super.handleFinalizePreview(deviceStateContext, objArr);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleUpdateRequest(DeviceStateContext deviceStateContext, Object... objArr) {
        if (this.mIsNeedFlush) {
            return;
        }
        repeatingRequestForRecording(deviceStateContext, false);
    }

    @Override // com.sonymobile.cinemapro.device.state.DeviceState, com.sonymobile.cinemapro.device.state.IDeviceState
    public void handleOnRecordingDone(DeviceStateContext deviceStateContext, Object... objArr) {
        if (this.mIsNeedFlush || this.mIsClose) {
            setNextState(new DeviceStateCameraClosing());
        } else {
            setNextState(new DeviceStateVideoPreview(true));
        }
    }
}
