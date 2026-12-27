package com.sonymobile.cinemapro.device;

import android.content.Context;
import android.os.Handler;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.device.state.DeviceState;
import com.sonymobile.cinemapro.device.state.DeviceStateContext;
import com.sonymobile.cinemapro.device.state.DeviceStateNone;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStateMachine {
    public static final int DEVICE_INTERNAL_ERROR_CODE = -1;
    private CaptureRequestHolder mCopiedCaptureRequestHolder = null;
    private DeviceState mCurrentState = new DeviceStateNone();
    private DeviceStateContext mDeviceStateContext;

    public enum DeviceTransitterEvent {
        EVENT_INITIALIZE,
        EVENT_OPEN_CAMERA,
        EVENT_CLOSE_CAMERA,
        EVENT_FINALIZE,
        EVENT_ERROR,
        EVENT_FINALIZE_PREVIEW,
        EVENT_ON_EVF_PREPARED,
        EVENT_ON_CAMERA_DEVICE_OPENED,
        EVENT_ON_CAMERA_DEVICE_CLOSED,
        EVENT_ON_CAPTURE_SESSION_READY,
        EVENT_ON_CAPTURE_SESSION_CONFIGURED,
        EVENT_CREATE_SESSION,
        EVENT_START_PREVIEW,
        EVENT_UPDATE_REQUEST,
        EVENT_STOP_PREVIEW,
        EVENT_ON_EVF_PREPARE_TIMEOUT,
        EVENT_ON_OBJECT_TRACKING_LOST,
        EVENT_ON_OBJECT_TRACKED,
        EVENT_ON_CAPTURE_STARTED,
        EVENT_POSE_ROTATION_START,
        EVENT_POSE_ROTATION_STOP,
        EVENT_START_WB_CUSTOM,
        EVENT_STOP_WB_CUSTOM,
        EVENT_ON_VIDEO_RECORDING_DONE,
        EVENT_RECORD_READY,
        EVENT_START_RECORDING,
        EVENT_ON_RECORDING_STARTED,
        EVENT_ON_RECORDING_STOPPED,
        EVENT_STOP_RECORDING,
        EVENT_ON_RECORDING_ERROR,
        EVENT_PREPARE_RECORDING,
        EVENT_STOP_AUDIO_RECORDING,
        EVENT_CHANGE_SELECTED_FACE,
        EVENT_START_FACE_DETECTION,
        EVENT_STOP_FACE_DETECTION,
        EVENT_START_OBJECT_TRACKING,
        EVENT_STOP_OBJECT_TRACKING,
        EVENT_START_FOCUS,
        EVENT_STOP_FOCUS,
        EVENT_START_HISTOGRAM_MONITORING,
        EVENT_STOP_HISTOGRAM_MONITORING,
        EVENT_START_MONITOR_ZOOM,
        EVENT_STOP_MONITOR_ZOOM,
        EVENT_CHANGE_ZOOM_RATIO
    }

    public interface IDeviceStateMachineLifeCycle {
        void onInvalid(CameraDeviceHandler.CameraSessionId cameraSessionId);
    }

    public DeviceStateMachine(Context context, CameraDeviceHandler.CameraDeviceHandlerInquirer cameraDeviceHandlerInquirer, Handler handler, Handler handler2, IDeviceStateMachineLifeCycle iDeviceStateMachineLifeCycle) {
        this.mDeviceStateContext = new DeviceStateContext(context, cameraDeviceHandlerInquirer, handler, handler2, this, iDeviceStateMachineLifeCycle);
    }

    public Handler getDeviceThreadhandler() {
        return this.mDeviceStateContext.getDeviceThreadHandler();
    }

    public void sendEvent(final DeviceTransitterEvent deviceTransitterEvent, final Object... objArr) {
        this.mDeviceStateContext.runOnDeviceThread(new Runnable() { // from class: com.sonymobile.cinemapro.device.DeviceStateMachine.1
            @Override // java.lang.Runnable
            public void run() {
                CamLog.m77d("invoke EVENT:" + deviceTransitterEvent + ", state:" + DeviceStateMachine.this.mCurrentState.getName());
                if (DeviceStateMachine.this.mCopiedCaptureRequestHolder != null) {
                    DeviceStateMachine.this.mDeviceStateContext.setCaptureRequestHolder(DeviceStateMachine.this.mCopiedCaptureRequestHolder);
                }
                switch (C10692.f268xa48205ac[deviceTransitterEvent.ordinal()]) {
                    case 1:
                        DeviceStateMachine.this.mCurrentState.handleInitialize(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 2:
                        DeviceStateMachine.this.mCurrentState.handleCameraOpen(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 3:
                        DeviceStateMachine.this.mCurrentState.handleCameraClose(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 4:
                        DeviceStateMachine.this.mCurrentState.handleFinalize(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 5:
                        DeviceStateMachine.this.mCurrentState.handleError(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 6:
                        DeviceStateMachine.this.mCurrentState.handleEvfPrepared(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 7:
                        DeviceStateMachine.this.mCurrentState.handleCameraOpened(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 8:
                        DeviceStateMachine.this.mCurrentState.handleCaptureSessionReady(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 9:
                        DeviceStateMachine.this.mCurrentState.handleCaptureSessionConfigured(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 10:
                        DeviceStateMachine.this.mCurrentState.handleCreateSession(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 11:
                        DeviceStateMachine.this.mCurrentState.handleStopPreview(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 12:
                        DeviceStateMachine.this.mCurrentState.handleStartPreview(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 13:
                        DeviceStateMachine.this.mCurrentState.handleFinalizePreview(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 14:
                        DeviceStateMachine.this.mCurrentState.handleUpdateRequest(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 15:
                        DeviceStateMachine.this.mCurrentState.handleError(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 16:
                        DeviceStateMachine.this.mCurrentState.handleOnObjectTrackingLost(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 17:
                        DeviceStateMachine.this.mCurrentState.handleOnObjectTracked(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 18:
                        DeviceStateMachine.this.mCurrentState.handleOnCaptureStarted(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 19:
                        DeviceStateMachine.this.mCurrentState.handleStartMonitorPoseRotation(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 20:
                        DeviceStateMachine.this.mCurrentState.handleStopMonitorPoseRotation(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 21:
                        DeviceStateMachine.this.mCurrentState.handleChangeSelectedFace(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 22:
                        DeviceStateMachine.this.mCurrentState.handleStartObjectTracking(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 23:
                        DeviceStateMachine.this.mCurrentState.handleStopObjectTracking(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 24:
                        DeviceStateMachine.this.mCurrentState.handleStartFaceDetection(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 25:
                        DeviceStateMachine.this.mCurrentState.handleStopFaceDetection(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 26:
                        DeviceStateMachine.this.mCurrentState.handleStartFocus(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 27:
                        DeviceStateMachine.this.mCurrentState.handleStopFocus(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 28:
                        DeviceStateMachine.this.mCurrentState.handleStartHistogramMonitoring(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 29:
                        DeviceStateMachine.this.mCurrentState.handleStopHistogramMonitoring(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 30:
                        DeviceStateMachine.this.mCurrentState.handleStartWbCustom(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 31:
                        DeviceStateMachine.this.mCurrentState.handleStopWbCustom(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 32:
                        DeviceStateMachine.this.mCurrentState.handlePrepareRecording(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 33:
                        DeviceStateMachine.this.mCurrentState.handleStartRecording(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 34:
                        DeviceStateMachine.this.mCurrentState.handleStopAudioRecording(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 35:
                        DeviceStateMachine.this.mCurrentState.handleStopRecording(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 36:
                        DeviceStateMachine.this.mCurrentState.handleOnRecordingDone(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 37:
                        DeviceStateMachine.this.mCurrentState.handleOnRecordingStopped(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 38:
                        DeviceStateMachine.this.mCurrentState.handleStartMonitorZoom(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 39:
                        DeviceStateMachine.this.mCurrentState.handleStopMonitorZoom(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 40:
                        DeviceStateMachine.this.mCurrentState.handleChangeZoomRatio(DeviceStateMachine.this.mDeviceStateContext, objArr);
                        break;
                    case 41:
                    case 42:
                    case 43:
                        return;
                    default:
                        CamLog.m79e("unknown event. [" + deviceTransitterEvent + "]");
                        return;
                }
                DeviceStateMachine deviceStateMachine = DeviceStateMachine.this;
                deviceStateMachine.changeTo(deviceStateMachine.mCurrentState.getNextState());
            }
        });
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.device.DeviceStateMachine$2 */
    static /* synthetic */ class C10692 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$device$DeviceStateMachine$DeviceTransitterEvent */
        static final /* synthetic */ int[] f268xa48205ac;

        static {
            int[] iArr = new int[DeviceTransitterEvent.values().length];
            f268xa48205ac = iArr;
            try {
                iArr[DeviceTransitterEvent.EVENT_INITIALIZE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_OPEN_CAMERA.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_CLOSE_CAMERA.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_FINALIZE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ERROR.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_EVF_PREPARED.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_CAMERA_DEVICE_OPENED.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_CAPTURE_SESSION_READY.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_CAPTURE_SESSION_CONFIGURED.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_CREATE_SESSION.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_PREVIEW.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_PREVIEW.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_FINALIZE_PREVIEW.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_UPDATE_REQUEST.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_EVF_PREPARE_TIMEOUT.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_OBJECT_TRACKING_LOST.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_OBJECT_TRACKED.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_CAPTURE_STARTED.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_POSE_ROTATION_START.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_POSE_ROTATION_STOP.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_CHANGE_SELECTED_FACE.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_OBJECT_TRACKING.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_OBJECT_TRACKING.ordinal()] = 23;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_FACE_DETECTION.ordinal()] = 24;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_FACE_DETECTION.ordinal()] = 25;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_FOCUS.ordinal()] = 26;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_FOCUS.ordinal()] = 27;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_HISTOGRAM_MONITORING.ordinal()] = 28;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_HISTOGRAM_MONITORING.ordinal()] = 29;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_WB_CUSTOM.ordinal()] = 30;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_WB_CUSTOM.ordinal()] = 31;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_PREPARE_RECORDING.ordinal()] = 32;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_RECORDING.ordinal()] = 33;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_AUDIO_RECORDING.ordinal()] = 34;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_RECORDING.ordinal()] = 35;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_VIDEO_RECORDING_DONE.ordinal()] = 36;
            } catch (NoSuchFieldError unused36) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_RECORDING_STOPPED.ordinal()] = 37;
            } catch (NoSuchFieldError unused37) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_START_MONITOR_ZOOM.ordinal()] = 38;
            } catch (NoSuchFieldError unused38) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_STOP_MONITOR_ZOOM.ordinal()] = 39;
            } catch (NoSuchFieldError unused39) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_CHANGE_ZOOM_RATIO.ordinal()] = 40;
            } catch (NoSuchFieldError unused40) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_RECORDING_STARTED.ordinal()] = 41;
            } catch (NoSuchFieldError unused41) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_RECORD_READY.ordinal()] = 42;
            } catch (NoSuchFieldError unused42) {
            }
            try {
                f268xa48205ac[DeviceTransitterEvent.EVENT_ON_RECORDING_ERROR.ordinal()] = 43;
            } catch (NoSuchFieldError unused43) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeTo(DeviceState deviceState) {
        if (this.mCurrentState.equalsState(deviceState) || (deviceState instanceof DeviceStateNone)) {
            return;
        }
        CamLog.m77d("changed state from:" + this.mCurrentState.getName() + ", to:" + deviceState.getName());
        this.mCurrentState.exit(this.mDeviceStateContext);
        this.mCurrentState = deviceState;
        deviceState.entry(this.mDeviceStateContext);
    }

    void updateCaptureRequestHolder(CaptureRequestHolder captureRequestHolder) {
        this.mCopiedCaptureRequestHolder = captureRequestHolder.deepCopy();
    }
}
