.class public Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "ObjectTrackingResultChecker.java"


# static fields
.field private static final LOW_PASS_FILTER_STRENGTH:I = 0x0

.field private static final MINIMUM_INTERVAL_MILLIS:I = 0x64

.field private static final TAG:Ljava/lang/String; = "ObjectTrackingResultChecker"


# instance fields
.field private final mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;

.field private mPreviousObjectSelectArea:Landroid/graphics/Rect;

.field private mPreviousObjectSelectTime:J

.field private mStart:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmObjectTrackingCallback(Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;)V
    .locals 2

    .line 42
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x0

    .line 36
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectTime:J

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mStart:Z

    .line 43
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mObjectTrackingCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;

    return-void
.end method

.method private getLowPassFilteredArea(Landroid/graphics/Rect;Z)Landroid/graphics/Rect;
    .locals 4

    .line 112
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    const-string v1, ", bottom="

    const-string v2, ", right="

    const-string v3, ", top="

    if-nez v0, :cond_1

    .line 113
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    .line 114
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_0

    .line 115
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "starting: left="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->right:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget p2, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 120
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    return-object p0

    :cond_1
    if-nez p2, :cond_4

    .line 125
    iget p2, p1, Landroid/graphics/Rect;->left:I

    if-nez p2, :cond_2

    iget p2, p1, Landroid/graphics/Rect;->top:I

    if-nez p2, :cond_2

    iget p2, p1, Landroid/graphics/Rect;->right:I

    if-nez p2, :cond_2

    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    if-nez p2, :cond_2

    goto :goto_0

    .line 129
    :cond_2
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p2, :cond_3

    .line 130
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "before filtering: left="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 135
    :cond_3
    iget p2, p1, Landroid/graphics/Rect;->left:I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    invoke-direct {p0, p2, v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->getLowPassFilteredValue(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->left:I

    .line 137
    iget p2, p1, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-direct {p0, p2, v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->getLowPassFilteredValue(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->top:I

    .line 139
    iget p2, p1, Landroid/graphics/Rect;->right:I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    invoke-direct {p0, p2, v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->getLowPassFilteredValue(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->right:I

    .line 141
    iget p2, p1, Landroid/graphics/Rect;->bottom:I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-direct {p0, p2, v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->getLowPassFilteredValue(II)I

    move-result p2

    iput p2, p1, Landroid/graphics/Rect;->bottom:I

    .line 145
    :goto_0
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p2, :cond_5

    .line 146
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "after filtering: left="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    move-object p1, v0

    .line 154
    :cond_5
    :goto_1
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectArea:Landroid/graphics/Rect;

    return-object p1
.end method

.method private getLowPassFilteredValue(II)I
    .locals 0

    int-to-float p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float/2addr p0, p1

    int-to-float p1, p2

    const/4 p2, 0x0

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 8

    .line 49
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mStart:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 50
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_TRIGGER:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_0

    .line 53
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mStart:Z

    goto :goto_0

    :cond_0
    return-void

    .line 59
    :cond_1
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 62
    iget-wide v4, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectTime:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x64

    cmp-long v0, v4, v6

    if-gez v0, :cond_2

    return-void

    .line 65
    :cond_2
    iput-wide v2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mPreviousObjectSelectTime:J

    .line 67
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_STATISTICS_OBJECT_SELECT_AREA:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    if-eqz p1, :cond_5

    .line 72
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v0, :cond_3

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "Object select area: left="

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v6, p1, v5

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", top="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v6, p1, v1

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", right="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v6, p1, v4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", bottom="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v6, p1, v3

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", lost="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget v6, p1, v2

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 80
    :cond_3
    new-instance v0, Landroid/graphics/Rect;

    aget v6, p1, v5

    aget v7, p1, v1

    aget v4, p1, v4

    aget v3, p1, v3

    invoke-direct {v0, v6, v7, v4, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 85
    aget p1, p1, v2

    if-ne p1, v1, :cond_4

    goto :goto_1

    :cond_4
    move v1, v5

    goto :goto_1

    .line 87
    :cond_5
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_6

    .line 88
    const-string p1, "Object select area: none."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 91
    :cond_6
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 95
    :goto_1
    invoke-direct {p0, v0, v1}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->getLowPassFilteredArea(Landroid/graphics/Rect;Z)Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 97
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;

    invoke-direct {v0, p1, v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;-><init>(Landroid/graphics/Rect;Z)V

    .line 99
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_7
    return-void
.end method
