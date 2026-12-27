.class public Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
.super Ljava/lang/Object;
.source "RecordingProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private mAudioBitRate:I

.field private mAudioChannels:I

.field private mAudioCodec:I

.field private mAudioSampleRate:I

.field private mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

.field private mFileFormat:I

.field private mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

.field private mIsIntelligentActive:Z

.field private mOperatingRate:I

.field private mVideoBitRate:I

.field private mVideoBitRateMode:I

.field private mVideoCaptureBitRate:I

.field private mVideoCaptureRate:D

.field private mVideoCodec:I

.field private mVideoFrameHeight:I

.field private mVideoFrameRate:I

.field private mVideoFrameWidth:I

.field private mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

.field private mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 175
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private setupRecordingProfile()V
    .locals 5

    const/4 v0, 0x2

    .line 244
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mFileFormat:I

    const/4 v0, 0x5

    .line 245
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCodec:I

    const/4 v0, 0x1

    .line 246
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoBitRateMode:I

    .line 247
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameRate:I

    .line 248
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v0

    int-to-double v0, v0

    iput-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureRate:D

    const/4 v0, 0x3

    .line 249
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioCodec:I

    const v0, 0x26160

    .line 250
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioBitRate:I

    const v0, 0xbb80

    .line 251
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioSampleRate:I

    .line 252
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getAudioChannelsCount()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioChannels:I

    .line 254
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameRate:I

    int-to-double v0, v0

    iget-wide v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureRate:D

    cmpl-double v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mIsIntelligentActive:Z

    if-nez v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    iget v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameRate:I

    .line 256
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 259
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mOperatingRate:I

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v0, 0x78

    .line 257
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mOperatingRate:I

    .line 262
    :goto_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->-$$Nest$smgetVideoBitrate(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureBitRate:I

    .line 265
    iget v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameRate:I

    int-to-double v1, v1

    iget-wide v3, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureRate:D

    div-double/2addr v1, v3

    int-to-double v3, v0

    mul-double/2addr v3, v1

    double-to-int v0, v3

    .line 266
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoBitRate:I

    .line 268
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;->getVideoRect()Landroid/graphics/Rect;

    move-result-object v0

    .line 270
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameWidth:I

    if-ne v1, v2, :cond_3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameHeight:I

    if-eq v1, v2, :cond_4

    .line 271
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    iput v1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameWidth:I

    .line 272
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameHeight:I

    :cond_4
    return-void
.end method


# virtual methods
.method public build()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
    .locals 31

    move-object/from16 v0, p0

    .line 204
    invoke-direct/range {p0 .. p0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->setupRecordingProfile()V

    .line 213
    iget v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioBitRate:I

    int-to-long v2, v1

    iget v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureBitRate:I

    int-to-long v4, v1

    const-wide/16 v6, 0x1

    invoke-static/range {v2 .. v7}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->-$$Nest$smcomputeSize(JJJ)J

    move-result-wide v25

    .line 220
    iget-object v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x6

    const/4 v2, 0x7

    goto :goto_1

    .line 225
    :cond_0
    iget v1, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameHeight:I

    const/16 v2, 0x2d0

    if-lt v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x4

    :goto_0
    const/4 v2, 0x3

    .line 233
    :goto_1
    new-instance v4, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    const/4 v5, 0x2

    invoke-direct {v4, v1, v2, v5}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;-><init>(III)V

    .line 235
    new-instance v1, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    iget v9, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mFileFormat:I

    iget v10, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameRate:I

    iget-wide v11, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCaptureRate:D

    iget v13, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameWidth:I

    iget v14, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoFrameHeight:I

    iget v15, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoBitRate:I

    iget v2, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoBitRateMode:I

    iget v5, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoCodec:I

    iget v6, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioBitRate:I

    iget v7, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioChannels:I

    iget v8, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioSampleRate:I

    iget v3, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mAudioCodec:I

    move-object/from16 v28, v4

    iget v4, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mOperatingRate:I

    iget-object v0, v0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    move/from16 v17, v8

    sget-object v8, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne v0, v8, :cond_2

    const/16 v29, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    move/from16 v29, v0

    :goto_2
    const/16 v30, 0x0

    const-string v23, ".mp4"

    const-string v24, "video/mp4"

    const/16 v27, 0x32

    move/from16 v0, v17

    move-object v8, v1

    move/from16 v16, v2

    move/from16 v17, v5

    move/from16 v18, v6

    move/from16 v19, v7

    move/from16 v20, v0

    move/from16 v21, v3

    move/from16 v22, v4

    invoke-direct/range {v8 .. v30}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;-><init>(IIDIIIIIIIIIILjava/lang/String;Ljava/lang/String;JILcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;ZLcom/sonymobile/cinemapro/recorder/RecordingProfile-IA;)V

    return-object v1
.end method

.method public captureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    .locals 0

    .line 194
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mCaptureFps:Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    return-object p0
.end method

.method public fps(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    .locals 0

    .line 189
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mFps:Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    return-object p0
.end method

.method public intelligentActive(Z)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    .locals 0

    .line 199
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mIsIntelligentActive:Z

    return-object p0
.end method

.method public videoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    .locals 0

    .line 184
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public videoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecordingProfile$Builder;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method
