.class public Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;
.super Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;
.source "DeviceStateVideoStopRecording.java"


# instance fields
.field private mIsClose:Z

.field private mIsNeedFlush:Z


# direct methods
.method constructor <init>(Z)V
    .locals 1

    .line 32
    const-string v0, "StateVideoStopRecording"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    .line 33
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsNeedFlush:Z

    const/4 p1, 0x0

    .line 34
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsClose:Z

    return-void
.end method

.method constructor <init>(ZZ)V
    .locals 1

    .line 44
    const-string v0, "StateVideoStopRecording"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;-><init>(Ljava/lang/String;)V

    .line 45
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsNeedFlush:Z

    .line 46
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsClose:Z

    return-void
.end method


# virtual methods
.method public entry(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 1

    .line 55
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->stopRecorder(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 57
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsNeedFlush:Z

    if-eqz v0, :cond_0

    .line 59
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->setRepeatingRequestFlushRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    :cond_0
    return-void
.end method

.method public varargs handleCameraClose(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x1

    .line 68
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsClose:Z

    return-void
.end method

.method public varargs handleFinalizePreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 118
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->abortCaptures(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    .line 119
    invoke-super {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoBase;->handleFinalizePreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnObjectTracked(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleOnRecordingDone(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 141
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsNeedFlush:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsClose:Z

    if-eqz p1, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoPreview;-><init>(Z)V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    goto :goto_1

    .line 142
    :cond_1
    :goto_0
    new-instance p1, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateCameraClosing;-><init>()V

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->setNextState(Lcom/sonymobile/cinemapro/device/state/DeviceState;)V

    :goto_1
    return-void
.end method

.method public varargs handleStartFocus(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleStopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 102
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->stopAudioRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method

.method public varargs handleStopFaceDetection(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 92
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->removeFaceDetectionResultChecker()Z

    move-result p0

    if-nez p0, :cond_0

    .line 93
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

    .line 84
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->stopObjectTracking(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopPreview(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public varargs handleUpdateRequest(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;[Ljava/lang/Object;)V
    .locals 0

    .line 128
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->mIsNeedFlush:Z

    if-eqz p2, :cond_0

    return-void

    :cond_0
    const/4 p2, 0x0

    .line 133
    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/cinemapro/device/state/DeviceStateVideoStopRecording;->repeatingRequestForRecording(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Z)V

    return-void
.end method

.method protected isRecording()Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method
