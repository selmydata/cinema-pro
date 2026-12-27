package com.sonymobile.cinemapro.device.state;

import android.hardware.camera2.CameraCaptureSession;
import android.hardware.camera2.CaptureRequest;
import com.sonyericsson.cameracommon.storage.RequestFactory;
import com.sonymobile.cinemapro.device.CameraDeviceHandler;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.recorder.RecorderController;

/* JADX INFO: loaded from: classes.dex */
public interface IDeviceStateMachineCallback {
    void onCameraOtherErrorDetected(CameraDeviceHandler.CameraSessionId cameraSessionId, CameraDeviceHandler.ErrorCode errorCode);

    void onCaptureRequested();

    void onCaptureStarted();

    void onClosed(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onClosing(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onConfigured(CameraDeviceHandler.CameraSessionId cameraSessionId, CameraCaptureSession cameraCaptureSession);

    void onDisconnected(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onError(CameraDeviceHandler.CameraSessionId cameraSessionId, int i);

    void onFaceDetected(CaptureResultNotifier.FaceDetectionResult faceDetectionResult, boolean z, boolean z2, boolean z3, boolean z4);

    void onFaceDetectionStarted();

    void onFaceDetectionStopped();

    void onFocusRangeChanged(CaptureResultNotifier.FocusRangeResult focusRangeResult);

    void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult);

    void onObjectTracked(CaptureResultNotifier.ObjectTrackingResult objectTrackingResult);

    void onObjectTrackingRunning(boolean z);

    void onOpened(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onOpening(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onPoseRotationChanged(CaptureResultNotifier.PoseRotationResult poseRotationResult);

    void onPreviewStarted(CameraDeviceHandler.CameraSessionId cameraSessionId);

    void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult);

    void onRecordError(int i, int i2);

    void onRecordFinished(RecorderController.Result result, RequestFactory.VideoSavingRequestBuilder videoSavingRequestBuilder);

    void onRecordProgress(long j);

    void onStartRecordingFailed();

    <T> void onUpdatedCaptureRequestHolder(CaptureRequest.Key<T> key, T t);

    void onWbStatusChanged(CaptureResultNotifier.WbCustomStatusResult wbCustomStatusResult);

    void onZoomRatioChanged(float f);
}
