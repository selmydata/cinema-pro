.class public Lcom/sonymobile/cinemapro/device/HistogramChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "HistogramChecker.java"


# static fields
.field private static final HISTOGRAM_CHANNEL_NUM:I = 0x3

.field private static final MINIMUM_INTERVAL_MILLIS:I = 0xc8


# instance fields
.field private mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;

.field private mHistogramBucketCount:I

.field private mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

.field private mMaxHistogramCount:I

.field private mPreviousHistogramResultTime:J


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/HistogramChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 2

    .line 33
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    const-wide/16 v0, 0x0

    .line 30
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mPreviousHistogramResultTime:J

    .line 34
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;

    .line 35
    new-instance p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    .line 36
    invoke-static {p3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getHistogramBucketCount(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramBucketCount:I

    .line 37
    invoke-static {p3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getMaxHistogramCount(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)I

    move-result p1

    iput p1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mMaxHistogramCount:I

    return-void
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 6

    .line 42
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "check() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 44
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 46
    iget-wide v2, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mPreviousHistogramResultTime:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xc8

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 49
    :cond_1
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mPreviousHistogramResultTime:J

    .line 51
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_STATISTICS_HISTOGRAM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-eqz p1, :cond_4

    .line 54
    array-length v0, p1

    iget v1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramBucketCount:I

    mul-int/lit8 v2, v1, 0x3

    if-ge v0, v2, :cond_2

    goto :goto_1

    .line 58
    :cond_2
    new-array v0, v1, [I

    const/4 v1, 0x0

    .line 59
    :goto_0
    iget v2, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramBucketCount:I

    if-ge v1, v2, :cond_3

    mul-int/lit8 v2, v1, 0x3

    .line 60
    aget v2, p1, v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 63
    :cond_3
    new-instance p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    iget v1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramBucketCount:I

    iget v2, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mMaxHistogramCount:I

    invoke-direct {p1, v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;-><init>([III)V

    .line 66
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;->getHistogram()[I

    move-result-object v1

    invoke-static {v1, v0}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v0

    if-nez v0, :cond_4

    .line 67
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHistogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    .line 68
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/HistogramChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_4
    :goto_1
    return-void
.end method
