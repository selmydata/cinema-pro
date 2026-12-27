.class public interface abstract Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;
.super Ljava/lang/Object;
.source "IDeviceStateMachineCallback.java"


# virtual methods
.method public abstract onCameraOtherErrorDetected(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V
.end method

.method public abstract onCaptureRequested()V
.end method

.method public abstract onCaptureStarted()V
.end method

.method public abstract onClosed(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onClosing(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onConfigured(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/hardware/camera2/CameraCaptureSession;)V
.end method

.method public abstract onDisconnected(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onError(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;I)V
.end method

.method public abstract onFaceDetected(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;ZZZZ)V
.end method

.method public abstract onFaceDetectionStarted()V
.end method

.method public abstract onFaceDetectionStopped()V
.end method

.method public abstract onFocusRangeChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;)V
.end method

.method public abstract onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
.end method

.method public abstract onObjectTracked(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;)V
.end method

.method public abstract onObjectTrackingRunning(Z)V
.end method

.method public abstract onOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onOpening(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V
.end method

.method public abstract onPreviewStarted(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
.end method

.method public abstract onRecordError(II)V
.end method

.method public abstract onRecordFinished(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
.end method

.method public abstract onRecordProgress(J)V
.end method

.method public abstract onStartRecordingFailed()V
.end method

.method public abstract onUpdatedCaptureRequestHolder(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/hardware/camera2/CaptureRequest$Key<",
            "TT;>;TT;)V"
        }
    .end annotation
.end method

.method public abstract onWbStatusChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V
.end method

.method public abstract onZoomRatioChanged(F)V
.end method
