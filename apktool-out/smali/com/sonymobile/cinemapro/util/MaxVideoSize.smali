.class public Lcom/sonymobile/cinemapro/util/MaxVideoSize;
.super Ljava/lang/Object;
.source "MaxVideoSize.java"


# static fields
.field private static final MAX_FILE_SIZE_BYTES:J = 0x3b9aca0000L

.field private static final MAX_RECORDING_DURATION_IN_MILLIS:J = 0x1499700L

.field public static final TAG:Ljava/lang/String; = "MaxVideoSize"


# instance fields
.field private mMaxDurationMillis:J

.field private mMaxFileSizeBytes:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Lcom/sonymobile/cinemapro/util/MaxVideoSize;
    .locals 3

    .line 56
    invoke-static {p0, p1}, Lcom/sonyericsson/cameracommon/utility/RecordingUtil;->getRecordableSizeKBytes(Lcom/sonyericsson/cameracommon/storage/Storage;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)J

    move-result-wide p0

    const-wide/32 v0, 0xf424000

    .line 55
    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 58
    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->createMaxVideoSize(J)Lcom/sonymobile/cinemapro/util/MaxVideoSize;

    move-result-object v0

    .line 59
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v1, :cond_0

    .line 60
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Recordable storage size(kbytes): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 61
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Modified max size(bytes): "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxFileSizeBytes:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 62
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Modified max duration(millisecs): "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, v0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxDurationMillis:J

    invoke-virtual {p0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-object v0
.end method

.method private static createMaxVideoSize(J)Lcom/sonymobile/cinemapro/util/MaxVideoSize;
    .locals 3

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    .line 70
    new-instance v0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;

    invoke-direct {v0}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;-><init>()V

    const-wide/32 v1, 0x1499700

    .line 73
    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->setMaxDurationMillis(J)V

    .line 74
    invoke-direct {v0, p0, p1}, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->setMaxFileSizeBytes(J)V

    return-object v0
.end method

.method private setMaxDurationMillis(J)V
    .locals 3

    const-wide/32 v0, 0x7fffffff

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    move-wide p1, v0

    .line 46
    :cond_0
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxDurationMillis:J

    return-void
.end method

.method private setMaxFileSizeBytes(J)V
    .locals 0

    .line 50
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxFileSizeBytes:J

    return-void
.end method


# virtual methods
.method public getMaxDuration()I
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxDurationMillis:J

    long-to-int p0, v0

    return p0
.end method

.method public getMaxFileSize()J
    .locals 2

    .line 39
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/util/MaxVideoSize;->mMaxFileSizeBytes:J

    return-wide v0
.end method
