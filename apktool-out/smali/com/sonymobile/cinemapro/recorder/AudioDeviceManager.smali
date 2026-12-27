.class public Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
.super Ljava/lang/Object;
.source "AudioDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;,
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;,
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;,
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;,
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;,
        Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;
    }
.end annotation


# static fields
.field private static final AUDIO_ALLOCATE_BUFFER_SIZE:I = 0x10000

.field private static final AUDIO_LEVEL_MIN_DBFS:I = -0x60

.field private static final AUDIO_READ_SAMPLING_RATE:I = 0x19

.field private static final AUDIO_SAMPLE_PEAK_16BIT:I = 0x7fff

.field private static final BYTE_PER_SAMPLE_16BIT:I = 0x2

.field private static final CHANNEL_COUNT:I = 0x2

.field private static final REAR_MIC_ADDRESS:Ljava/lang/String; = "back"

.field private static final RECORDER_AUDIO_ENCODING_FORMAT:I = 0x2

.field private static final SAMPLING_RATE:I = 0xbb80

.field private static final TAG:Ljava/lang/String; = "AudioDeviceManager"

.field private static sInstance:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;


# instance fields
.field private final mAudioDeviceCallback:Landroid/media/AudioDeviceCallback;

.field private mAudioDeviceInfos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;",
            "Landroid/media/AudioDeviceInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mAudioEnableStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

.field private final mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioManager:Landroid/media/AudioManager;

.field private mAudioRecord:Landroid/media/AudioRecord;

.field private final mAudioResourceChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private mAudioSource:I

.field private mBufferSizeInShort:I

.field private final mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

.field private mIsEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mLatch:Ljava/util/concurrent/CountDownLatch;

.field private mRecordingThread:Ljava/lang/Thread;

.field private mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;


