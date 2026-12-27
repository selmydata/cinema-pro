.class public abstract Lcom/sonymobile/cinemapro/device/state/DeviceState;
.super Ljava/lang/Object;
.source "DeviceState.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/state/IDeviceState;


# instance fields
.field private mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

.field private mStateName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    .line 49
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mStateName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected abortCaptures(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 232
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p0

    .line 233
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p1, :cond_0

    .line 235
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 239
    const-string p1, "abortCaptures() : Camera is already closed"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception p0

    .line 237
    const-string p1, "abortCaptures() : Failed to access camera"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method protected closeCamera(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 7

    .line 250
    const-string p0, "closeCamera Process [IN]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 252
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 253
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    .line 254
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v1

    .line 255
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v2

    .line 256
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v3

    .line 259
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v4

    invoke-interface {v4, v2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onClosing(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    .line 261
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 266
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;->onClosed(Landroid/hardware/camera2/CameraDevice;)V

    goto/16 :goto_3

    :cond_0
    if-nez v3, :cond_1

    .line 269
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 270
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->clearCameraDevice()V

    goto :goto_3

    .line 274
    :cond_1
    :try_start_0
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v4, :cond_3

    .line 275
    sget-boolean v4, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "captureSession.stopPreview() in closing"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 276
    :cond_2
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v4}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    .line 277
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    iput-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    :cond_3
    :goto_0
    iput-object v2, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 287
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureRequestDumper()V

    .line 288
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->releaseEncoder()V

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception v4

    .line 283
    :try_start_1
    const-string v5, "CloseCameraTask() : Failed by IllegalStateException"

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v4

    .line 280
    const-string v5, "CloseCameraTask() : Failed by CameraAccessException"

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 291
    :goto_1
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v4, :cond_4

    .line 293
    :try_start_2
    iget-object v4, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v4}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V
    :try_end_2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v4

    .line 297
    const-string v5, "abortCaptures() : Camera is already closed"

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :catch_3
    move-exception v4

    .line 295
    const-string v5, "abortCaptures() : Failed to access camera"

    invoke-static {v5, v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 300
    :cond_4
    :goto_2
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraDevice;->close()V

    .line 301
    iget-object v1, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v1, :cond_5

    .line 302
    iget-object v1, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 303
    iput-object v2, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 305
    :cond_5
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->clearCameraDevice()V

    .line 309
    :goto_3
    new-instance p1, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 310
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->putDefaultAll()Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p1

    .line 311
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 312
    new-instance p1, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;

    invoke-direct {p1, p0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;-><init>(Landroid/content/Context;)V

    .line 313
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->putDefaultAll()Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object p0

    .line 314
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 315
    invoke-static {}, Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;->getInstance()Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/util/CameraExtensionServiceUtil;->unBindService()V

    .line 316
    const-string p0, "closeCamera Process [OUT]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 286
    :goto_4
    iput-object v2, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 287
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureRequestDumper()V

    .line 288
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->releaseEncoder()V

    .line 289
    throw p0
.end method

.method protected createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V
    .locals 9

    .line 115
    const-string p0, "Failed in createCaptureSession, "

    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "createCaptureSession process [IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 116
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "executed request:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 119
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p2

    .line 120
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    .line 121
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v1

    .line 122
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v2

    .line 123
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v3

    .line 125
    invoke-virtual {v3, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v4

    if-nez v4, :cond_2

    .line 127
    const-string p0, "CameraParameter is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return-void

    :cond_2
    if-nez v1, :cond_3

    .line 133
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->createCaptureSessionInfo()V

    .line 134
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v1

    .line 137
    :cond_3
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureRequestDumper()V

    .line 139
    sget-object v5, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v5

    .line 140
    new-instance v6, Landroid/util/Size;

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewSize()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v7

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewSize()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-direct {v6, v7, v4}, Landroid/util/Size;-><init>(II)V

    .line 142
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_4

    .line 145
    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->createOutputConfiguration(Landroid/view/Surface;)V

    goto :goto_0

    .line 147
    :cond_4
    invoke-virtual {v1, v6}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->createOutputConfiguration(Landroid/util/Size;)V

    .line 149
    :goto_0
    iget-object v6, v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v6

    .line 153
    invoke-static {p3}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->setupRecordingSurface(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Landroid/view/Surface;

    move-result-object p3

    .line 152
    invoke-virtual {v6, v0, p3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setRecordingSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    .line 155
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p3

    invoke-virtual {p3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object p3

    if-eqz p3, :cond_d

    .line 158
    new-instance v0, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-direct {v0, p3}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 164
    iget-object p3, v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    const-string v0, "CreateCaptureSessionTask() : Failed by CameraAccessException"

    if-eqz p3, :cond_6

    .line 166
    :try_start_0
    iget-object p3, v1, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p3}, Landroid/hardware/camera2/CameraCaptureSession;->abortCaptures()V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p3

    .line 168
    invoke-static {v0, p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 170
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result v1

    if-nez v1, :cond_5

    .line 171
    const-string v1, "Failed in abortCaptures"

    invoke-virtual {p3}, Landroid/hardware/camera2/CameraAccessException;->getCause()Ljava/lang/Throwable;

    move-result-object p3

    invoke-static {v1, p3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 173
    :cond_5
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Failed in abortCaptures by CameraAccessException. Reason:"

    .line 174
    invoke-virtual {p3}, Landroid/hardware/camera2/CameraAccessException;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    :cond_6
    :goto_1
    const/4 p3, 0x1

    const/4 v1, 0x0

    .line 184
    :try_start_1
    new-instance v6, Landroid/hardware/camera2/params/SessionConfiguration;

    .line 187
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v7

    .line 188
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getConfigStateCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$ConfigStateCallback;

    move-result-object v8

    invoke-direct {v6, v5, v4, v7, v8}, Landroid/hardware/camera2/params/SessionConfiguration;-><init>(ILjava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$StateCallback;)V

    .line 190
    new-array v1, v1, [Landroid/view/Surface;

    .line 191
    invoke-virtual {p1, p3, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->createCaptureRequestHolder(I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p3

    .line 190
    invoke-virtual {v6, p3}, Landroid/hardware/camera2/params/SessionConfiguration;->setSessionParameters(Landroid/hardware/camera2/CaptureRequest;)V

    .line 192
    invoke-virtual {p2, v6}, Landroid/hardware/camera2/CameraDevice;->createCaptureSession(Landroid/hardware/camera2/params/SessionConfiguration;)V

    .line 193
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p2

    iget-object p2, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz p2, :cond_7

    .line 194
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p2

    iget-object p2, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {p2}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    .line 195
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p2

    const/4 p3, 0x0

    iput-object p3, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 197
    :cond_7
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto/16 :goto_3

    :catch_1
    move-exception p1

    if-eqz v2, :cond_8

    .line 217
    invoke-virtual {v2}, Landroid/view/Surface;->isValid()Z

    move-result p2

    if-nez p2, :cond_8

    if-eqz v5, :cond_8

    .line 221
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 223
    :cond_8
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p2, "Failed in createCaptureSession by IllegalStateException. Reason:"

    .line 224
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    :catch_2
    move-exception p1

    if-eqz v2, :cond_9

    if-eqz v5, :cond_9

    .line 211
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    .line 213
    :cond_9
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p2, "Failed in createCaptureSession by IllegalArgumentException. Reason:"

    .line 214
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p0

    :catch_3
    move-exception p0

    .line 199
    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 200
    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_2

    .line 203
    :cond_a
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Failed in createCaptureSession by CameraAccessException. Reason:"

    .line 204
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1

    .line 201
    :cond_b
    :goto_2
    const-string p1, "Failed in createCaptureSession"

    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 228
    :goto_3
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_c

    const-string p0, "createCaptureSession process [OUT]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_c
    return-void

    .line 161
    :cond_d
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "RecorderController does not create."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    return-void
.end method

.method public equalsState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)Z
    .locals 0

    .line 103
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public exit(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    return-void
.end method

.method protected get1x1RectOnActiveArrayCoordinate(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;II)Landroid/graphics/Rect;
    .locals 2

    .line 361
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getActiveArraySize(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Landroid/graphics/Rect;

    move-result-object p0

    add-int/lit8 p1, p2, 0x1

    add-int/lit8 v0, p3, 0x1

    .line 362
    invoke-virtual {p0, p1, v0}, Landroid/graphics/Rect;->contains(II)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 363
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, p2, p3, p1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 364
    :cond_0
    invoke-virtual {p0, p2, p3}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 365
    new-instance p0, Landroid/graphics/Rect;

    add-int/lit8 p1, p2, -0x1

    add-int/lit8 v0, p3, -0x1

    invoke-direct {p0, p1, v0, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0

    .line 367
    :cond_1
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    .line 368
    invoke-virtual {p0}, Landroid/graphics/Rect;->centerY()I

    move-result p0

    .line 369
    new-instance p2, Landroid/graphics/Rect;

    add-int/lit8 p3, p1, 0x1

    add-int/lit8 v0, p0, 0x1

    invoke-direct {p2, p1, p0, p3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p2
.end method

.method public getName()Ljava/lang/String;
    .locals 0

    .line 93
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mStateName:Ljava/lang/String;

    return-object p0
.end method

.method public getNextState()Lcom/sonymobile/cinemapro/device/state/DeviceState;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    if-nez v0, :cond_0

    .line 81
    const-string v0, "Next state is not set."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 82
    iput-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    .line 84
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    return-object p0
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 462
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleCameraOpen(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 454
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleCameraOpened(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 486
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleCaptureSessionConfigured(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 502
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleCaptureSessionReady(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 494
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 569
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleChangeZoomRatio(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 733
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleCreateSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 510
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 p1, 0x0

    .line 699
    aget-object p1, p2, p1

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x1

    .line 700
    aget-object p2, p2, v0

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 701
    new-instance v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {v0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 478
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleFinalize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 470
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleFinalizePreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p0, 0x0

    .line 534
    aget-object p0, p2, p0

    if-eqz p0, :cond_0

    .line 535
    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    .line 536
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_0
    return-void
.end method

.method public varargs handleInitialize(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 446
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleOnCaptureStarted(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 545
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 561
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleOnObjectTrackingLost(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 553
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleOnRecordingDone(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 683
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleOnRecordingStopped(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 765
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 651
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 593
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 749
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 629
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isHistogramSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 630
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setHistogramResultChecker()Z

    move-result p0

    if-nez p0, :cond_1

    .line 631
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "Histogram monitor is already running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 634
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeHistogramResultChecker()Z

    :cond_1
    :goto_0
    return-void
.end method

.method public varargs handleStartMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 609
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setPoseRotationResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 610
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "PoseRotation is already running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStartMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 725
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 577
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 518
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 659
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 709
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 667
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 601
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 757
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopHistogramMonitoring(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 643
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeHistogramResultChecker()Z

    return-void
.end method

.method public varargs handleStopMonitorPoseRotation(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 619
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removePoseRotationResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 620
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "PoseRotation is already stopped."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStopMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 741
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 585
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 526
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 675
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 717
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 691
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method protected outputLogOfInvalidState(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 2

    .line 56
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "This handle is invalid !!! Current State:["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 57
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->INSTANCE:Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;

    .line 58
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 57
    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/common/util/debug/DebugParameterUtils;->isDeviceStateTransitionRestrictEnabled(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 61
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 59
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected sendNotifyCaptureRequestHolderUpdated(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V
    .locals 0

    .line 387
    invoke-virtual {p2, p3, p4}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 388
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p3, p4}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onUpdatedCaptureRequestHolder(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    return-void
.end method

.method protected sendNotifyCaptureRequestHolderUpdated(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;",
            "Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;",
            "Ljava/util/Map<",
            "Landroid/hardware/camera2/CaptureRequest$Key;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 403
    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 404
    invoke-interface {p3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, p1, p2, v1, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceState;->sendNotifyCaptureRequestHolderUpdated(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V
    .locals 0

    .line 419
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->setOtherError()V

    .line 420
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p2, p3}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onCameraOtherErrorDetected(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    return-void
.end method

.method protected setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceState;->mNextState:Lcom/sonymobile/cinemapro/device/state/DeviceState;

    return-void
.end method

.method protected stopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Ljava/lang/Object;)V
    .locals 4

    .line 325
    const-string p0, "stopPreview Process [IN]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 327
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    .line 328
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p2

    if-eqz p2, :cond_2

    const/4 v0, 0x0

    .line 332
    :try_start_0
    iget-object v1, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-eqz v1, :cond_1

    .line 333
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "mCaptureSession.stopRepeating() in stopPreview"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 334
    :cond_0
    iget-object v1, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraCaptureSession;->stopRepeating()V

    .line 335
    iget-object v1, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    iput-object v1, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 340
    :cond_1
    :goto_0
    iput-object v0, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 341
    iput-object v0, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 342
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureRequestDumper()V

    .line 344
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p2

    invoke-virtual {p2, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    .line 345
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureResultHolder()V

    goto :goto_2

    :catchall_0
    move-exception v1

    goto :goto_1

    :catch_0
    move-exception v1

    .line 338
    :try_start_1
    const-string v2, "StopPreviewTask: Close session failed: "

    invoke-static {v2, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 340
    :goto_1
    iput-object v0, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 341
    iput-object v0, p2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 342
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureRequestDumper()V

    .line 344
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object p2

    invoke-virtual {p2, p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    .line 345
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->clearCaptureResultHolder()V

    .line 346
    throw v1

    .line 349
    :cond_2
    :goto_2
    const-string p0, "stopPreview Process [OUT]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method
