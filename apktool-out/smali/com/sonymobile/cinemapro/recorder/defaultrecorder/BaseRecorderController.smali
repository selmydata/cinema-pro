.class public Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;
.super Ljava/lang/Object;
.source "BaseRecorderController.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/RecorderController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PrepareTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyProgressTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StopTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PauseTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$ResumeTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$OnErrorTask;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyFinishResult;
    }
.end annotation


# static fields
.field private static final TIME_OF_START_SOUND_TO_COMPLETE_IN_MILLI:I = 0x12c

.field private static final TRACE:Z = true

.field private static final TRACE_FOR_PROGRESS:Z = false


# instance fields
.field private final mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

.field private final mCallbackHandler:Landroid/os/Handler;

.field private final mCameraActionSound:Lcom/sonymobile/cinemapro/recorder/utility/Accessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
            "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mIsAdjustRecordingTimeByRecorderNotification:Z

.field protected mIsCameraErrorDetected:Z

.field private mIsMicrophoneEnabled:Z

.field private final mIsStartSoundRequired:Z

.field private mIsStopSoundAlreadyPlayed:Z

.field private final mIsStopSoundAlreadyPlayedLock:Ljava/lang/Object;

.field private final mIsStopSoundRequired:Z

.field private mIsUserSoundSettingOn:Z

.field private mLastNotifyDurationMillis:J

.field private final mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

.field private mMaxDurationMillis:J

.field private final mMinDurationMillis:J

.field private final mOnErrorListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;

.field private final mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

.field private final mOnTickCallback:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock$TickCallback;

.field private final mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

.field private final mRecorderAccessThread:Landroid/os/HandlerThread;

.field private final mRecorderControllerThread:Landroid/os/Handler;

.field private mRecordingSurface:Landroid/view/Surface;

.field private final mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

.field private final mShouldWaitStartSound:Z

.field private mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

.field protected final mStateLock:Ljava/lang/Object;

.field private mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

.field private final mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

