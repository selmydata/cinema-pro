package com.sonymobile.cinemapro;

import android.graphics.Rect;
import com.sonyericsson.cameracommon.storage.Storage;
import com.sonymobile.cinemapro.common.util.project.ProjectInfo;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.view.fragment.RecordControlFrameFragment;

/* JADX INFO: loaded from: classes.dex */
public interface CameraAccessor {

    public interface AwbLockStateChangedListener {
        void onAwbLockStateChanged();
    }

    public interface CaptureCallback {
        void onCaptureCompleted();

        void onCaptureFailed();
    }

    public interface CaptureSessionListener {
        void onCaptureRequested();
    }

    public interface FocusInfoCallback {
        void onFocusRangeChanged(int i, boolean z);
    }

    public interface HistogramChangedListener {
        void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult);
    }

    public interface PoseRotationListener {
        void onPoseRotationChanged(CaptureResultNotifier.PoseRotationResult poseRotationResult, CameraInfo.CameraId cameraId);
    }

    public interface ProjectInfoListener {
        void onProjectLoadCompleted(ProjectInfo projectInfo);

        void onProjectLoadFailed();

        void onProjectLoadStarted();

        void onProjectUpdated(ProjectInfo projectInfo);
    }

    public interface ProperExposureGapChangedListener {
        void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult);
    }

    public interface RecordingEventListener {
        void onMaxDurationReached();

        void onMaxFileSizeReached();

        void onRecordingFailed();

        void onRecordingProgressChanged(long j);

        void onStartRecording();

        void onStopRecording();
    }

    public interface SettingValueChangedListener {
        void onSettingChanged(UserSettingValue userSettingValue);
    }

    public interface StorageStateChangedListener {
        void onStorageUnmounted();
    }

    public interface SwitchCameraListener {
        void onFinished();

        void onStarted();
    }

    public interface WbCustomPrepareStateChangedListener {
        void onWbCustomPrepareStateChanged(boolean z);
    }

    public interface WbCustomStateChangedListener {
        void onWbCustomStateChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult);
    }

    public interface ZoomChangedListener {
        void onZoomChanged(float f);
    }

    boolean canStopRecording();

    void changeZoomRatio(float[] fArr, boolean z);

    CaptureAvailableState checkGrabAvailable();

    CaptureAvailableState checkRecordingAvailable();

    StorageType getCurrentStorageType();

    long getMinRecordingFileSize();

    Storage getStorage();

    UserSettings getUserSettings();

    boolean isAwbLocked();

    boolean isPreviewStateReady();

    void notifyRecordButtonState(RecordControlFrameFragment.RecordButtonState recordButtonState);

    void registerAwbLockStateChangedListener(AwbLockStateChangedListener awbLockStateChangedListener);

    void registerCaptureSessionListener(CaptureSessionListener captureSessionListener);

    void registerFocusInfoCallback(FocusInfoCallback focusInfoCallback);

    void registerHistogramChangedListener(HistogramChangedListener histogramChangedListener);

    void registerPoseRotationListener(PoseRotationListener poseRotationListener);

    void registerProjectInfoListener(ProjectInfoListener projectInfoListener);

    void registerProperExposureGapChangedListener(ProperExposureGapChangedListener properExposureGapChangedListener);

    void registerRecordingEventListener(RecordingEventListener recordingEventListener);

    void registerSettingValueChangedListener(SettingValueChangedListener settingValueChangedListener);

    void registerStorageStateChangedListener(StorageStateChangedListener storageStateChangedListener);

    void registerSwitchCameraListener(SwitchCameraListener switchCameraListener);

    void registerWbCustomPrepareStateChangedListener(WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener);

    void registerWbCustomStateChangedListener(WbCustomStateChangedListener wbCustomStateChangedListener);

    void registerZoomChangedListener(ZoomChangedListener zoomChangedListener);

    void requestCapture(CaptureCallback captureCallback);

    void requestClearFocus();

    void requestForceTouchFocusMode();

    void requestLaunchRecallSettingsActivity();

    void requestLaunchSaveSettingsActivity();

    void requestNotifyTouchedPosition(Rect rect);

    void requestPrepareWbCustom();

    void requestProjectPickerActivity();

    void requestStartHistogramMonitoring();

    void requestStartRecording(ProjectInfo projectInfo);

    void requestStartWbCustom();

    void requestStartZoomChangeMonitoring();

    void requestStopHistogramMonitoring();

    void requestStopRecording();

    void requestStopWbCustom();

    void requestStopZoomChangeMonitoring();

    void requestSwitchAwbLock(boolean z);

    void requestSwitchCamera();

    void setMarkInFlag(boolean z);

    void unregisterAwbLockStateChangedListener(AwbLockStateChangedListener awbLockStateChangedListener);

    void unregisterCaptureSessionListener(CaptureSessionListener captureSessionListener);

    void unregisterFocusInfoCallback(FocusInfoCallback focusInfoCallback);

    void unregisterHistogramChangedListener(HistogramChangedListener histogramChangedListener);

    void unregisterPoseRotationListener(PoseRotationListener poseRotationListener);

    void unregisterProjectInfoListener(ProjectInfoListener projectInfoListener);

    void unregisterProperExposureGapChangedListener(ProperExposureGapChangedListener properExposureGapChangedListener);

    void unregisterRecordingEventListener(RecordingEventListener recordingEventListener);

    void unregisterSettingValueChangedListener(SettingValueChangedListener settingValueChangedListener);

    void unregisterStorageStateChangedListener(StorageStateChangedListener storageStateChangedListener);

    void unregisterSwitchCameraListener(SwitchCameraListener switchCameraListener);

    void unregisterWbCustomPrepareStateChangedListener(WbCustomPrepareStateChangedListener wbCustomPrepareStateChangedListener);

    void unregisterWbCustomStateChangedListener(WbCustomStateChangedListener wbCustomStateChangedListener);

    void unregisterZoomChangedListener(ZoomChangedListener zoomChangedListener);

    public enum CaptureAvailableState {
        AVAILABLE,
        UNAVAILABLE_UNKNOWN,
        UNAVAILABLE_CAMERA_NOT_PREPARE,
        UNAVAILABLE_CLIP_MAX_GRAB,
        UNAVAILABLE_CLIP_MAX_RECORD,
        UNAVAILABLE_INTERNAL_STORAGE_FULL,
        UNAVAILABLE_INTERNAL_STORAGE_REMOVED,
        UNAVAILABLE_SD_STORAGE_FULL,
        UNAVAILABLE_SD_STORAGE_REMOVED,
        UNAVAILABLE_CAPTURE_PREPARING,
        UNAVAILABLE_CAPTURING,
        UNAVAILABLE_PEAKING_ON;

        public boolean isAvailable() {
            return this == AVAILABLE;
        }
    }
}
