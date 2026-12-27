.class public Lcom/sonymobile/cinemapro/recorder/RecorderParameters;
.super Ljava/lang/Object;
.source "RecorderParameters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;,
        Lcom/sonymobile/cinemapro/recorder/RecorderParameters$Builder;
    }
.end annotation


# static fields
.field public static final DEFAULT_MAX_FILE_SIZE:J = 0x3b9aca0000L

.field private static final INVALID_VALUE:I = -0x1

.field public static final TAG:Ljava/lang/String; = "RecorderParameters"


# instance fields
.field private mDataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

.field private mIsHdr:Z

.field private mIsMicrophoneEnabled:Z

.field private mLocation:Landroid/location/Location;

.field private mMaxDuration:I

.field private mMaxFileSize:J

.field private mOrientationHint:I

.field private final mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

.field private mVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;


# direct methods
.method static bridge synthetic -$$Nest$fputmDataSpace(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mDataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsHdr(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsHdr:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsMicrophoneEnabled:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLocation(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;Landroid/location/Location;)V
    .locals 0

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mLocation:Landroid/location/Location;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMaxDuration(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxDuration:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMaxFileSize(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;J)V
    .locals 0

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxFileSize:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmOrientationHint(Lcom/sonymobile/cinemapro/recorder/RecorderParameters;I)V
    .locals 0

    iput p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mOrientationHint:I

    return-void
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V
    .locals 3

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mLocation:Landroid/location/Location;

    const/4 v0, -0x1

    .line 73
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mOrientationHint:I

    const-wide v1, 0x3b9aca0000L

    .line 74
    iput-wide v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxFileSize:J

    .line 75
    iput v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxDuration:I

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsMicrophoneEnabled:Z

    .line 77
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsHdr:Z

    .line 78
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mDataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    .line 79
    iput-object p2, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;Lcom/sonymobile/cinemapro/recorder/RecorderParameters-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;-><init>(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    return-void
.end method

.method private isValid(J)Z
    .locals 2

    const-wide/16 v0, -0x1

    cmp-long p0, p1, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public dataSpace()Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;
    .locals 0

    .line 119
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mDataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    return-object p0
.end method

.method public dump()V
    .locals 3

    .line 195
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " location:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mLocation:Landroid/location/Location;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 197
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " orientationHint:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mOrientationHint:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " maxFileSize:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxFileSize:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " maxDuration:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " profile:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " isMicrophoneEnabled:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsMicrophoneEnabled:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 202
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " isHdr:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsHdr:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " dataSpace:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mDataSpace:Lcom/sonymobile/cinemapro/recorder/RecorderParameters$DataSpace;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 204
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " storage type:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getStorageType()Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " relative file path:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;->getRelativeFilePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public hasLocation()Z
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mLocation:Landroid/location/Location;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public hasMaxDuration()Z
    .locals 2

    .line 107
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxDuration:I

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isValid(J)Z

    move-result p0

    return p0
.end method

.method public hasMaxFileSize()Z
    .locals 2

    .line 99
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxFileSize:J

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isValid(J)Z

    move-result p0

    return p0
.end method

.method public hasOrientationHint()Z
    .locals 2

    .line 91
    iget v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mOrientationHint:I

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->isValid(J)Z

    move-result p0

    return p0
.end method

.method public isHdr()Z
    .locals 0

    .line 115
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsHdr:Z

    return p0
.end method

.method public isMicrophoneEnabled()Z
    .locals 0

    .line 133
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mIsMicrophoneEnabled:Z

    return p0
.end method

.method public location()Landroid/location/Location;
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mLocation:Landroid/location/Location;

    return-object p0
.end method

.method public maxDuration()I
    .locals 0

    .line 111
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxDuration:I

    return p0
.end method

.method public maxFileSize()J
    .locals 2

    .line 103
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mMaxFileSize:J

    return-wide v0
.end method

.method public orientationHint()I
    .locals 0

    .line 95
    iget p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mOrientationHint:I

    return p0
.end method

.method public profile()Lcom/sonymobile/cinemapro/recorder/RecordingProfile;
    .locals 0

    .line 126
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mProfile:Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    return-object p0
.end method

.method public videoSavingRequest()Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;
    .locals 0

    .line 137
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/RecorderParameters;->mVideoSavingRequest:Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;

    return-object p0
.end method