.field private mWaitUntilWriting:Ljava/util/concurrent/CountDownLatch;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsMicrophoneEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastNotifyDurationMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mLastNotifyDurationMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmListener(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxDurationMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMaxDurationMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmRecorder(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonymobile/cinemapro/recorder/RecorderInterface;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReferenceClock(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmShouldWaitStartSound(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mShouldWaitStartSound:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStorageWriteNotifier(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWaitUntilWriting(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Ljava/util/concurrent/CountDownLatch;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mWaitUntilWriting:Ljava/util/concurrent/CountDownLatch;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmRecordingSurface(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Landroid/view/Surface;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecordingSurface:Landroid/view/Surface;

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisplayMaxDuration(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->displayMaxDuration()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyDuration(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;J)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->notifyDuration(J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyFinishResult(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->notifyFinishResult(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplayStopSound(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->playStopSound()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtrace(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/recorder/utility/Accessor;Lcom/sonymobile/cinemapro/recorder/RecorderInterface;Landroid/os/Handler;Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;JIZZZZ)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/sonymobile/cinemapro/recorder/utility/Accessor<",
            "Lcom/sonymobile/cinemapro/device/CameraActionSound;",
            ">;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderInterface;",
            "Landroid/os/Handler;",
            "Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;",
            "JIZZZZ)V"
        }
    .end annotation

    move-object v0, p0

    move-object v1, p3

    move-object v2, p4

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    .line 811
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayedLock:Ljava/lang/Object;

    .line 861
    new-instance v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$2;

    invoke-direct {v3, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$2;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    iput-object v3, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mOnErrorListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;

    .line 900
    new-instance v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;

    invoke-direct {v4, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$3;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    iput-object v4, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    .line 919
    new-instance v5, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;

    invoke-direct {v5, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    iput-object v5, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 948
    new-instance v6, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$5;

    invoke-direct {v6, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$5;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    iput-object v6, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 1064
    new-instance v7, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$6;

    invoke-direct {v7, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$6;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    iput-object v7, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mOnTickCallback:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock$TickCallback;

    .line 214
    const-string v8, "BaseRecorderController() E"

    invoke-static {v8}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    move-object v8, p1

    .line 216
    iput-object v8, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mContext:Landroid/content/Context;

    move-object v8, p2

    .line 217
    iput-object v8, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCameraActionSound:Lcom/sonymobile/cinemapro/recorder/utility/Accessor;

    move-object/from16 v8, p5

    .line 218
    iput-object v8, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    .line 219
    iput-object v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    .line 220
    sget-object v8, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->IDLE:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v8}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 221
    new-instance v8, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    move/from16 v9, p8

    int-to-long v9, v9

    invoke-direct {v8, p4, v7, v9, v10}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;-><init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock$TickCallback;J)V

    iput-object v8, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    .line 226
    new-instance v2, Landroid/os/HandlerThread;

    const-string v7, "RecorderAccess"

    const/16 v8, 0xa

    invoke-direct {v2, v7, v8}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorderAccessThread:Landroid/os/HandlerThread;

    .line 228
    invoke-virtual {v2}, Landroid/os/HandlerThread;->start()V

    .line 229
    new-instance v7, Landroid/os/Handler;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v7, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v7, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorderControllerThread:Landroid/os/Handler;

    move-wide/from16 v7, p6

    .line 231
    iput-wide v7, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMinDurationMillis:J

    move/from16 v2, p9

    .line 233
    iput-boolean v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStartSoundRequired:Z

    move/from16 v2, p10

    .line 234
    iput-boolean v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mShouldWaitStartSound:Z

    move/from16 v2, p11

    .line 235
    iput-boolean v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundRequired:Z

    move/from16 v2, p12

    .line 236
    iput-boolean v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsUserSoundSettingOn:Z

    const/4 v2, 0x0

    .line 237
    iput-boolean v2, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayed:Z

    .line 239
    iput-object v1, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    .line 240
    invoke-interface {p3, v5, v6, v3, v4}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setListener(Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;)V

    const/4 v1, 0x1

    .line 246
    iput-boolean v1, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsAdjustRecordingTimeByRecorderNotification:Z

    .line 248
    const-string v0, "BaseRecorderController() X"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method private displayMaxDuration()V
    .locals 8

    .line 1089
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMaxDurationMillis:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-wide v4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mLastNotifyDurationMillis:J

    sub-long v6, v0, v4

    cmp-long v2, v6, v2

    if-ltz v2, :cond_0

    sub-long/2addr v0, v4

    const-wide/16 v2, 0x3e8

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    .line 1095
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$7;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$7;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private getCameraActionSound()Lcom/sonymobile/cinemapro/device/CameraActionSound;
    .locals 0

    .line 302
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCameraActionSound:Lcom/sonymobile/cinemapro/recorder/utility/Accessor;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/utility/Accessor;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraActionSound;

    return-object p0
.end method

.method private notifyDuration(J)V
    .locals 4

    .line 1036
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mLastNotifyDurationMillis:J

    cmp-long v0, v0, p1

    if-ltz v0, :cond_0

    return-void

    .line 1040
    :cond_0
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mLastNotifyDurationMillis:J

    .line 1042
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsAdjustRecordingTimeByRecorderNotification:Z

    if-eqz v0, :cond_3

    .line 1043
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->isMeasuring()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1044
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    .line 1045
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1047
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v1, p1, p2}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->reset(J)V

    .line 1048
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->resume()V

    .line 1050
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1052
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    if-eqz v0, :cond_2

    .line 1053
    invoke-interface {v0}, Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;->notifyWriteStorage()V

    .line 1057
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;->onRecordProgress(J)V

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 1050
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_3
    :goto_0
    return-void
.end method

.method private notifyFinishResult(Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V
    .locals 2

    .line 978
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyFinishResult;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyFinishResult;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private playStopSound()V
    .locals 3

    const-string v0, "playStopSound() is-already-played:"

    .line 814
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "playStopSound() E required:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->shouldPlayStopSound()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 816
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->shouldPlayStopSound()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 818
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayedLock:Ljava/lang/Object;

    monitor-enter v1

    .line 819
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayed:Z

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 820
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayed:Z

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 821
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayed:Z

    move v0, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 824
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 826
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->getCameraActionSound()Lcom/sonymobile/cinemapro/device/CameraActionSound;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 828
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;->STOP_VIDEO_RECORDING:Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;

    invoke-virtual {p0, v0, v2}, Lcom/sonymobile/cinemapro/device/CameraActionSound;->play(Lcom/sonymobile/cinemapro/device/CameraActionSound$Type;Z)V

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 824
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    .line 832
    :cond_1
    :goto_1
    const-string p0, "playStopSound() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method private shouldPlayStartSound()Z
    .locals 1

    .line 94
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStartSoundRequired:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsUserSoundSettingOn:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private shouldPlayStopSound()Z
    .locals 1

    .line 98
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundRequired:Z

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsUserSoundSettingOn:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static trace(Ljava/lang/String;)V
    .locals 0

    .line 47
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V
    .locals 2

    .line 119
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeTo() "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 120
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 121
    :try_start_0
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    .line 122
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method protected disableAdjustRecordingTimeByRecorderNotification()V
    .locals 1

    const/4 v0, 0x0

    .line 90
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsAdjustRecordingTimeByRecorderNotification:Z

    return-void
.end method

.method protected executeInBackground(Ljava/lang/Runnable;)V
    .locals 0

    .line 172
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorderControllerThread:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected getCallbackHandler()Landroid/os/Handler;
    .locals 0

    .line 148
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method protected getContext()Landroid/content/Context;
    .locals 0

    .line 141
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method protected getRecorder()Lcom/sonymobile/cinemapro/recorder/RecorderInterface;
    .locals 0

    .line 155
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    return-object p0
.end method

.method public getRecordingTimeMillis()J
    .locals 2

    .line 295
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->elapsedTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method protected getReferenceClock()Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;
    .locals 0

    .line 162
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    return-object p0
.end method

.method public isPaused()Z
    .locals 4

    .line 260
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 261
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PAUSED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 262
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isReady()Z
    .locals 4

    .line 253
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 254
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PREPARED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 255
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isRecording()Z
    .locals 4

    .line 274
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    .line 275
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 276
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isReleasing()Z
    .locals 4

    .line 288
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 289
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 290
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isStarting()Z
    .locals 4

    .line 267
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 268
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 269
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public isStopping()Z
    .locals 4

    .line 281
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    .line 282
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STOPPING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    .line 283
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method protected notifyError()V
    .locals 3

    .line 871
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$OnErrorTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$OnErrorTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$OnErrorTask-IA;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public pause()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sonymobile/cinemapro/recorder/RecorderException;
        }
    .end annotation

    const-string v0, "Fail to verify state. state:"

    .line 603
    const-string v1, "pause() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 605
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x2

    .line 606
    :try_start_0
    new-array v2, v2, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 610
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PAUSED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 611
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PauseTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PauseTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PauseTask-IA;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    .line 612
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 614
    const-string p0, "pause() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void

    .line 607
    :cond_0
    :try_start_1
    const-string v2, "pause() X failed : illegal state"

    invoke-static {v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 608
    new-instance v2, Lcom/sonymobile/cinemapro/recorder/RecorderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception p0

    .line 612
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected pauseInternal()Z
    .locals 3

    .line 642
    const-string v0, "pauseInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 645
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->waitUntilFirstVideoAndAudioFrameWritten()V

    .line 647
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->stop()V

    .line 648
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->pause()V

    .line 649
    const-string v0, "pauseInternal() X"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception v0

    .line 653
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "pauseInternal() X failed : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 654
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    const/4 p0, 0x0

    return p0
.end method

.method public prepare(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Landroid/view/Surface;)Z
    .locals 5

    .line 307
    const-string v0, "prepare() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 308
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayedLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 309
    :try_start_0
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsStopSoundAlreadyPlayed:Z

    .line 310
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v2, 0x0

    .line 311
    iput-wide v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mLastNotifyDurationMillis:J

    .line 312
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v2

    const/4 v0, 0x1

    .line 313
    :try_start_1
    new-array v3, v0, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->IDLE:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v4, v3, v1

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 314
    const-string p0, "prepare() X failed : illegal state"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 315
    monitor-exit v2

    return v1

    .line 318
    :cond_0
    sget-object v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PREPARED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 319
    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PrepareTask;

    invoke-direct {v1, p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$PrepareTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Landroid/view/Surface;)V

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    .line 320
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 322
    const-string p0, "prepare() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return v0

    :catchall_0
    move-exception p0

    .line 320
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 310
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method protected prepareInternal(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z
    .locals 2

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "prepareInternal() E mic:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isMicrophoneEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 357
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isMicrophoneEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsMicrophoneEnabled:Z

    .line 359
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->hasMaxDuration()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 360
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->maxDuration()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMaxDurationMillis:J

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    .line 362
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMaxDurationMillis:J

    .line 365
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    .line 366
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecordingSurface:Landroid/view/Surface;

    if-eqz v0, :cond_1

    .line 369
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v1, v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setInputSurface(Landroid/view/Surface;)V

    .line 371
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->prepare(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 373
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 374
    :try_start_0
    sget-object v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 375
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 378
    :cond_2
    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "prepareInternal() X success:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return p1
.end method

.method public release()Z
    .locals 8

    const-string v0, "release() X failed : "

    .line 724
    const-string v1, "release() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 728
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x2

    .line 729
    :try_start_0
    new-array v3, v2, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {p0, v3}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 730
    const-string p0, "release() X already released"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 731
    monitor-exit v1

    return v6

    :cond_0
    const/4 v3, 0x3

    .line 733
    new-array v4, v3, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v7, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v7, v4, v5

    sget-object v7, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v7, v4, v6

    sget-object v7, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PAUSED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v7, v4, v2

    invoke-virtual {p0, v4}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v4, :cond_1

    .line 735
    :try_start_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->stop()V
    :try_end_1
    .catch Lcom/sonymobile/cinemapro/recorder/RecorderException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 737
    :try_start_2
    new-array v2, v6, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v2, v5

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 738
    monitor-exit v1

    return v5

    .line 741
    :cond_1
    :goto_0
    new-array v0, v3, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STOPPING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v3, v0, v5

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->IDLE:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v3, v0, v6

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PREPARED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v3, v0, v2

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v0

    .line 745
    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 746
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_2

    .line 749
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$1;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 767
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    .line 768
    :try_start_3
    sget-object v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 769
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 772
    :goto_1
    const-string p0, "release() X success"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return v6

    :catchall_0
    move-exception p0

    .line 769
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0

    :catchall_1
    move-exception p0

    .line 746
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p0
.end method

.method protected releaseInternal()V
    .locals 1

    .line 777
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->release()V

    .line 778
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorderAccessThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quitSafely()Z

    const/4 v0, 0x0

    .line 779
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecordingSurface:Landroid/view/Surface;

    return-void
.end method

.method public resume()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sonymobile/cinemapro/recorder/RecorderException;
        }
    .end annotation

    const-string v0, "Fail to verify state. state:"

    .line 662
    const-string v1, "resume() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 664
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    .line 665
    :try_start_0
    new-array v2, v2, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PAUSED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 669
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 670
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$ResumeTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$ResumeTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$ResumeTask-IA;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    .line 671
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 673
    const-string p0, "resume() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void

    .line 666
    :cond_0
    :try_start_1
    const-string v2, "resume() X failed : illegal state"

    invoke-static {v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 667
    new-instance v2, Lcom/sonymobile/cinemapro/recorder/RecorderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception p0

    .line 671
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected resumeInternal()Z
    .locals 3

    .line 701
    const-string v0, "resumeInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 704
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->resume()V

    .line 705
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsAdjustRecordingTimeByRecorderNotification:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 709
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->resume()V

    .line 712
    :goto_0
    const-string v0, "resumeInternal() X"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception v0

    .line 716
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resumeInternal() X failed : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 717
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    const/4 p0, 0x0

    return p0
.end method

.method public setLocation(Landroid/location/Location;)V
    .locals 0

    .line 784
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setLocation(Landroid/location/Location;)V

    return-void
.end method

.method public setMaxDurationMillis(J)V
    .locals 0

    .line 789
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setMaxDurationMillis(J)V

    return-void
.end method

.method public setMaxFileSizeBytes(J)V
    .locals 0

    .line 794
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setMaxFileSizeBytes(J)V

    return-void
.end method

.method public setOrientationHint(I)V
    .locals 0

    .line 799
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->setOrientationHint(I)V

    return-void
.end method

.method public setStorageWriteNotifier(Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;)V
    .locals 0

    .line 1109
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    return-void
.end method

.method public setUserSoundSetting(Z)V
    .locals 0

    .line 804
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsUserSoundSettingOn:Z

    return-void
.end method

.method public start()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sonymobile/cinemapro/recorder/RecorderException;
        }
    .end annotation

    const-string v0, "Fail to verify state. state:"

    .line 384
    const-string v1, "start() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 386
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    .line 387
    :try_start_0
    new-array v2, v2, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PREPARED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 392
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 393
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask-IA;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    .line 394
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 396
    const-string p0, "start() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void

    .line 388
    :cond_0
    :try_start_1
    const-string v2, "start() X failed : illegal state"

    invoke-static {v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 389
    new-instance v2, Lcom/sonymobile/cinemapro/recorder/RecorderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception p0

    .line 394
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method protected startInternal()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 459
    const-string v0, "startInternal() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 460
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsMicrophoneEnabled:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mWaitUntilWriting:Ljava/util/concurrent/CountDownLatch;

    .line 462
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->start()V

    .line 463
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mCallbackHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyProgressTask;

    const-wide/16 v3, 0x0

    invoke-direct {v1, p0, v3, v4}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$NotifyProgressTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 465
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsAdjustRecordingTimeByRecorderNotification:Z

    if-eqz v0, :cond_1

    .line 468
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {p0, v3, v4}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->reset(J)V

    goto :goto_1

    .line 470
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 478
    :goto_1
    const-string p0, "startInternal() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return v2

    :catch_0
    move-exception p0

    .line 474
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startInternal() X failed : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method public stop()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sonymobile/cinemapro/recorder/RecorderException;
        }
    .end annotation

    const-string v0, "Fail to verify state. state:"

    .line 484
    const-string v1, "stop() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 486
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x3

    .line 487
    :try_start_0
    new-array v2, v2, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->PAUSED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v4, 0x2

    aput-object v3, v2, v4

    invoke-virtual {p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 491
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STOPPING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 493
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StopTask;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StopTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StopTask-IA;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->executeInBackground(Ljava/lang/Runnable;)V

    .line 494
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 496
    const-string p0, "stop() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void

    .line 488
    :cond_0
    :try_start_1
    const-string v2, "stop() X failed : illegal state"

    invoke-static {v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 489
    new-instance v2, Lcom/sonymobile/cinemapro/recorder/RecorderException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Lcom/sonymobile/cinemapro/recorder/RecorderException;-><init>(Ljava/lang/String;)V

    throw v2

    :catchall_0
    move-exception p0

    .line 494
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public stopAudioRecording()V
    .locals 4

    .line 504
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x2

    .line 505
    :try_start_0
    new-array v1, v1, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STOPPING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 506
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->stopAudioRecording()V

    .line 508
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method protected stopInternal()Z
    .locals 4

    const-string v0, "stopInternal() X failed : "

    .line 564
    const-string v1, "stopInternal() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 565
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 566
    iput-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStorageWriteNotifier:Lcom/sonyericsson/cameracommon/storage/Storage$StorageWriteNotifier;

    :cond_0
    const/4 v1, 0x0

    .line 569
    :try_start_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->waitUntilFirstVideoAndAudioFrameWritten()V

    .line 571
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mReferenceClock:Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/utility/ReferenceClock;->stop()V

    .line 572
    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsCameraErrorDetected:Z

    if-eqz v2, :cond_1

    .line 573
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->stopOnCameraError()V

    goto :goto_0

    .line 575
    :cond_1
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->isAsyncStopSupported()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 576
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->stopAsync()V

    .line 577
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mListener:Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;

    invoke-interface {v2, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderController$RecorderListener;->onRecordStopped(Z)V

    .line 578
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->waitUntilStopCompleted()V

    goto :goto_0

    .line 580
    :cond_2
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {v2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->stop()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 594
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    .line 597
    const-string p0, "stopInternal() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 590
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/RuntimeException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 594
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    return v1

    :goto_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mRecorder:Lcom/sonymobile/cinemapro/recorder/RecorderInterface;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface;->reset()V

    .line 595
    throw v0
.end method

.method public stopOnCameraError()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/sonymobile/cinemapro/recorder/RecorderException;
        }
    .end annotation

    .line 513
    const-string v0, "stopOnCameraError() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 515
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mIsCameraErrorDetected:Z

    .line 516
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->stop()V

    .line 518
    const-string p0, "stopOnCameraError() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method

.method protected varargs verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z
    .locals 5

    .line 129
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    .line 130
    iget-object v4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mState:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    if-ne v3, v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method protected waitUntilFirstVideoAndAudioFrameWritten()V
    .locals 6

    const-string v0, "mWaitUntilWriting.await("

    .line 840
    const-string v1, "waitUntilFirstVideoAndAudioFrameWritten() E"

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 843
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mWaitUntilWriting:Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 844
    new-array v1, v1, [Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMinDurationMillis:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ") : E"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 845
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mWaitUntilWriting:Ljava/util/concurrent/CountDownLatch;

    iget-wide v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMinDurationMillis:J

    sget-object p0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, p0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 846
    const-string p0, "waitUntilFirstVideoAndAudioFrameWritten() timed-out"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    goto :goto_0

    .line 849
    :cond_0
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mMinDurationMillis:J

    invoke-static {v0, v1, v2}, Ljava/lang/Thread;->sleep(JI)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 854
    :catch_0
    const-string p0, "waitUntilFirstVideoAndAudioFrameWritten() interrupted at mWaitUntilWriting.await()"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    .line 858
    :cond_1
    :goto_0
    const-string p0, "waitUntilFirstVideoAndAudioFrameWritten() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->trace(Ljava/lang/String;)V

    return-void
.end method
