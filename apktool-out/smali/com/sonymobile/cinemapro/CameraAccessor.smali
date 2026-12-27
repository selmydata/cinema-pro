.class public interface abstract Lcom/sonymobile/cinemapro/CameraAccessor;
.super Ljava/lang/Object;
.source "CameraAccessor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;,
        Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;,
        Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;,
        Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;
    }
.end annotation


# virtual methods
.method public abstract canStopRecording()Z
.end method

.method public abstract changeZoomRatio([FZ)V
.end method

.method public abstract checkGrabAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
.end method

.method public abstract checkRecordingAvailable()Lcom/sonymobile/cinemapro/CameraAccessor$CaptureAvailableState;
.end method

.method public abstract getCurrentStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;
.end method

.method public abstract getMinRecordingFileSize()J
.end method

.method public abstract getStorage()Lcom/sonyericsson/cameracommon/storage/Storage;
.end method

.method public abstract getUserSettings()Lcom/sonymobile/cinemapro/setting/UserSettings;
.end method

.method public abstract isAwbLocked()Z
.end method

.method public abstract isPreviewStateReady()Z
.end method

.method public abstract notifyRecordButtonState(Lcom/sonymobile/cinemapro/view/fragment/RecordControlFrameFragment$RecordButtonState;)V
.end method

.method public abstract registerAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
.end method

.method public abstract registerCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
.end method

.method public abstract registerFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
.end method

.method public abstract registerHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
.end method

.method public abstract registerPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
.end method

.method public abstract registerProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
.end method

.method public abstract registerProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V
.end method

.method public abstract registerRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
.end method

.method public abstract registerSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
.end method

.method public abstract registerStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
.end method

.method public abstract registerSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
.end method

.method public abstract registerWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
.end method

.method public abstract registerWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
.end method

.method public abstract registerZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
.end method

.method public abstract requestCapture(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureCallback;)V
.end method

.method public abstract requestClearFocus()V
.end method

.method public abstract requestForceTouchFocusMode()V
.end method

.method public abstract requestLaunchRecallSettingsActivity()V
.end method

.method public abstract requestLaunchSaveSettingsActivity()V
.end method

.method public abstract requestNotifyTouchedPosition(Landroid/graphics/Rect;)V
.end method

.method public abstract requestPrepareWbCustom()V
.end method

.method public abstract requestProjectPickerActivity()V
.end method

.method public abstract requestStartHistogramMonitoring()V
.end method

.method public abstract requestStartRecording(Lcom/sonymobile/cinemapro/common/util/project/ProjectInfo;)V
.end method

.method public abstract requestStartWbCustom()V
.end method

.method public abstract requestStartZoomChangeMonitoring()V
.end method

.method public abstract requestStopHistogramMonitoring()V
.end method

.method public abstract requestStopRecording()V
.end method

.method public abstract requestStopWbCustom()V
.end method

.method public abstract requestStopZoomChangeMonitoring()V
.end method

.method public abstract requestSwitchAwbLock(Z)V
.end method

.method public abstract requestSwitchCamera()V
.end method

.method public abstract setMarkInFlag(Z)V
.end method

.method public abstract unregisterAwbLockStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$AwbLockStateChangedListener;)V
.end method

.method public abstract unregisterCaptureSessionListener(Lcom/sonymobile/cinemapro/CameraAccessor$CaptureSessionListener;)V
.end method

.method public abstract unregisterFocusInfoCallback(Lcom/sonymobile/cinemapro/CameraAccessor$FocusInfoCallback;)V
.end method

.method public abstract unregisterHistogramChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$HistogramChangedListener;)V
.end method

.method public abstract unregisterPoseRotationListener(Lcom/sonymobile/cinemapro/CameraAccessor$PoseRotationListener;)V
.end method

.method public abstract unregisterProjectInfoListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProjectInfoListener;)V
.end method

.method public abstract unregisterProperExposureGapChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;)V
.end method

.method public abstract unregisterRecordingEventListener(Lcom/sonymobile/cinemapro/CameraAccessor$RecordingEventListener;)V
.end method

.method public abstract unregisterSettingValueChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$SettingValueChangedListener;)V
.end method

.method public abstract unregisterStorageStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$StorageStateChangedListener;)V
.end method

.method public abstract unregisterSwitchCameraListener(Lcom/sonymobile/cinemapro/CameraAccessor$SwitchCameraListener;)V
.end method

.method public abstract unregisterWbCustomPrepareStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomPrepareStateChangedListener;)V
.end method

.method public abstract unregisterWbCustomStateChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$WbCustomStateChangedListener;)V
.end method

.method public abstract unregisterZoomChangedListener(Lcom/sonymobile/cinemapro/CameraAccessor$ZoomChangedListener;)V
.end method
