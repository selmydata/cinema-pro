.class public abstract Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;
.super Lcom/sonymobile/cinemapro/device/state/DeviceState;
.source "DeviceStateVideoBase.java"


# static fields
.field private static mIntelligentActiveFlushRequested:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceState;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private flushRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 2

    .line 650
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    .line 651
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    .line 652
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object v0

    .line 653
    const-string v1, "intelligent_active"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 654
    invoke-virtual {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTrigger(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;IZ)V

    :cond_0
    return-void
.end method

.method private stopOnCameraError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 1

    .line 490
    :try_start_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getVideoRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->stopOnCameraError()V
    :try_end_0
    .catch Lcom/sonymobile/cinemapro/recorder/RecorderException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 492
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Stop recording by Camera error fail."

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 493
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    .line 492
    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :goto_0
    return-void
.end method


# virtual methods
.method protected varargs changeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 5

    const/4 v0, 0x0

    .line 106
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    .line 107
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 109
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    .line 110
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v3

    .line 112
    invoke-virtual {p0, v2, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->get1x1RectOnActiveArrayCoordinate(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;II)Landroid/graphics/Rect;

    move-result-object p2

    .line 113
    iget v0, p2, Landroid/graphics/Rect;->left:I

    iget v2, p2, Landroid/graphics/Rect;->top:I

    iget v4, p2, Landroid/graphics/Rect;->right:I

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v0, v2, v4, p2}, [I

    move-result-object p2

    .line 115
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 116
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 115
    invoke-virtual {v3, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 117
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_FACE_SELECT_TRIGGER_AREA:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v3, v0, p2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/4 p2, 0x0

    .line 119
    invoke-virtual {p0, p1, v3, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method protected doCapture(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;I)V
    .locals 0

    return-void
.end method

.method public varargs handleChangeZoomRatio(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 13

    const/4 v0, 0x0

    .line 675
    aget-object v1, p2, v0

    check-cast v1, [F

    const/4 v2, 0x1

    .line 676
    aget-object p2, p2, v2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    .line 678
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v3

    iget-object v3, v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    instance-of v3, v3, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-eqz v3, :cond_0

    return-void

    .line 683
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 684
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v4

    .line 685
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v5

    const/4 v6, 0x2

    .line 687
    new-array v6, v6, [Landroid/view/Surface;

    aput-object v4, v6, v0

    aput-object v5, v6, v2

    .line 688
    new-array v7, v2, [Landroid/view/Surface;

    aput-object v5, v7, v0

    .line 689
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v5

    .line 690
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v8

    .line 692
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v9

    invoke-virtual {v8, v9}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v9

    .line 694
    array-length v10, v1

    const/4 v11, 0x3

    if-le v10, v2, :cond_3

    move p2, v0

    .line 696
    :goto_0
    array-length v10, v1

    if-ge p2, v10, :cond_6

    .line 697
    sget-object v10, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureRequest$Key;

    aget v12, v1, p2

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual {v5, v10, v12}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 699
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->isRecording()Z

    move-result v10

    if-nez v10, :cond_1

    .line 701
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v10

    new-array v12, v2, [Landroid/view/Surface;

    aput-object v4, v12, v0

    .line 700
    invoke-virtual {v5, v10, v2, v12}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v10

    goto :goto_2

    .line 708
    :cond_1
    rem-int/lit8 v10, p2, 0x2

    if-ne v10, v2, :cond_2

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v10

    const/16 v12, 0x3c

    if-ne v10, v12, :cond_2

    move-object v10, v7

    goto :goto_1

    :cond_2
    move-object v10, v6

    .line 716
    :goto_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v12

    invoke-virtual {v12}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v12

    .line 715
    invoke-virtual {v5, v12, v11, v10}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v10

    .line 720
    :goto_2
    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 724
    :cond_3
    sget-object v9, Landroid/hardware/camera2/CaptureRequest;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureRequest$Key;

    aget v1, v1, v0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v5, v9, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 726
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->isRecording()Z

    move-result p0

    if-nez p0, :cond_4

    .line 728
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    new-array p2, v2, [Landroid/view/Surface;

    aput-object v4, p2, v0

    .line 727
    invoke-virtual {v5, p0, v2, p2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    goto :goto_3

    :cond_4
    if-eqz p2, :cond_5

    move-object v6, v7

    .line 739
    :cond_5
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p0

    .line 738
    invoke-virtual {v5, p0, v11, v6}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    .line 743
    :goto_3
    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 746
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_7

    .line 747
    const-string p0, "handleChangeZoomRatio : CaptureRequest cannot be created."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 751
    :cond_7
    invoke-virtual {v4}, Landroid/view/Surface;->isValid()Z

    move-result p0

    if-nez p0, :cond_8

    .line 752
    const-string p0, "handleChangeZoomRatio : previewSurface is invalid.(before performing capture)"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 758
    :cond_8
    :try_start_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p0

    if-le p0, v2, :cond_9

    .line 759
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 761
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    .line 762
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v0

    .line 759
    invoke-virtual {p0, v3, p2, v0}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurstRequests(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    goto :goto_5

    .line 764
    :cond_9
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object p0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 765
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/hardware/camera2/CaptureRequest;

    .line 766
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 767
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v1

    .line 764
    invoke-virtual {p0, p2, v0, v1}, Landroid/hardware/camera2/CameraCaptureSession;->captureSingleRequest(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception p0

    .line 788
    const-string p1, "Failed in handleChangeZoomRatio."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_5

    :catch_1
    move-exception p0

    .line 770
    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 771
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_4

    .line 773
    :cond_a
    invoke-virtual {v4}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-nez p1, :cond_b

    .line 774
    const-string p0, "handleChangeZoomRatio : mPreviewSurface is invalid.(after performing capture)"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_5

    .line 777
    :cond_b
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Failed in handleChangeZoomRatio by CameraAccessException. Reason:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 780
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 772
    :cond_c
    :goto_4
    const-string p1, "Failed in handleChangeZoomRatio"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_5
    return-void
.end method

.method public varargs handleOnRecordingStopped(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 833
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->flushRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    .line 805
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    .line 806
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setFocusResultChecker()Z

    .line 807
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 808
    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 809
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStartMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 667
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setZoomChecker()Z

    return-void
.end method

.method public varargs handleStopFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    .line 817
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p2

    .line 818
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object p2

    .line 819
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v0

    .line 820
    const-string v1, "continuous-video"

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 821
    sget-object p2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x2

    .line 822
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 821
    invoke-virtual {v0, p2, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 824
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFocusResultChecker()Z

    const/4 p2, 0x0

    .line 825
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopMonitorZoom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 797
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeZoomChecker()Z

    return-void
.end method

.method protected isRecording()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method protected repeatingRequestForRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V
    .locals 18

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 130
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v3

    .line 131
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v4

    const/4 v0, 0x2

    .line 133
    new-array v0, v0, [Landroid/view/Surface;

    const/4 v5, 0x0

    aput-object v3, v0, v5

    const/4 v6, 0x1

    aput-object v4, v0, v6

    .line 135
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v7

    .line 136
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v8

    .line 137
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v9

    invoke-virtual {v9, v8}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v9

    .line 139
    sget-object v10, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v11, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 140
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v12

    .line 141
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v13

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v14

    .line 140
    invoke-virtual {v11, v12, v13, v14, v6}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;

    move-result-object v11

    .line 139
    invoke-virtual {v7, v10, v11}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 143
    sget-object v10, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v11, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 144
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFrameDuration()J

    move-result-wide v12

    invoke-virtual {v11, v12, v13, v6}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFrameDuration(JZ)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    .line 143
    invoke-virtual {v7, v10, v11}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 146
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v10

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v10

    const/4 v11, 0x3

    .line 149
    invoke-virtual {v7, v10, v11, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    if-nez v0, :cond_1

    .line 155
    const-string v0, "SetRecordingRequestTask : CaptureRequest cannot be created. mCaptureSurface is not null."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 158
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    if-eqz v2, :cond_0

    .line 160
    invoke-virtual/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 161
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    :cond_0
    return-void

    .line 166
    :cond_1
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 167
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v13

    iget-object v13, v13, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-nez v13, :cond_2

    .line 169
    const-string v0, "CaptureSession is not set. need to create capture session."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 173
    :cond_2
    sget-object v14, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v15

    invoke-virtual {v14, v15}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v14

    if-eqz v14, :cond_5

    .line 174
    sget-boolean v9, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v9, :cond_3

    const-string v9, ">=120FPS : ([P,V],V,V,V)"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 177
    :cond_3
    :try_start_0
    move-object v9, v13

    check-cast v9, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    .line 178
    invoke-virtual {v9, v0}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object v12
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 186
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v9

    if-nez v9, :cond_4

    .line 187
    const-string v0, "SetRepeatingRequestTask : Preview surface is not valid, so the request is refused."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_2

    .line 190
    :cond_4
    throw v0

    :catch_1
    move-exception v0

    .line 180
    const-string v2, "SetRecordingRequestTask: Failed to create high speed Request list."

    invoke-static {v2, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    invoke-virtual/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 183
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    return-void

    .line 194
    :cond_5
    new-array v14, v6, [Landroid/view/Surface;

    aput-object v4, v14, v5

    .line 195
    invoke-virtual {v7, v10, v11, v14}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v10

    if-nez v10, :cond_6

    .line 200
    const-string v0, "SetRecordingRequestTask : CaptureRequest cannot be created. mRecordingSurface is not null."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->i([Ljava/lang/String;)V

    .line 202
    invoke-virtual/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 203
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    return-void

    .line 210
    :cond_6
    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v9

    int-to-double v14, v9

    const-wide/high16 v16, 0x403e000000000000L    # 30.0

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-int v9, v14

    move v14, v5

    :goto_0
    if-ge v14, v9, :cond_8

    if-nez v14, :cond_7

    move-object v15, v0

    goto :goto_1

    :cond_7
    move-object v15, v10

    .line 213
    :goto_1
    invoke-interface {v12, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_0

    .line 219
    :cond_8
    :goto_2
    :try_start_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_9

    new-array v0, v6, [Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "T1 setRepeatingBurst uptimeMillis:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    aput-object v9, v0, v5

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 221
    :cond_9
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 222
    invoke-virtual {v1, v6, v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback(ZZ)Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    move-result-object v6

    .line 220
    invoke-virtual {v13, v12, v0, v6}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurstRequests(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    .line 223
    invoke-virtual {v1, v7}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 224
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_12

    .line 225
    invoke-interface {v12, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest;

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_2

    goto/16 :goto_5

    :catch_2
    move-exception v0

    .line 255
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    if-eqz v2, :cond_a

    .line 257
    invoke-virtual/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 258
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    .line 260
    :cond_a
    const-string v1, "Failed in setRepeatingRequest."

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto/16 :goto_5

    :catch_3
    move-exception v0

    .line 228
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result v5

    const-string v6, "Failed in setRepeatingRequest"

    if-eqz v5, :cond_b

    .line 229
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 230
    :cond_b
    invoke-static {v6, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 232
    :cond_c
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result v5

    if-eqz v5, :cond_e

    .line 233
    invoke-static {v6, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_d
    :goto_3
    move-object/from16 v3, p0

    goto :goto_4

    .line 234
    :cond_e
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v3

    if-nez v3, :cond_f

    .line 235
    const-string v0, "setRepeatingRequest : mPreviewSurface is invalid.(after performing set repeating request)"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_3

    .line 237
    :cond_f
    invoke-virtual {v4}, Landroid/view/Surface;->isValid()Z

    move-result v3

    if-nez v3, :cond_10

    .line 238
    const-string v0, "setRepeatingRequest : recordingSurface is invalid.(after performing set repeating request)"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_3

    .line 240
    :cond_10
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v3

    if-ne v3, v11, :cond_d

    .line 241
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed in setRepeatingRequest  by CameraAccessException. Reason:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 242
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 243
    invoke-virtual/range {p0 .. p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->isRecording()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 244
    invoke-direct/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->stopOnCameraError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 246
    :cond_11
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_ERROR:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    move-object/from16 v3, p0

    invoke-virtual {v3, v1, v8, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 249
    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    if-eqz v2, :cond_12

    .line 251
    invoke-virtual/range {p0 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 252
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    :cond_12
    :goto_5
    return-void
.end method

.method protected setCameraAudioRestriction(Landroid/hardware/camera2/CameraDevice;Z)V
    .locals 0

    if-eqz p2, :cond_0

    const/4 p0, 0x3

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 535
    :goto_0
    :try_start_0
    invoke-virtual {p1, p0}, Landroid/hardware/camera2/CameraDevice;->setCameraAudioRestriction(I)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 539
    const-string p1, "Failed in setCameraAudioRestriction."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method protected setIntelligentActiveTrigger(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;IZ)V
    .locals 16

    move-object/from16 v1, p1

    move/from16 v0, p2

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_0

    .line 560
    const-string v5, "start"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 561
    sput-boolean v3, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->mIntelligentActiveFlushRequested:Z

    goto :goto_0

    :cond_0
    if-ne v0, v2, :cond_2

    .line 563
    const-string v5, "flush"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 564
    sget-boolean v5, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->mIntelligentActiveFlushRequested:Z

    if-eqz v5, :cond_1

    .line 565
    const-string v0, "already flush"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 568
    :cond_1
    sput-boolean v4, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->mIntelligentActiveFlushRequested:Z

    .line 571
    :cond_2
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v5

    .line 572
    sget-object v6, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_INTELLIGENT_ACTIVE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 573
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 572
    invoke-virtual {v5, v6, v7}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 575
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v6

    .line 576
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v7

    .line 577
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v8

    invoke-virtual {v8}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v8

    .line 578
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v9

    invoke-virtual {v9}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v9

    .line 579
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v10

    .line 581
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v11

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v11

    .line 582
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v12

    invoke-virtual {v12, v11}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v11

    if-ne v0, v4, :cond_3

    move v0, v4

    goto :goto_1

    :cond_3
    move v0, v3

    .line 585
    :goto_1
    sget-object v12, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v13, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 586
    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v14

    .line 587
    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v15

    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v2

    .line 586
    invoke-virtual {v13, v14, v15, v2, v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;

    move-result-object v2

    .line 585
    invoke-virtual {v5, v12, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 588
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v12, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 589
    invoke-virtual {v11}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFrameDuration()J

    move-result-wide v13

    invoke-virtual {v12, v13, v14, v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFrameDuration(JZ)J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 588
    invoke-virtual {v5, v2, v0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/4 v0, 0x3

    if-eqz p3, :cond_4

    .line 593
    const-string v2, "Video surface only."

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 594
    new-array v2, v4, [Landroid/view/Surface;

    aput-object v9, v2, v3

    invoke-virtual {v5, v6, v0, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    goto :goto_2

    :cond_4
    const/4 v2, 0x2

    .line 599
    new-array v2, v2, [Landroid/view/Surface;

    aput-object v8, v2, v3

    aput-object v9, v2, v4

    .line 600
    sget-boolean v9, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v9, :cond_5

    const-string v9, "Preview surface is valid."

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 601
    :cond_5
    invoke-virtual {v5, v6, v0, v2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    :goto_2
    if-nez v0, :cond_6

    .line 608
    const-string v0, "SetOneTimeRequestTask : CaptureRequest cannot be created."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 614
    :cond_6
    :try_start_0
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_7

    new-array v2, v4, [Ljava/lang/String;

    const-string v4, "capture()"

    aput-object v4, v2, v3

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 616
    :cond_7
    iget-object v2, v7, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 618
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    .line 619
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v4

    .line 616
    invoke-virtual {v2, v0, v3, v4}, Landroid/hardware/camera2/CameraCaptureSession;->captureSingleRequest(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    .line 620
    invoke-virtual {v1, v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 622
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_b

    .line 623
    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 644
    const-string v1, "Failed in SetOneTimeRequestTask."

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :catch_1
    move-exception v0

    .line 626
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 627
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_3

    .line 629
    :cond_8
    invoke-virtual {v8}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_9

    .line 630
    const-string v0, "SetOneTimeRequestTask : mPreviewSurface is invalid.(after performing capture)"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_4

    .line 633
    :cond_9
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed in SetOneTimeRequestTask by CameraAccessException. Reason:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 636
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 628
    :cond_a
    :goto_3
    const-string v1, "Failed in SetOneTimeRequestTask"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_b
    :goto_4
    return-void
.end method

.method protected setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 2

    const/4 v0, 0x3

    const/4 v1, 0x1

    .line 551
    invoke-virtual {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTrigger(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;IZ)V

    return-void
.end method

.method protected setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V
    .locals 11

    const-string p3, "T3 capture() uptimeMillis:"

    .line 291
    const-string v0, "setOneTimeRequest Process [IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 293
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v0

    .line 294
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    .line 295
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v2

    .line 296
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v3

    .line 297
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v4

    .line 298
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v5

    if-nez v3, :cond_0

    .line 301
    const-string p0, "SetOneTimeRequestTask : mPreviewSurface is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 304
    :cond_0
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v6

    if-nez v6, :cond_1

    .line 305
    const-string p0, "SetOneTimeRequestTask : mPreviewSurface is invalid.(before creating capture request)"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    :cond_1
    if-eqz v2, :cond_e

    .line 311
    iget-object v6, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-nez v6, :cond_2

    goto/16 :goto_5

    .line 316
    :cond_2
    iget-object v6, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v6, :cond_4

    iget-object v6, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 317
    invoke-virtual {v6}, Landroid/hardware/camera2/params/OutputConfiguration;->getSurface()Landroid/view/Surface;

    move-result-object v6

    if-nez v6, :cond_4

    .line 318
    iget-object v6, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-virtual {v6, v3}, Landroid/hardware/camera2/params/OutputConfiguration;->addSurface(Landroid/view/Surface;)V

    .line 320
    :try_start_0
    iget-object v6, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    new-array v9, v8, [Landroid/hardware/camera2/params/OutputConfiguration;

    iget-object v10, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    aput-object v10, v9, v7

    .line 321
    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 320
    invoke-virtual {v6, v9}, Landroid/hardware/camera2/CameraCaptureSession;->finalizeOutputConfigurations(Ljava/util/List;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, 0x0

    .line 332
    iput-object v1, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    goto :goto_0

    .line 323
    :catch_0
    const-string p2, "SetOneTimeRequestTask: finalizeOutputConfigurations failed."

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 325
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->isRecording()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 326
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->stopOnCameraError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 328
    :cond_3
    sget-object p2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_ERROR:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, v1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    return-void

    .line 335
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->isRecording()Z

    move-result p0

    if-nez p0, :cond_5

    .line 336
    new-array p0, v8, [Landroid/view/Surface;

    aput-object v3, p0, v7

    invoke-virtual {p2, v0, v8, p0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    goto :goto_1

    :cond_5
    const/4 p0, 0x2

    .line 341
    new-array p0, p0, [Landroid/view/Surface;

    aput-object v3, p0, v7

    aput-object v4, p0, v8

    const/4 v1, 0x3

    .line 342
    invoke-virtual {p2, v0, v1, p0}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    :goto_1
    if-nez p0, :cond_6

    .line 349
    const-string p0, "SetOneTimeRequestTask : CaptureRequest cannot be created."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 354
    :cond_6
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_7

    .line 355
    const-string p0, "SetOneTimeRequestTask : mPreviewSurface is invalid.(before performing capture)"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 361
    :cond_7
    :try_start_1
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_8

    new-array v0, v8, [Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    aput-object p3, v0, v7

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 362
    :cond_8
    iget-object p3, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    instance-of p3, p3, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-eqz p3, :cond_9

    .line 364
    iget-object p3, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    check-cast p3, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    .line 366
    invoke-virtual {p3, p0}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object p3

    .line 367
    iget-object v0, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 369
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 370
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v2

    .line 367
    invoke-virtual {v0, p3, v1, v2}, Landroid/hardware/camera2/CameraCaptureSession;->captureBurstRequests(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    goto :goto_2

    .line 372
    :cond_9
    iget-object p3, v2, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 374
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 375
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v1

    .line 372
    invoke-virtual {p3, p0, v0, v1}, Landroid/hardware/camera2/CameraCaptureSession;->captureSingleRequest(Landroid/hardware/camera2/CaptureRequest;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    .line 377
    :goto_2
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 378
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_d

    .line 379
    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_4

    :catch_1
    move-exception p0

    .line 400
    const-string p1, "Failed in SetOneTimeRequestTask."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4

    :catch_2
    move-exception p0

    .line 382
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 383
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result p1

    if-eqz p1, :cond_a

    goto :goto_3

    .line 385
    :cond_a
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result p1

    if-nez p1, :cond_b

    .line 386
    const-string p0, "SetOneTimeRequestTask : mPreviewSurface is invalid.(after performing capture)"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_4

    .line 389
    :cond_b
    new-instance p1, Ljava/lang/RuntimeException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Failed in SetOneTimeRequestTask by CameraAccessException. Reason:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 392
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 384
    :cond_c
    :goto_3
    const-string p1, "Failed in SetOneTimeRequestTask"

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 403
    :cond_d
    :goto_4
    const-string p0, "setOneTimeRequest Process [OUT]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 312
    :cond_e
    :goto_5
    const-string p0, "CaptureSessionInfo or CaptureSession is null"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method

.method protected setRepeatingRequestFlushRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 13

    .line 414
    const-string v0, "setRepeatingRequest : mRecordingSurface is invalid.(after performing set repeating request)"

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v1

    .line 415
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v2

    .line 416
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v3

    .line 417
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v4

    iget-object v4, v4, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-nez v4, :cond_0

    .line 419
    const-string p0, "CaptureSession is not set. need to create capture session."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v5, 0x2

    const/4 v6, 0x1

    .line 423
    invoke-virtual {p0, p1, v5, v6}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTrigger(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;IZ)V

    .line 428
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v5

    .line 429
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v7

    invoke-virtual {v7, v5}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v5

    .line 432
    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v8, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 433
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v9

    .line 434
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v10

    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v11

    const/4 v12, 0x0

    .line 433
    invoke-virtual {v8, v9, v10, v11, v12}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;

    move-result-object v8

    .line 432
    invoke-virtual {v1, v7, v8}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 435
    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v8, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 436
    invoke-virtual {v5}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFrameDuration()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10, v12}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFrameDuration(JZ)J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    .line 435
    invoke-virtual {v1, v7, v5}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 438
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 439
    new-array v7, v6, [Landroid/view/Surface;

    aput-object v3, v7, v12

    const/4 v8, 0x3

    invoke-virtual {v1, v2, v8, v7}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v2

    .line 443
    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 446
    :try_start_0
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v2, :cond_1

    new-array v2, v6, [Ljava/lang/String;

    const-string v6, "setRepeatingBurstRequests for iAct: ([V])"

    aput-object v6, v2, v12

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 450
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    .line 451
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v6

    .line 448
    invoke-virtual {v4, v5, v2, v6}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurstRequests(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    .line 452
    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 453
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_5

    .line 454
    invoke-interface {v5, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/CaptureRequest;

    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    .line 473
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-nez v2, :cond_2

    .line 474
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 477
    :cond_2
    const-string v0, "Failed in setRepeatingRequest."

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 479
    :goto_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 480
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    goto :goto_2

    :catch_1
    move-exception v1

    .line 461
    invoke-virtual {v3}, Landroid/view/Surface;->isValid()Z

    move-result v2

    if-nez v2, :cond_3

    .line 462
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_1

    .line 464
    :cond_3
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v0

    if-ne v0, v8, :cond_4

    .line 465
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Failed in setRepeatingRequest  by CameraAccessException. Reason:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 466
    invoke-virtual {v1}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 465
    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 467
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {p0, p1, v0, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    .line 470
    :cond_4
    :goto_1
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 471
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    :cond_5
    :goto_2
    return-void
.end method

.method protected varargs startObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 5

    const/4 v0, 0x0

    .line 56
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    .line 57
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 59
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    .line 60
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v3

    .line 62
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setObjectTrackingResultChecker()Z

    .line 64
    invoke-virtual {p0, v2, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->get1x1RectOnActiveArrayCoordinate(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;II)Landroid/graphics/Rect;

    move-result-object p2

    .line 65
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 67
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 65
    invoke-virtual {v3, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 68
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER_AREA:Landroid/hardware/camera2/CaptureRequest$Key;

    iget v1, p2, Landroid/graphics/Rect;->left:I

    iget v2, p2, Landroid/graphics/Rect;->top:I

    iget v4, p2, Landroid/graphics/Rect;->right:I

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v1, v2, v4, p2}, [I

    move-result-object p2

    invoke-virtual {v3, v0, p2}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 75
    sget-object p2, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, p1, v3, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method protected stopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 502
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getVideoRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->stopAudioRecording()V

    return-void
.end method

.method protected varargs stopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    .line 86
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeObjectTrackingResultChecker()Z

    move-result p2

    if-nez p2, :cond_1

    .line 87
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "ObjectTracking is already stopped."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 91
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    .line 92
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x2

    .line 94
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 92
    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 95
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method protected stopRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 4

    .line 511
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getVideoRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object v0

    if-nez v0, :cond_1

    .line 513
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "Recorder doesn\'t exists, so this request is refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 518
    :cond_1
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invoked recording:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->isRecording()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " paused:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 519
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->isPaused()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 518
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 521
    :cond_2
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->isRecording()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_4

    :cond_3
    const/4 v1, 0x1

    .line 523
    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "invoke Recorder.stop."

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 524
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->stop()V

    .line 525
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->setCameraAudioRestriction(Landroid/hardware/camera2/CameraDevice;Z)V
    :try_end_0
    .catch Lcom/sonymobile/cinemapro/recorder/RecorderException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    return-void

    .line 527
    :catch_0
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "stopRecording():[Failed to stop MediaRecorder.]"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
