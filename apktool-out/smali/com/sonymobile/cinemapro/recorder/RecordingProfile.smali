.class public Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
.super Ljava/lang/Object;
.source "RecordingProfile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    }
.end annotation


# static fields
.field public static final HIGH_BIT_RATE_THRESHOLD_FOR_SD:I = 0x3473bc0

.field public static final I_FRAME_INTERVAL_SECONDS:I = 0x1

.field public static final MIN_RECORDING_DURATION:I = 0x1

.field public static final VIDEO_AUDIO_BIT_RATE_AAC:I = 0x26160

.field public static final VIDEO_AUDIO_SAMPLE_RATE:I = 0xbb80

.field public static final VIDEO_BIT_RATE_1920_1080_30FPS:I = 0x10b0760

.field public static final VIDEO_BIT_RATE_2520_1080_HDR_120FPS:I = 0x8583b00

.field public static final VIDEO_BIT_RATE_2520_1080_HDR_24FPS:I = 0x15ef3c0

.field public static final VIDEO_BIT_RATE_2520_1080_HDR_25FPS:I = 0x16e3600

.field public static final VIDEO_BIT_RATE_2520_1080_HDR_30FPS:I = 0x1ba8140

.field public static final VIDEO_BIT_RATE_2520_1080_HDR_60FPS:I = 0x2aea540

.field public static final VIDEO_BIT_RATE_3840_1644_HDR_120FPS:I = 0x8583b00

.field public static final VIDEO_BIT_RATE_3840_1644_HDR_24FPS:I = 0x3473bc0

.field public static final VIDEO_BIT_RATE_3840_1644_HDR_25FPS:I = 0x3473bc0

.field public static final VIDEO_BIT_RATE_3840_1644_HDR_30FPS:I = 0x3473bc0

.field public static final VIDEO_BIT_RATE_3840_1644_HDR_60FPS:I = 0x55d4a80

.field public static final VIDEO_BIT_RATE_3840_2160_30FPS:I = 0x2160ec0

.field private static sEncoder:Landroid/media/MediaCodec;


# instance fields
.field private final audioBitRate:I

.field private final audioChannels:I

.field private final audioCodec:I

.field private final audioSampleRate:I

.field private final dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

.field private final extension:Ljava/lang/String;

.field private final fileFormat:I

.field private final isHdr:Z

.field private final mimeType:Ljava/lang/String;

.field private final minFileSize:J

.field private final operatingRate:I

.field private final progressInterval:I

.field private final videoBitRate:I

.field private final videoBitRateMode:I

.field private final videoCaptureRate:D

.field private final videoCodec:I

.field private final videoFrameHeight:I

.field private final videoFrameRate:I

.field private final videoFrameWidth:I


