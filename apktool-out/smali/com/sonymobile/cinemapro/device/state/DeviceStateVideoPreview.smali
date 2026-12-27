.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;
.super Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;
.source "DeviceStateVideoPreview.java"


# instance fields
.field protected mIsStartRequested:Z

.field private mIsStopRequested:Z

.field private mNeedRepeatingRequestInEntry:Z

.field protected mSavingPrepareRecordingObjects:[Ljava/lang/Object;

.field private mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

.field private mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

.field private mSavingStopPreviewObject:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    .line 57
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;-><init>(Z)V

    return-void
.end method

.method constructor <init>(Z)V
    .locals 2

    .line 64
    const-string v0, "StateVideoPreview"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 47
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    .line 48
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingStopPreviewObject:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 49
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStopRequested:Z

    .line 50
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    .line 51
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStartRequested:Z

    .line 65
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mNeedRepeatingRequestInEntry:Z

    return-void
.end method

.method constructor <init>(Z[Ljava/lang/Object;ZLjava/lang/Object;Z)V
    .locals 1

    .line 76
    const-string v0, "StateVideoPreview"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 47
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    .line 77
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mNeedRepeatingRequestInEntry:Z

    .line 78
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    .line 79
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStartRequested:Z

    .line 80
    iput-object p4, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingStopPreviewObject:Ljava/lang/Object;

    .line 81
    iput-boolean p5, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStopRequested:Z

    return-void
.end method

.method private updateCameraStatus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 544
    :cond_0
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p0

    .line 545
    new-instance v0, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    .line 546
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    .line 547
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object p1, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->VIDEO_PREVIEW:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 548
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewSize()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 549
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoResolution;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoResolution;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 550
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxPreviewFps(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;-><init>(I)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 552
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object p0

    .line 551
    invoke-static {p0}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;->fromCameraParameter(Ljava/lang/String;)Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 553
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoRecordingFps;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoRecordingFps;-><init>(I)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 554
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;->fromCameraParameter(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;)V

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 556
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->publish()V

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 3

    .line 89
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStopRequested:Z

    if-eqz v0, :cond_0

    .line 90
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingStopPreviewObject:Ljava/lang/Object;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void

    .line 95
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;

    .line 96
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;-><init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    new-instance v1, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object v2, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->VIDEO_PREVIEW:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    .line 97
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;->publish()V

    .line 100
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mNeedRepeatingRequestInEntry:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 101
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    .line 103
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPrepareRecordingObjects:[Ljava/lang/Object;

    if-eqz v0, :cond_2

    .line 104
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 113
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleCaptureSessionReady(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 482
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->changeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleCreateSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 142
    aget-object v0, p2, v0

    check-cast v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    const/4 v1, 0x1

    .line 144
    aget-object p2, p2, v1

    check-cast p2, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    .line 146
    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighSpeedRecording()Z

    move-result v1

    if-nez v1, :cond_0

    .line 148
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 149
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingDeferredSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 151
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 152
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 154
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 155
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 158
    :cond_1
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    .line 159
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    :goto_0
    return-void
.end method

.method public varargs handleError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 564
    aget-object v0, p2, v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    .line 565
    aget-object p2, p2, v1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 567
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    .line 568
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 567
    invoke-interface {v1, p1, p2}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onError(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;I)V

    .line 569
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateError;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleEvfPrepared(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x0

    .line 121
    aget-object v0, p2, v0

    check-cast v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    const/4 v1, 0x1

    .line 122
    aget-object p2, p2, v1

    check-cast p2, Landroid/view/Surface;

    .line 125
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v1

    invoke-virtual {v1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 127
    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingPreviewSessionRequest:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;

    if-eqz p2, :cond_1

    .line 128
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mSavingRecordingProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->createVideoPreviewSession(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$PreviewSessionRequest;Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 130
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateWaitingSessionConfigured;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_0

    .line 133
    :cond_0
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "not set surface. id="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public varargs handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnObjectTrackingLost(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    .line 518
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->mIsStartRequested:Z

    invoke-direct {p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;-><init>(Z[Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleStartFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 381
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setFaceDetectionResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 382
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "FaceDetection is already running."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 348
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->startObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "Failed in setRepeatingRequest  by CameraAccessException. Reason:"

    const-string v4, "Failed in setRepeatingRequest by CameraAccessException. Reason:"

    const-string v5, "setRepeatingBurst() requestNum:"

    .line 186
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "repeatingRequest process [IN]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 188
    :cond_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getPreviewSurface()Landroid/view/Surface;

    move-result-object v6

    if-nez v6, :cond_2

    .line 190
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "Preview surface is not created, so the request is refused."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 194
    :cond_2
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v0

    const-string v7, "Preview surface is not valid, so the request is refused."

    if-nez v0, :cond_4

    .line 195
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_3

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void

    .line 201
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v0

    iget-object v8, v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    if-nez v8, :cond_5

    .line 203
    const-string v0, "CaptureSession is not set. need to create capture session."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void

    .line 207
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v9

    .line 208
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v10

    .line 209
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v0, :cond_9

    .line 212
    sget-object v13, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v14

    invoke-virtual {v13, v14}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v13

    if-nez v13, :cond_8

    .line 215
    :try_start_0
    invoke-virtual {v0, v6}, Landroid/hardware/camera2/params/OutputConfiguration;->addSurface(Landroid/view/Surface;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    .line 225
    :try_start_1
    new-array v13, v11, [Landroid/hardware/camera2/params/OutputConfiguration;

    aput-object v0, v13, v12

    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/hardware/camera2/CameraCaptureSession;->finalizeOutputConfigurations(Ljava/util/List;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v1

    if-nez v1, :cond_6

    .line 233
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return-void

    .line 236
    :cond_6
    throw v0

    .line 227
    :catch_1
    const-string v0, "finalizeOutputConfigurations failed."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 228
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    invoke-virtual {v1, v2, v9, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    return-void

    :catch_2
    move-exception v0

    move-object v1, v0

    .line 217
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_7

    .line 218
    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    return-void

    .line 221
    :cond_7
    throw v1

    .line 240
    :cond_8
    :goto_0
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;

    move-result-object v0

    const/4 v13, 0x0

    iput-object v13, v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 243
    :cond_9
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 245
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v0

    .line 246
    sget-object v14, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v15, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 247
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getPreviewFpsRange()Landroid/util/Range;

    move-result-object v11

    move-object/from16 v16, v4

    .line 248
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v4

    move-object/from16 v17, v9

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    move-result-object v9

    .line 247
    invoke-virtual {v15, v11, v4, v9, v12}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFpsRange(Landroid/util/Range;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Z)Landroid/util/Range;

    move-result-object v4

    .line 246
    invoke-virtual {v0, v14, v4}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 249
    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->SENSOR_FRAME_DURATION:Landroid/hardware/camera2/CaptureRequest$Key;

    sget-object v9, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 250
    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFrameDuration()J

    move-result-wide v14

    invoke-virtual {v9, v14, v15, v12}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getConvertedFrameDuration(JZ)J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    .line 249
    invoke-virtual {v0, v4, v9}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    .line 252
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object v4

    const/4 v9, 0x1

    new-array v11, v9, [Landroid/view/Surface;

    aput-object v6, v11, v12

    .line 251
    invoke-virtual {v0, v4, v9, v11}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->createCaptureRequest(Landroid/hardware/camera2/CameraDevice;I[Landroid/view/Surface;)Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    if-nez v0, :cond_a

    .line 255
    const-string v0, "SetRepeatingRequestTask : CaptureRequest cannot be created. mCaptureSurface is null."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 261
    :cond_a
    sget-object v4, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    invoke-virtual {v10}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCaptureFps()I

    move-result v9

    invoke-virtual {v4, v9}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v4

    if-eqz v4, :cond_e

    .line 262
    instance-of v4, v8, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    if-nez v4, :cond_c

    .line 263
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_b

    const-string v0, "Capture session is not valid, so the request is refused."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_b
    return-void

    .line 268
    :cond_c
    :try_start_2
    move-object v4, v8

    check-cast v4, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    .line 270
    invoke-virtual {v4, v0}, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;->createHighSpeedRequestList(Landroid/hardware/camera2/CaptureRequest;)Ljava/util/List;

    move-result-object v0

    .line 275
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest;

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_1

    :catch_3
    move-exception v0

    .line 280
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v4

    if-nez v4, :cond_d

    .line 281
    const-string v0, "SetRepeatingRequestTask : Preview surface is not valid, so the request is refused."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    goto :goto_1

    .line 284
    :cond_d
    throw v0

    :catch_4
    move-exception v0

    .line 277
    const-string v4, "SetRepeatingRequestTask : Failed to create high speed Request list."

    invoke-static {v4, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    .line 288
    :cond_e
    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 291
    :goto_1
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v0

    if-nez v0, :cond_10

    .line 292
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_f

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_f
    return-void

    .line 296
    :cond_10
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->SET_REPEATING_BURST_REQUEST:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 298
    :try_start_3
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_11

    const/4 v4, 0x1

    new-array v0, v4, [Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 300
    :cond_11
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallbackExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    .line 301
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureSessionCallback()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionCallback;

    move-result-object v4

    .line 299
    invoke-virtual {v8, v13, v0, v4}, Landroid/hardware/camera2/CameraCaptureSession;->setRepeatingBurstRequests(Ljava/util/List;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    .line 302
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->validateParameter(Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;)V

    .line 303
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_12

    .line 304
    invoke-interface {v13, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CaptureRequest;

    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->updateCaptureRequestDumper(Landroid/hardware/camera2/CaptureRequest;)V

    .line 306
    :cond_12
    invoke-direct {v1, v2, v10}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->updateCameraStatus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraParameters;)V
    :try_end_3
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 333
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->needCheckRepeatingRequest()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_6

    :catch_5
    move-exception v0

    .line 331
    :try_start_4
    const-string v1, "Failed in setRepeatingRequest."

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 333
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->needCheckRepeatingRequest()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 334
    :goto_2
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v0

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onCaptureRequested()V

    .line 336
    :cond_13
    invoke-virtual {v2, v12}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setNeedCheckRepeatingRequest(Z)V

    goto/16 :goto_5

    :catch_6
    move-exception v0

    .line 308
    :try_start_5
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->isIgnoreCameraError()Z

    move-result v4

    if-eqz v4, :cond_17

    .line 309
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraErrorStatus()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;

    move-result-object v4

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraErrorStatus;->isErrorCaused()Z

    move-result v4

    if-eqz v4, :cond_14

    goto :goto_3

    .line 311
    :cond_14
    invoke-virtual {v6}, Landroid/view/Surface;->isValid()Z

    move-result v4

    if-nez v4, :cond_15

    const/4 v4, 0x1

    .line 312
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "setRepeatingRequest : mPreviewSurface is invalid.(after performing set repeating request)"

    aput-object v1, v0, v12

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_4

    .line 314
    :cond_15
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_16

    const/4 v4, 0x1

    .line 315
    new-array v4, v4, [Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v12

    .line 315
    invoke-static {v4}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 317
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;->ERROR_ON_CAMERA_OPEN:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;

    move-object/from16 v3, v17

    invoke-virtual {v1, v2, v3, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->sendNotifyOtherError(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$ErrorCode;)V

    goto :goto_4

    .line 320
    :cond_16
    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v4, v16

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 323
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraAccessException;->getReason()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 310
    :cond_17
    :goto_3
    const-string v1, "Failed in setRepeatingRequest"

    invoke-static {v1, v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 333
    :goto_4
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->needCheckRepeatingRequest()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_2

    .line 339
    :goto_5
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->SET_REPEATING_BURST_REQUEST:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 340
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_18

    const-string v0, "repeatingRequest process [OUT]"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_18
    return-void

    .line 333
    :goto_6
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->needCheckRepeatingRequest()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 334
    invoke-virtual/range {p1 .. p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onCaptureRequested()V

    .line 336
    :cond_19
    invoke-virtual {v2, v12}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setNeedCheckRepeatingRequest(Z)V

    .line 337
    throw v0
.end method

.method public varargs handleStartWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    .line 490
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    .line 492
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setCustomWbResultChecker()Z

    .line 494
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_WB_CUSTOM_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x1

    .line 495
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 494
    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 496
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 440
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFaceDetectionResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 441
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "FaceDetection is already stopped."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 372
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->stopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 177
    aget-object p2, p2, v0

    .line 178
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->stopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopWbCustom(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 2

    .line 504
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->copyCaptureRequestHolder()Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;

    move-result-object p2

    .line 506
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeCustomWbResultChecker()Z

    .line 508
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureRequestKeys;->SONYMOBILE_CONTROL_WB_CUSTOM_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v1, 0x2

    .line 509
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 508
    invoke-virtual {p2, v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;->set(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 510
    invoke-virtual {p0, p1, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->setOneTimeRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/CaptureRequestHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p2, 0x0

    .line 526
    new-array p2, p2, [Ljava/lang/Object;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;->handleStartPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method
