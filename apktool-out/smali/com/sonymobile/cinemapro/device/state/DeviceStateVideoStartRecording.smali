.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;
.super Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;
.source "DeviceStateVideoStartRecording.java"


# instance fields
.field private mIsiActEnabled:Z

.field private mNeedStartRecordingInEntry:Z

.field private mObjects:[Ljava/lang/Object;


# direct methods
.method varargs constructor <init>(Z[Ljava/lang/Object;)V
    .locals 1

    .line 39
    const-string v0, "StateVideoStartRecording"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    .line 40
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mNeedStartRecordingInEntry:Z

    .line 41
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mObjects:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mObjects:[Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->handlePrepareRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    .line 50
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mNeedStartRecordingInEntry:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 51
    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 60
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleChangeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 140
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->changeSelectedFace(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnCaptureStarted(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    .line 260
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getVideoRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object p2

    if-nez p2, :cond_0

    .line 262
    const-string p0, "mVideoRecorder is null"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 268
    :cond_0
    :try_start_0
    invoke-interface {p2}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->start()V

    .line 269
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p2

    invoke-virtual {p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getCameraDevice()Landroid/hardware/camera2/CameraDevice;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setCameraAudioRestriction(Landroid/hardware/camera2/CameraDevice;Z)V
    :try_end_0
    .catch Lcom/sonymobile/cinemapro/recorder/RecorderException; {:try_start_0 .. :try_end_0} :catch_0

    .line 294
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoRecording;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void

    .line 271
    :catch_0
    const-string p2, "mMediaRecorder.start() fail."

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 274
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    .line 275
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mIsiActEnabled:Z

    if-eqz p2, :cond_1

    .line 276
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 278
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    .line 280
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getLastVideoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object p0

    .line 282
    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getRelativeFilePath()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 284
    :try_start_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 285
    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p2

    .line 286
    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getRelativeFilePath()Ljava/lang/String;

    move-result-object p0

    .line 284
    invoke-static {p1, p2, p0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->deleteVideoFile(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 288
    :catch_1
    const-string p0, "startRecording: [Unable to delete empty media file.]"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    :cond_2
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
    .locals 11

    const/4 v0, 0x0

    .line 148
    aget-object v1, p2, v0

    check-cast v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    const/4 v2, 0x1

    .line 149
    aget-object v3, p2, v2

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const/4 v4, 0x2

    .line 150
    aget-object v4, p2, v4

    check-cast v4, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    if-eqz v4, :cond_9

    const/4 v5, 0x3

    .line 156
    aget-object v5, p2, v5

    check-cast v5, Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    const/4 v6, 0x4

    .line 157
    aget-object p2, p2, v6

    check-cast p2, Lcom/sonymobile/cinemapro/recorder/utility/Accessor;

    .line 160
    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setLastVideoSavingRequest(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    .line 162
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v6

    .line 163
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getDeviceHandler()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerInquirer;->getParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v6

    if-nez v6, :cond_0

    return-void

    .line 167
    :cond_0
    new-instance v7, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;

    .line 169
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getRecorderListener()Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    move-result-object v8

    .line 170
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getProgressInterval()I

    move-result v9

    .line 172
    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v7, v8, v9, v3, v10}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;-><init>(Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;IZLjava/lang/String;)V

    .line 174
    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoStabilizationMode()Ljava/lang/String;

    move-result-object v3

    .line 175
    const-string v8, "intelligent_active"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 176
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mIsiActEnabled:Z

    .line 179
    :cond_1
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    .line 184
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    .line 186
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getUiThreadHandler()Landroid/os/Handler;

    move-result-object v8

    .line 183
    invoke-static {v3, p2, v8, v7, v2}, Lcom/sonymobile/cinemapro/recorder/RecorderFactory;->create(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Landroid/os/Handler;Lcom/sonymobile/cinemapro/recorder/RecorderFactory$Parameters;Z)Lcom/sonymobile/cinemapro/recorder/RecorderController;

    move-result-object p2

    if-nez p2, :cond_2

    .line 191
    const-string p0, "mVideoRecorder is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return-void

    .line 195
    :cond_2
    invoke-virtual {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setVideoRecorder(Lcom/sonymobile/cinemapro/recorder/RecorderController;)V

    .line 198
    invoke-interface {p2, v5}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->setStorageWriteNotifier(Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;)V

    .line 200
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/sonyericsson/cameracommon/utility/RecordingUtil;->isAudioPolicyActive(Landroid/content/Context;)Z

    move-result v3

    xor-int/2addr v3, v2

    .line 201
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCaptureRate()D

    move-result-wide v7

    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameRate()I

    move-result v5

    int-to-double v9, v5

    cmpl-double v5, v7, v9

    if-eqz v5, :cond_3

    move v3, v0

    .line 206
    :cond_3
    sget-boolean v5, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v5, :cond_4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, " audio-record-enabled:"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 208
    :cond_4
    new-instance v5, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    .line 209
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getLastVideoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object v7

    invoke-direct {v5, v4, v7}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;-><init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    iget-object v7, v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->mCommonStatus:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    iget-object v7, v7, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;->location:Landroid/location/Location;

    .line 210
    invoke-virtual {v5, v7}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setLocation(Landroid/location/Location;)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v5

    iget-object v7, v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->mVideoStatus:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;

    iget-wide v7, v7, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;->maxDurationMills:J

    long-to-int v7, v7

    .line 211
    invoke-virtual {v5, v7}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setMaxDuration(I)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v5

    iget-object v7, v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->mVideoStatus:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;

    iget-wide v7, v7, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusVideo;->maxFileSizeBytes:J

    .line 212
    invoke-virtual {v5, v7, v8}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setMaxFileSize(J)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v5

    .line 213
    invoke-virtual {v5, v3}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setMicrophoneEnabled(Z)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v3

    iget-object v1, v1, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->mCommonStatus:Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;

    iget v1, v1, Lcom/sonyericsson/cameracommon/mediasaving/takenstatus/TakenStatusCommon;->orientation:I

    .line 214
    invoke-virtual {v3, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setOrientationHint(I)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v1

    .line 215
    invoke-virtual {v6}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move-result-object v3

    sget-object v5, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne v3, v5, :cond_5

    move v0, v2

    :cond_5
    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setHdr(Z)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v0

    .line 216
    invoke-virtual {v4}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getDataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->setDataSpace(Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;)Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;

    move-result-object v0

    .line 217
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;->build()Lcom/sonymobile/cinemapro/recorder/RecorderParameters;

    move-result-object v0

    .line 219
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getSurfaceInfo()Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->getRecordingSurface()Landroid/view/Surface;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 226
    invoke-interface {p2, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderController;->prepare(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Landroid/view/Surface;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 227
    const-string p2, "Failed to prepare MediaRecorder."

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 228
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->releaseRecorder()V

    .line 229
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mIsiActEnabled:Z

    if-eqz p2, :cond_6

    .line 230
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setIntelligentActiveTriggerToCancel(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 232
    :cond_6
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onStartRecordingFailed()V

    :cond_7
    return-void

    .line 222
    :cond_8
    const-string p0, "mRecordingSurface is not created"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 223
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0

    .line 152
    :cond_9
    const-string p0, "VideoProfile is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 153
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public varargs handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStartObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 68
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->startObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStartRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    .line 242
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->mIsiActEnabled:Z

    const/4 v0, 0x1

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 243
    invoke-virtual {p0, p1, v0, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setIntelligentActiveTrigger(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;IZ)V

    .line 250
    :cond_0
    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->repeatingRequestForRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V

    .line 252
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->setSavingRequestBuilder()V

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 100
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFaceDetectionResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 101
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "FaceDetection is already stopped."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public varargs handleStopFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 92
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->stopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 302
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->stopRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 303
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;-><init>(Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 311
    aget-object p2, p2, v0

    check-cast p2, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    const/4 p2, 0x1

    .line 314
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStartRecording;->repeatingRequestForRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V

    return-void
.end method
