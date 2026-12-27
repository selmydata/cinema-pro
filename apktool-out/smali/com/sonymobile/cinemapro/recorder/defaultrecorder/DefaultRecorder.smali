.class public Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;
.super Ljava/lang/Object;
.source "DefaultRecorder.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/RecorderInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnErrorListener;,
        Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;
    }
.end annotation


# static fields
.field private static final DELAY_AUDIO_DURATION_IN_MILLIS:I = 0x0

.field private static final MUTE_START_RECORD_SOUND_DURATION_IN_MILLIS:I = 0x0

.field private static final TAG:Ljava/lang/String; = "DefaultRecorder"

.field private static final TRACE:Z = false


# instance fields
.field private mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

.field private final mContext:Landroid/content/Context;

.field private mDescriptor:Landroid/os/ParcelFileDescriptor;

.field private mIsErrorOnStart:Z

.field private mIsMediaItemPending:Z

.field private mIsMicrophoneEnabled:Z

.field private mIsStarted:Z

.field private mLastProgressMillis:J

.field private mMediaUri:Landroid/net/Uri;

.field private mOnErrorListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;

.field private mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

.field private mOutputRelativePath:Ljava/lang/String;

.field private final mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

.field private mRecordingSurface:Landroid/view/Surface;

.field private mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

.field private final mVideoSource:I

