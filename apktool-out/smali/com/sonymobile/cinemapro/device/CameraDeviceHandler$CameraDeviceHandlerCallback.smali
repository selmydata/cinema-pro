.class public interface abstract Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "CameraDeviceHandlerCallback"
.end annotation


# virtual methods
.method public abstract onCameraActivated(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onCameraClosed(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onCameraOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end method

.method public abstract onCaptureRequested()V
.end method

.method public abstract onDeviceError()V
.end method

.method public abstract onFocusRangeChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;)V
.end method

.method public abstract onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
.end method

.method public abstract onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
.end method

.method public abstract onPreviewStarted()V
.end method

.method public abstract onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
.end method

.method public abstract onRecordError(II)V
.end method

.method public abstract onRecordFinished(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
.end method

.method public abstract onRecordProgress(J)V
.end method

.method public abstract onRecordingStarted(Z)V
.end method

.method public abstract onStartRecordingFailed()V
.end method

.method public abstract onTakePictureDone(Landroid/graphics/Bitmap;Lcom/sonymobile/cinemapro/device/CaptureSavingRequestHolder;)V
.end method

.method public abstract onWbStatusChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V
.end method

.method public abstract onZoomRatioChanged(F)V
.end method