# direct methods
.method static bridge synthetic -$$Nest$smcomputeSize(JJJ)J
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->computeSize(JJJ)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smgetVideoBitrate(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitrate(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(IIDIIIIIIIIIILjava/lang/String;Ljava/lang/String;JILcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;Z)V
    .locals 3

    move-object v0, p0

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    .line 113
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->fileFormat:I

    move v1, p2

    .line 114
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    move-wide v1, p3

    .line 115
    iput-wide v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    move v1, p5

    .line 116
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    move v1, p6

    .line 117
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    move v1, p7

    .line 118
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    move v1, p8

    .line 119
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRateMode:I

    move v1, p9

    .line 120
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCodec:I

    move v1, p10

    .line 121
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioBitRate:I

    move v1, p11

    .line 122
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioChannels:I

    move v1, p12

    .line 123
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioSampleRate:I

    move/from16 v1, p13

    .line 124
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioCodec:I

    move/from16 v1, p14

    .line 125
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->operatingRate:I

    move-object/from16 v1, p15

    .line 126
    iput-object v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->extension:Ljava/lang/String;

    move-object/from16 v1, p16

    .line 127
    iput-object v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->mimeType:Ljava/lang/String;

    move-wide/from16 v1, p17

    .line 128
    iput-wide v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->minFileSize:J

    move/from16 v1, p19

    .line 129
    iput v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->progressInterval:I

    move-object/from16 v1, p20

    .line 130
    iput-object v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move/from16 v1, p21

    .line 131
    iput-boolean v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHdr:Z

    return-void
.end method

.method synthetic constructor <init>(IIDIIIIIIIIIILjava/lang/String;Ljava/lang/String;JILcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;ZLcom/sonymobile/cinemapro/recorder/RecordingProfile-IA;)V
    .locals 0

    invoke-direct/range {p0 .. p21}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;-><init>(IIDIIIIIIIIIILjava/lang/String;Ljava/lang/String;JILcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;Z)V

    return-void
.end method

.method private static computeSize(JJJ)J
    .locals 0

    add-long/2addr p0, p2

    mul-long/2addr p0, p4

    const-wide/16 p2, 0x8

    .line 278
    div-long/2addr p0, p2

    const-wide/16 p2, 0x3e8

    div-long/2addr p0, p2

    return-wide p0
.end method

.method private static createMediaFormat(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Landroid/media/MediaFormat;
    .locals 5

    .line 511
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCodec()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const-string v0, "video/hevc"

    goto :goto_0

    .line 512
    :cond_0
    const-string v0, "video/avc"

    .line 514
    :goto_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameWidth()I

    move-result v1

    .line 515
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameHeight()I

    move-result v2

    .line 514
    invoke-static {v0, v1, v2}, Landroid/media/MediaFormat;->createVideoFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v0

    .line 517
    const-string v1, "color-format"

    const v2, 0x7f000789

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 519
    const-string v1, "bitrate"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitRate()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 520
    const-string v1, "frame-rate"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameRate()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 521
    const-string v1, "priority"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 522
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoFrameRate()I

    move-result v1

    int-to-double v1, v1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCaptureRate()D

    move-result-wide v3

    cmpl-double v1, v1, v3

    if-eqz v1, :cond_1

    .line 524
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCaptureRate()D

    move-result-wide v1

    double-to-int v1, v1

    const-string v2, "capture-rate"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 526
    :cond_1
    const-string v1, "i-frame-interval"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 529
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getOperatingRate()I

    move-result v1

    if-lez v1, :cond_2

    .line 530
    const-string v1, "operating-rate"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getOperatingRate()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 532
    const-string v1, "ts-schema"

    const-string v2, "none"

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setString(Ljava/lang/String;Ljava/lang/String;)V

    .line 535
    :cond_2
    const-string v1, "profile"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoEncodingProfile()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 536
    const-string v1, "level"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoEncodingProfileLevel()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 538
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getDataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v1

    iget v1, v1, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->standard:I

    const-string v2, "color-standard"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 539
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getDataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v1

    iget v1, v1, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->transfer:I

    const-string v2, "color-transfer"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 540
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getDataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    move-result-object v1

    iget v1, v1, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->range:I

    const-string v2, "color-range"

    invoke-virtual {v0, v2, v1}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 542
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitRateMode()I

    move-result v1

    if-ltz v1, :cond_3

    .line 543
    const-string v1, "bitrate-mode"

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitRateMode()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    :cond_3
    return-object v0
.end method

.method private static dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V
    .locals 4

    const-string v0, "##### "

    const/4 v1, 0x1

    .line 572
    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " , value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, p0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 574
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " , value = null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static dumpMediaFormatParameters(Landroid/media/MediaFormat;)V
    .locals 1

    .line 554
    const-string v0, "##### ##### dumpSetMediaFormatParameters ##### #####"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 555
    const-string v0, "color-format"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 556
    const-string v0, "bitrate"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 557
    const-string v0, "bitrate-mode"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 558
    const-string v0, "frame-rate"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 559
    const-string v0, "i-frame-interval"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 560
    const-string v0, "priority"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 561
    const-string v0, "operating-rate"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 562
    const-string v0, "ts-schema"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatStringParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 563
    const-string v0, "profile"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 564
    const-string v0, "level"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 565
    const-string v0, "color-standard"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 566
    const-string v0, "color-transfer"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    .line 567
    const-string v0, "color-range"

    invoke-static {v0, p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatIntParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V

    return-void
.end method

.method private static dumpMediaFormatStringParameter(Ljava/lang/String;Landroid/media/MediaFormat;)V
    .locals 4

    const-string v0, "##### "

    const/4 v1, 0x1

    .line 580
    :try_start_0
    new-array v1, v1, [Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " , value = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, p0}, Landroid/media/MediaFormat;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 582
    :catch_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " , value = null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static getVideoBitrate(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)I
    .locals 2

    .line 588
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$VideoSize:[I

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->ordinal()I

    move-result p0

    aget p0, v0, p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    const v1, 0x8583b00

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_1

    const/4 v0, 0x4

    if-eq p0, v0, :cond_0

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const v1, 0x10b0760

    goto :goto_1

    .line 619
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const p1, 0x15ef3c0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const v1, 0x2aea540

    goto :goto_1

    :pswitch_1
    const v1, 0x1ba8140

    goto :goto_1

    :pswitch_2
    const v1, 0x16e3600

    goto :goto_1

    .line 594
    :cond_1
    sget-object p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$1;->$SwitchMap$com$sonymobile$cinemapro$configuration$parameters$CaptureFps:[I

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->ordinal()I

    move-result p1

    aget p0, p0, p1

    const p1, 0x3473bc0

    packed-switch p0, :pswitch_data_1

    goto :goto_0

    :pswitch_3
    const v1, 0x55d4a80

    goto :goto_1

    :goto_0
    :pswitch_4
    move v1, p1

    goto :goto_1

    :cond_2
    const v1, 0x2160ec0

    :goto_1
    :pswitch_5
    return v1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
        :pswitch_5
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public static isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z
    .locals 2

    .line 470
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return v1

    .line 472
    :cond_1
    :goto_0
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoBitrate(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)I

    move-result p0

    const p1, 0x3473bc0

    if-le p0, p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    return v1
.end method

.method public static isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Z
    .locals 0

    .line 458
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->getCaptureFpsSameAsFps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHighBitrateForSDcard(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Z

    move-result p0

    return p0
.end method

.method public static releaseEncoder()V
    .locals 1

    .line 438
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    if-nez v0, :cond_0

    return-void

    .line 441
    :cond_0
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_1

    const-string v0, "releaseEncoder"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 443
    :cond_1
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->start()V

    .line 444
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->stop()V

    .line 445
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    const/4 v0, 0x0

    .line 446
    sput-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    return-void
.end method

.method private static setupEncoder(Landroid/media/MediaFormat;Landroid/view/Surface;)V
    .locals 3

    .line 490
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->releaseEncoder()V

    .line 491
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "setupEncoder"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 492
    :cond_0
    new-instance v0, Landroid/media/MediaCodecList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/media/MediaCodecList;-><init>(I)V

    .line 494
    :try_start_0
    invoke-virtual {v0, p0}, Landroid/media/MediaCodecList;->findEncoderForFormat(Landroid/media/MediaFormat;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 495
    invoke-virtual {v0, p0, v2, v2, v1}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 496
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->sEncoder:Landroid/media/MediaCodec;

    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setInputSurface(Landroid/view/Surface;)V

    .line 497
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatParameters(Landroid/media/MediaFormat;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 499
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dumpMediaFormatParameters(Landroid/media/MediaFormat;)V

    .line 500
    :cond_2
    new-instance p0, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown codec e : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static setupRecordingSurface(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Landroid/view/Surface;
    .locals 1

    .line 427
    invoke-static {}, Landroid/media/MediaCodec;->createPersistentInputSurface()Landroid/view/Surface;

    move-result-object v0

    .line 428
    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->createMediaFormat(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Landroid/media/MediaFormat;

    move-result-object p0

    .line 429
    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->setupEncoder(Landroid/media/MediaFormat;Landroid/view/Surface;)V

    return-object v0
.end method


# virtual methods
.method public compare(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 384
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 387
    :cond_2
    iget-object v2, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    if-nez v2, :cond_3

    return v1

    .line 391
    :cond_3
    iget-boolean v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHdr:Z

    iget-boolean v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHdr:Z

    if-ne v2, v3, :cond_5

    iget-wide v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->minFileSize:J

    iget-wide v4, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->minFileSize:J

    cmp-long v2, v2, v4

    if-nez v2, :cond_5

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v2, v2, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->range:I

    iget-object v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v3, v3, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->range:I

    if-ne v2, v3, :cond_5

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v2, v2, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->standard:I

    iget-object v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v3, v3, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->standard:I

    if-ne v2, v3, :cond_5

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v2, v2, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->transfer:I

    iget-object v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    iget v3, v3, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;->transfer:I

    if-ne v2, v3, :cond_5

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->extension:Ljava/lang/String;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->extension:Ljava/lang/String;

    .line 397
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->mimeType:Ljava/lang/String;

    iget-object v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->mimeType:Ljava/lang/String;

    .line 398
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->progressInterval:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->progressInterval:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->fileFormat:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->fileFormat:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    if-ne v2, v3, :cond_5

    iget-wide v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    iget-wide v4, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRateMode:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRateMode:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCodec:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCodec:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioBitRate:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioBitRate:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioChannels:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioChannels:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioSampleRate:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioSampleRate:I

    if-ne v2, v3, :cond_5

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioCodec:I

    iget v3, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioCodec:I

    if-ne v2, v3, :cond_5

    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->operatingRate:I

    iget p1, p1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->operatingRate:I

    if-eq p0, p1, :cond_4

    goto :goto_0

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v1
.end method

.method public getAudioBitRate()I
    .locals 0

    .line 318
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioBitRate:I

    return p0
.end method

.method public getAudioChannels()I
    .locals 0

    .line 322
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioChannels:I

    return p0
.end method

.method public getAudioCodec()I
    .locals 0

    .line 330
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioCodec:I

    return p0
.end method

.method public getAudioSampleRate()I
    .locals 0

    .line 326
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->audioSampleRate:I

    return p0
.end method

.method public getDataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;
    .locals 0

    .line 338
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->dataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    return-object p0
.end method

.method public getExtension()Ljava/lang/String;
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->extension:Ljava/lang/String;

    return-object p0
.end method

.method public getFileFormat()I
    .locals 0

    .line 282
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->fileFormat:I

    return p0
.end method

.method public getIsHdr()Z
    .locals 0

    .line 334
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHdr:Z

    return p0
.end method

.method public getMime()Ljava/lang/String;
    .locals 0

    .line 139
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->mimeType:Ljava/lang/String;

    return-object p0
.end method

.method public getMinFileSize()J
    .locals 2

    .line 346
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->minFileSize:J

    return-wide v0
.end method

.method public getOperatingRate()I
    .locals 0

    .line 342
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->operatingRate:I

    return p0
.end method

.method public getProgressInterval()I
    .locals 0

    .line 143
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->progressInterval:I

    return p0
.end method

.method public getVideoBitRate()I
    .locals 0

    .line 306
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    return p0
.end method

.method public getVideoBitRateMode()I
    .locals 0

    .line 310
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRateMode:I

    return p0
.end method

.method public getVideoCaptureRate()D
    .locals 2

    .line 290
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    return-wide v0
.end method

.method public getVideoCodec()I
    .locals 0

    .line 314
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCodec:I

    return p0
.end method

.method public getVideoEncodingProfile()I
    .locals 1

    .line 350
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->isHdr:Z

    if-eqz v0, :cond_0

    .line 351
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getVideoHdrRecordingProfile()I

    move-result p0

    return p0

    .line 353
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getVideoCodec()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const/16 p0, 0x8

    return p0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method public getVideoEncodingProfileLevel()I
    .locals 8

    .line 361
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCodec:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    .line 362
    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    iget v3, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    iget v4, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    iget-wide v5, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    iget v7, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    invoke-static/range {v2 .. v7}, Lcom/sonymobile/cinemapro/recorder/HevcProfileLevel;->getHevcProfileLevel(IIIDI)I

    move-result p0

    return p0

    .line 365
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    iget v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    iget-wide v3, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    iget v5, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoBitRate:I

    invoke-static/range {v0 .. v5}, Lcom/sonymobile/cinemapro/recorder/AvcProfileLevel;->getAvcProfileLevel(IIIDI)I

    move-result p0

    return p0
.end method

.method public getVideoFrameHeight()I
    .locals 0

    .line 302
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameHeight:I

    return p0
.end method

.method public getVideoFrameRate()I
    .locals 0

    .line 286
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameRate:I

    return p0
.end method

.method public getVideoFrameWidth()I
    .locals 0

    .line 298
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoFrameWidth:I

    return p0
.end method

.method public isHighSpeedRecording()Z
    .locals 3

    .line 294
    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    iget-wide v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->videoCaptureRate:D

    double-to-int p0, v1

    invoke-virtual {v0, p0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result p0

    return p0
.end method