# direct methods
.method static bridge synthetic -$$Nest$fgetmAudioLevelListeners(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsEnabled(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mIsEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcaptureAudio(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->captureAudio()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchangeAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->changeAudioLevel(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->initAudioLevel()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;[S)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->notifyAudioLevel([S)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyEnableStateChanged(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->notifyEnableStateChanged(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregisterAudioDeviceCallback(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->registerAudioDeviceCallback()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->startRecorder()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->stopRecorder()V

    return-void
.end method

.method static bridge synthetic -$$Nest$munregisterAudioDeviceCallback(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->unregisterAudioDeviceCallback()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateAudioSource(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->updateAudioSource()Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 71
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;-><init>()V

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->sInstance:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 77
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioSource:I

    const/4 v0, 0x0

    .line 86
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 90
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    .line 93
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mIsEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 95
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 98
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioEnableStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 101
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioResourceChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 357
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;-><init>(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceCallback:Landroid/media/AudioDeviceCallback;

    .line 111
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    .line 112
    new-instance v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;-><init>(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    return-void
.end method

.method private static calculateAudioLevel([SI)[I
    .locals 7

    .line 598
    new-array v0, p1, [I

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p1, :cond_3

    move v4, v1

    move v3, v2

    .line 602
    :goto_1
    array-length v5, p0

    if-ge v3, v5, :cond_1

    .line 603
    aget-short v5, p0, v3

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-ge v4, v5, :cond_0

    .line 604
    aget-short v4, p0, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    :cond_0
    add-int/2addr v3, p1

    goto :goto_1

    :cond_1
    if-nez v4, :cond_2

    const/16 v3, -0x60

    goto :goto_2

    :cond_2
    int-to-double v3, v4

    const-wide v5, 0x40dfffc000000000L    # 32767.0

    div-double/2addr v3, v5

    .line 608
    invoke-static {v3, v4}, Ljava/lang/Math;->log10(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x4034000000000000L    # 20.0

    mul-double/2addr v3, v5

    double-to-int v3, v3

    :goto_2
    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private captureAudio()V
    .locals 13

    const v0, 0x17700

    .line 528
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioChannelsCount()I

    move-result v1

    mul-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x19

    if-lez v1, :cond_0

    .line 532
    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mBufferSizeInShort:I

    .line 535
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mBufferSizeInShort:I

    new-array v1, v0, [S

    .line 537
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    if-eqz v2, :cond_6

    .line 538
    invoke-virtual {v2}, Landroid/media/AudioRecord;->getRecordingState()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_6

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne v2, v3, :cond_6

    .line 541
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    iget v3, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mBufferSizeInShort:I

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v4, v3}, Landroid/media/AudioRecord;->read([SII)I

    move-result v2

    if-lez v2, :cond_1

    move v3, v4

    :goto_1
    if-ge v3, v0, :cond_5

    .line 544
    aget-short v5, v1, v3

    int-to-double v5, v5

    iget-object v7, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {v7}, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;->getMultiplyingFactor()D

    move-result-wide v7

    mul-double/2addr v5, v7

    const-wide v7, 0x40dfffc000000000L    # 32767.0

    cmpl-double v7, v5, v7

    .line 545
    const-string v8, ", short: "

    const-string v9, " Audio data exceeds the range of short data type double: "

    const-string v10, "AudioDeviceManager"

    if-lez v7, :cond_2

    const/16 v7, 0x7fff

    .line 546
    aput-short v7, v1, v3

    .line 547
    sget-boolean v7, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v7, :cond_4

    .line 548
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-short v6, v1, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v10, v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-wide/high16 v11, -0x3f20000000000000L    # -32768.0

    cmpg-double v7, v5, v11

    if-gez v7, :cond_3

    const/16 v7, -0x8000

    .line 553
    aput-short v7, v1, v3

    .line 554
    sget-boolean v7, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v7, :cond_4

    .line 555
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget-short v6, v1, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v10, v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    double-to-int v5, v5

    int-to-short v5, v5

    .line 560
    aput-short v5, v1, v3

    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 564
    :cond_5
    new-array v3, v2, [S

    .line 565
    invoke-static {v1, v4, v3, v4, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 566
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendNotify([S)V

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private captureAudioData()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 508
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_0

    .line 509
    invoke-virtual {v0}, Landroid/media/AudioRecord;->startRecording()V

    .line 510
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$2;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$2;-><init>(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    const-string v2, "AudioCapture Thread"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mRecordingThread:Ljava/lang/Thread;

    .line 518
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method private changeAudioLevel(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V
    .locals 1

    .line 588
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    .line 590
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-virtual {p1, v0, p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->set(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;Ljava/lang/Object;)V

    .line 591
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->apply()V

    return-void
.end method

.method private configureRecorder(II)V
    .locals 7

    .line 492
    new-instance v6, Landroid/media/AudioRecord;

    .line 493
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioSource()I

    move-result v1

    const v2, 0xbb80

    const/4 v4, 0x2

    move-object v0, v6

    move v3, p1

    move v5, p2

    invoke-direct/range {v0 .. v5}, Landroid/media/AudioRecord;-><init>(IIIII)V

    iput-object v6, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    .line 498
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioDeviceInfo()Landroid/media/AudioDeviceInfo;

    move-result-object p1

    invoke-virtual {v6, p1}, Landroid/media/AudioRecord;->setPreferredDevice(Landroid/media/AudioDeviceInfo;)Z

    .line 499
    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mBufferSizeInShort:I

    .line 500
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p1, :cond_0

    .line 501
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, " AudioRecord state = "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {p0}, Landroid/media/AudioRecord;->getState()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AudioDeviceManager"

    filled-new-array {p1, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private countDownLatch()V
    .locals 1

    .line 614
    monitor-enter p0

    .line 615
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    if-nez v0, :cond_0

    .line 616
    monitor-exit p0

    return-void

    .line 618
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    const/4 v0, 0x0

    .line 619
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 620
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
    .locals 1

    .line 117
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->sInstance:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    return-object v0
.end method

.method private initAudioLevel()V
    .locals 2

    .line 584
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_AUDIO_LEVEL:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-void
.end method

.method private isExternalMic(Landroid/media/AudioDeviceInfo;)Z
    .locals 0

    .line 332
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    const/4 p1, 0x3

    if-eq p0, p1, :cond_0

    const/16 p1, 0xb

    if-eq p0, p1, :cond_0

    const/16 p1, 0x16

    if-eq p0, p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private isRearMic(Landroid/media/AudioDeviceInfo;)Z
    .locals 1

    .line 349
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isRearMicSupported()Z

    move-result p0

    if-eqz p0, :cond_0

    .line 350
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result p0

    const/16 v0, 0xf

    if-ne p0, v0, :cond_0

    const-string p0, "back"

    .line 351
    invoke-virtual {p1}, Landroid/media/AudioDeviceInfo;->getAddress()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private notifyAudioLevel([S)V
    .locals 3

    .line 572
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 573
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioChannelsCount()I

    move-result v2

    invoke-static {p1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->calculateAudioLevel([SI)[I

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;->onReportAudioLevel([I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private notifyEnableStateChanged(Z)V
    .locals 1

    .line 578
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioEnableStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;

    .line 579
    invoke-interface {v0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;->onEnableStateChanged(Z)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private registerAudioDeviceCallback()V
    .locals 2

    .line 379
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_0

    .line 380
    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "audio"

    .line 381
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    .line 383
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    .line 384
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceCallback:Landroid/media/AudioDeviceCallback;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    :cond_1
    return-void
.end method

.method private startRecorder()V
    .locals 4

    .line 441
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const-string v1, "AudioDeviceManager"

    if-eqz v0, :cond_0

    const-string v0, " startRecorder"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 442
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mIsEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    .line 443
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_1

    const-string p0, "AudioRecord is not started during disabled."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 447
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_4

    .line 448
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_3

    const-string p0, "AudioRecord is already initialized."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return-void

    .line 452
    :cond_4
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioChannelsCount()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_5

    const/16 v0, 0x10

    goto :goto_0

    :cond_5
    const/16 v0, 0xc

    :goto_0
    const/high16 v2, 0x10000

    .line 457
    invoke-direct {p0, v0, v2}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->configureRecorder(II)V

    .line 460
    :try_start_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->captureAudioData()V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 462
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Start record failed."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 463
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendError()V

    :goto_1
    return-void
.end method

.method private stopRecorder()V
    .locals 4

    .line 471
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    const-string v1, "AudioDeviceManager"

    if-eqz v0, :cond_0

    const-string v0, " stopRecorder"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 472
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mState:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    if-eqz v0, :cond_1

    .line 474
    :try_start_0
    invoke-virtual {v0}, Landroid/media/AudioRecord;->stop()V

    .line 475
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;

    invoke-virtual {v0}, Landroid/media/AudioRecord;->release()V

    const/4 v0, 0x0

    .line 476
    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioRecord:Landroid/media/AudioRecord;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 478
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Stop record failed."

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 479
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendError()V

    .line 482
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->countDownLatch()V

    return-void
.end method

.method private unregisterAudioDeviceCallback()V
    .locals 1

    .line 392
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    if-eqz v0, :cond_0

    .line 393
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceCallback:Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V

    :cond_0
    return-void
.end method

.method private updateAudioSource()Z
    .locals 9

    .line 403
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioSource()I

    move-result v0

    const/4 v1, 0x5

    .line 405
    iput v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioSource:I

    .line 406
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 407
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v2, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->LR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioManager:Landroid/media/AudioManager;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 411
    invoke-virtual {v1, v3}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v1

    .line 412
    array-length v4, v1

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_2

    aget-object v6, v1, v5

    .line 413
    invoke-direct {p0, v6}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isRearMic(Landroid/media/AudioDeviceInfo;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 414
    iget-object v7, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v8, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->REAR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 415
    :cond_0
    invoke-direct {p0, v6}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMic(Landroid/media/AudioDeviceInfo;)Z

    move-result v7

    if-eqz v7, :cond_1

    const/16 v7, 0x9

    .line 416
    iput v7, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioSource:I

    .line 417
    iget-object v7, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v8, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {v7, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 422
    :cond_2
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v1, :cond_3

    .line 423
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "[Current AudioSource, Previous AudioSource]["

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 424
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioSource()I

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    .line 423
    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 427
    :cond_3
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioSource()I

    move-result v1

    if-eq v0, v1, :cond_4

    move v2, v3

    :cond_4
    if-eqz v2, :cond_6

    .line 429
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioResourceChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;

    .line 430
    invoke-interface {v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;->onAudioResourceChanged()V

    goto :goto_2

    .line 432
    :cond_5
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setIsExternalMic(Z)V

    :cond_6
    return v2
.end method


# virtual methods
.method public deinit()V
    .locals 0

    .line 133
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendDeinit()V

    return-void
.end method

.method public getAudioChannelsCount()I
    .locals 0

    const/4 p0, 0x2

    return p0
.end method

.method public getAudioDeviceInfo()Landroid/media/AudioDeviceInfo;
    .locals 2

    .line 252
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->isExternalMicConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 253
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioDeviceInfo;

    return-object p0

    .line 256
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->getInstance()Lcom/sonymobile/cinemapro/setting/CinemaSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys;->KEY_MIC:Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/setting/CinemaSettings;->get(Lcom/sonymobile/cinemapro/setting/CinemaSettingKeys$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    .line 257
    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->LR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    if-ne v0, v1, :cond_1

    .line 258
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->LR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioDeviceInfo;

    return-object p0

    .line 259
    :cond_1
    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/Mic;->REAR:Lcom/sonymobile/cinemapro/setting/parameters/Mic;

    if-ne v0, v1, :cond_2

    .line 260
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->REAR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioDeviceInfo;

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public getAudioLevel()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;
    .locals 0

    .line 272
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevel:Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    return-object p0
.end method

.method public getAudioSource()I
    .locals 0

    .line 236
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioSource:I

    return p0
.end method

.method public init(Z)V
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendInit(Z)V

    return-void
.end method

.method public isEnabled()Z
    .locals 0

    .line 308
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mIsEnabled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method public isExternalMicConnected()Z
    .locals 1

    .line 317
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioDeviceInfos:Ljava/util/Map;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;->EXTERNAL_MIC:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioDeviceType;

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public onMicSettingChanged()V
    .locals 0

    .line 243
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendRestart()V

    return-void
.end method

.method public postAudioData([S)V
    .locals 0

    .line 167
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendNotify([S)V

    return-void
.end method

.method public registerAudioEnableStateChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;)V
    .locals 0

    .line 203
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioEnableStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V
    .locals 0

    .line 185
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public registerAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V
    .locals 0

    .line 220
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioResourceChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    return-void
.end method

.method public requestStopLatch()Ljava/util/concurrent/CountDownLatch;
    .locals 3

    .line 281
    monitor-enter p0

    .line 282
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 283
    new-array v0, v1, [Ljava/lang/String;

    const-string v1, "latch object already exists."

    const/4 v2, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    goto :goto_0

    .line 285
    :cond_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    .line 287
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mLatch:Ljava/util/concurrent/CountDownLatch;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    .line 288
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setAudioLevel(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V
    .locals 0

    .line 176
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendAudioLevelChange(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    return-void
.end method

.method public setEnabled(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 160
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendEnable()V

    goto :goto_0

    .line 162
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendDisable()V

    :goto_0
    return-void
.end method

.method public start()V
    .locals 0

    .line 140
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendStart()V

    return-void
.end method

.method public stop()V
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mRecordingThread:Ljava/lang/Thread;

    const/4 v1, 0x0

    .line 148
    iput-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mRecordingThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 152
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mHandler:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendStop()V

    return-void
.end method

.method public unregisterAudioEnableStateChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioEnableStateChangedListener;)V
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioEnableStateChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterAudioRecordListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;)V
    .locals 0

    .line 194
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioLevelListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public unregisterAudioResourceChangedListener(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioResourceChangedListener;)V
    .locals 0

    .line 227
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->mAudioResourceChangedListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