.field private mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMicrophoneEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mLastProgressMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fputmIsErrorOnStart(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsErrorOnStart:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;J)V
    .locals 0

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mLastProgressMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetNameForErrorCode(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->getNameForErrorCode(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;IZZ)V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 81
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mDescriptor:Landroid/os/ParcelFileDescriptor;

    .line 85
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mMediaUri:Landroid/net/Uri;

    .line 97
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    .line 98
    iput p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoSource:I

    .line 100
    new-instance p1, Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-direct {p1, p3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;-><init>(Z)V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    .line 101
    invoke-virtual {p1, p4}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->useIntelligentActive(Z)V

    return-void
.end method

.method private adjustAudioSettings()V
    .locals 2

    .line 470
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->adjustAudioStartVolume(I)V

    .line 471
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->adjustAudioTimestamp(J)V

    return-void
.end method

.method private closeFileDescriptor()V
    .locals 0

    .line 455
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mDescriptor:Landroid/os/ParcelFileDescriptor;

    if-eqz p0, :cond_0

    .line 457
    :try_start_0
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 459
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private static getNameForErrorCode(I)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/16 v0, 0x64

    if-eq p0, v0, :cond_0

    .line 488
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 485
    :cond_0
    const-string p0, "MEDIA_ERROR_SERVER_DIED"

    return-object p0

    .line 482
    :cond_1
    const-string p0, "MEDIA_RECORDER_ERROR_UNKNOWN"

    return-object p0
.end method

.method private insertVideoMedia(Landroid/content/ContentResolver;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)Landroid/net/Uri;
    .locals 5

    .line 425
    invoke-virtual {p2}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/common/util/storage/StorageUtil;->getVolume(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 430
    :cond_0
    invoke-virtual {p2}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getRelativeFilePath()Ljava/lang/String;

    move-result-object v0

    .line 432
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 433
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DCIM:Ljava/lang/String;

    .line 434
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    .line 435
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    .line 434
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 436
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    .line 437
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/2addr v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 438
    const-string v3, "_display_name"

    invoke-virtual {v1, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    const-string v0, "mime_type"

    invoke-virtual {p2}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getMimeType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    const-string p2, "relative_path"

    invoke-virtual {v1, p2, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 441
    const-string p2, "is_pending"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, p2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 443
    invoke-static {p0}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 444
    invoke-virtual {p1, p0, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object p0

    return-object p0
.end method

.method private prepareReceiveRecordingInfo()Z
    .locals 1

    .line 296
    :try_start_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    const/16 v0, 0x32

    invoke-virtual {p0, v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->requestProgressInfo(I)Z
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private releasePending()V
    .locals 2

    .line 448
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMediaItemPending:Z

    if-eqz v0, :cond_0

    .line 449
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mMediaUri:Landroid/net/Uri;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->releasePending(Landroid/content/Context;Landroid/net/Uri;)V

    const/4 v0, 0x0

    .line 450
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMediaItemPending:Z

    :cond_0
    return-void
.end method

.method private setupOutput(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)Z
    .locals 5

    .line 397
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, 0x0

    .line 399
    :try_start_0
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->insertVideoMedia(Landroid/content/ContentResolver;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mMediaUri:Landroid/net/Uri;

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 401
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMediaItemPending:Z

    .line 407
    :cond_0
    const-string v3, "rw"

    const/4 v4, 0x0

    invoke-virtual {v0, p1, v3, v4}, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;Landroid/os/CancellationSignal;)Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mDescriptor:Landroid/os/ParcelFileDescriptor;
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    .line 414
    const-string p0, "openFileDescriptor fd is null."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    return v1

    .line 418
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOutputFile(Ljava/io/FileDescriptor;)V

    return v2

    :catch_0
    move-exception p0

    .line 409
    const-string p1, "openFileDescriptor failed."

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1
.end method

.method private setupParameters(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z
    .locals 6

    .line 309
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isMicrophoneEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 310
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioSource()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setAudioSource(I)V

    .line 311
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioDeviceInfo()Landroid/media/AudioDeviceInfo;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setPreferredDevice(Landroid/media/AudioDeviceInfo;)V

    .line 312
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoSource:I

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoSource(I)V

    .line 313
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getFileFormat()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOutputFormat(I)V

    .line 314
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getAudioBitRate()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setAudioEncodingBitRate(I)V

    .line 315
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getAudioSampleRate()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setAudioSamplingRate(I)V

    .line 316
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getAudioChannels()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setAudioChannels(I)V

    .line 317
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getAudioCodec()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setAudioEncoder(I)V

    .line 318
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMicrophoneEnabled:Z

    goto :goto_0

    .line 320
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoSource:I

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoSource(I)V

    .line 322
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getFileFormat()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOutputFormat(I)V

    const/4 v0, 0x0

    .line 323
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsMicrophoneEnabled:Z

    .line 325
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameRate()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoFrameRate(I)V

    .line 327
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameRate()I

    move-result v0

    int-to-double v2, v0

    .line 328
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCaptureRate()D

    move-result-wide v4

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_1

    .line 330
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCaptureRate()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setCaptureRate(D)V

    .line 333
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    .line 334
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameWidth()I

    move-result v2

    .line 335
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameHeight()I

    move-result v3

    .line 333
    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoSize(II)V

    .line 336
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitRate()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoEncodingBitRate(I)V

    .line 337
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitRateMode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoBitRateMode(I)V

    .line 338
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCodec()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoEncoder(I)V

    .line 339
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    .line 340
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->dataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v2

    iget v2, v2, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->standard:I

    .line 341
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->dataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v3

    iget v3, v3, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->transfer:I

    .line 342
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->dataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v4

    iget v4, v4, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->range:I

    .line 339
    invoke-virtual {v0, v2, v3, v4}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoColorAspects(III)V

    .line 344
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoEncodingProfile()I

    move-result v2

    .line 345
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoEncodingProfileLevel()I

    move-result v3

    .line 344
    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setVideoEncodingProfileLevel(II)V

    .line 350
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->hasMaxDuration()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 352
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->maxDuration()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setMaxDuration(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 357
    :catch_0
    :cond_2
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->hasMaxFileSize()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 359
    :try_start_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->maxFileSize()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setMaxFileSize(J)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 365
    :catch_1
    :cond_3
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->hasLocation()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 366
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    .line 367
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->location()Landroid/location/Location;

    move-result-object v2

    invoke-virtual {v2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    double-to-float v2, v2

    .line 368
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->location()Landroid/location/Location;

    move-result-object v3

    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    double-to-float v3, v3

    .line 366
    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setLocation(FF)V

    .line 371
    :cond_4
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->hasOrientationHint()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 372
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->orientationHint()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOrientationHint(I)V

    .line 375
    :cond_5
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->videoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->setupOutput(Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)Z

    .line 376
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->adjustAudioSettings()V

    return v1
.end method

.method private static trace(Ljava/lang/String;)V
    .locals 0

    .line 48
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getSurface()Landroid/view/Surface;
    .locals 2

    .line 128
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoSource:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 132
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->getSurface()Landroid/view/Surface;

    move-result-object p0

    return-object p0

    .line 129
    :cond_0
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string v0, "This method is not supported with Surface source"

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public isAsyncStopSupported()Z
    .locals 0

    .line 221
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->isAsyncStopSupported()Z

    move-result p0

    return p0
.end method

.method public isErrorOnStart()Z
    .locals 0

    .line 284
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsErrorOnStart:Z

    return p0
.end method

.method public pause()V
    .locals 0

    .line 278
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->pause()Z

    return-void
.end method

.method public prepare(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z
    .locals 8

    .line 140
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnErrorListener;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOnErrorListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnErrorListener;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnErrorListener-IA;)V

    invoke-virtual {v0, v1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOnErrorListener(Landroid/media/MediaRecorder$OnErrorListener;)V

    .line 142
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    new-instance v7, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    iget-object v4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    iget-object v5, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    const/4 v6, 0x0

    move-object v1, v7

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener-IA;)V

    invoke-virtual {v0, v7}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setOnInfoListener(Landroid/media/MediaRecorder$OnInfoListener;)V

    const/4 v0, 0x0

    .line 146
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsStarted:Z

    .line 147
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->setupParameters(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 148
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->release()V

    return v0

    .line 153
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->prepareReceiveRecordingInfo()Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    .line 158
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecordingSurface:Landroid/view/Surface;

    invoke-virtual {v1, v2}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->setInputSurface(Landroid/view/Surface;)V

    .line 161
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->videoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getRelativeFilePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOutputRelativePath:Ljava/lang/String;

    .line 171
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->videoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    const-wide/16 v0, 0x0

    .line 173
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mLastProgressMillis:J

    const/4 p0, 0x1

    return p0

    .line 164
    :catch_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->release()V

    return v0
.end method

.method public release()V
    .locals 3

    .line 250
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->reset()V

    .line 251
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->release()V

    .line 253
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->releasePending()V

    .line 255
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsErrorOnStart:Z

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOutputRelativePath:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->deleteVideoFile(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsErrorOnStart:Z

    goto :goto_0

    .line 261
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsStarted:Z

    if-nez v0, :cond_1

    .line 262
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mStorageType:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOutputRelativePath:Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->deleteVideoFile(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public reset()V
    .locals 0

    .line 243
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->reset()V

    return-void
.end method

.method public resume()V
    .locals 0

    .line 271
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->resume()Z

    return-void
.end method

.method public setInputSurface(Landroid/view/Surface;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecordingSurface:Landroid/view/Surface;

    return-void
.end method

.method public setListener(Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;)V
    .locals 0

    .line 118
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 119
    iput-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 120
    iput-object p3, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOnErrorListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnErrorListener;

    .line 121
    iput-object p4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    return-void
.end method

.method public setLocation(Landroid/location/Location;)V
    .locals 0

    .line 638
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "setLocation() is not supported."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setMaxDurationMillis(J)V
    .locals 0

    .line 643
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "setMaxDurationMillis() is not supported."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setMaxFileSizeBytes(J)V
    .locals 0

    .line 648
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "setMaxFileSizeBytes() is not supported."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public setOrientationHint(I)V
    .locals 0

    .line 653
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "setOrientationHint() is not supported."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public start()V
    .locals 2

    const/4 v0, 0x1

    .line 183
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v1}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->start()V

    .line 184
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsStarted:Z
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 187
    :catch_0
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mIsErrorOnStart:Z

    :goto_0
    return-void
.end method

.method public stop()V
    .locals 1

    .line 204
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->stop()V

    .line 205
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->closeFileDescriptor()V

    .line 206
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->releasePending()V

    return-void
.end method

.method public stopAsync()V
    .locals 0

    .line 227
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->stopAsync()V

    return-void
.end method

.method public stopAudioRecording()V
    .locals 0

    .line 198
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {p0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->stopAudioRecording()V

    return-void
.end method

.method public stopOnCameraError()V
    .locals 1

    .line 212
    const-string v0, "stopOnCameraError() E"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->trace(Ljava/lang/String;)V

    .line 213
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->stopOnError()V

    .line 214
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->closeFileDescriptor()V

    .line 215
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->releasePending()V

    .line 216
    const-string p0, "stopOnCameraError() X"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->trace(Ljava/lang/String;)V

    return-void
.end method

.method public waitUntilStopCompleted()V
    .locals 1

    .line 234
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->mRecorder:Lcom/sonymobile/android/media/MediaRecorderWrapper;

    invoke-virtual {v0}, Lcom/sonymobile/android/media/MediaRecorderWrapper;->waitUntilStopCompleted()V

    .line 235
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->closeFileDescriptor()V

    .line 236
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->releasePending()V

    return-void
.end method
