.class public Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "FaceDetectionResultChecker.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "FaceDetectionResultChecker"


# instance fields
.field private final mFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;

.field private mIsYuvFrameDrawSupported:Z

.field private final mLastFaceDataAccessLock:Ljava/lang/Object;

.field private mLastFaceSelectArea:[I

.field private mLastFaceSmileScores:[I

.field private mLastFaces:[Landroid/hardware/camera2/params/Face;

.field private mPreviousCountOfFacesDetected:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmFaceDetectionCallback(Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;Z)V
    .locals 0

    .line 44
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    .line 36
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceDataAccessLock:Ljava/lang/Object;

    const/4 p1, -0x1

    .line 38
    iput p1, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mPreviousCountOfFacesDetected:I

    .line 45
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;

    .line 46
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mIsYuvFrameDrawSupported:Z

    return-void
.end method

.method private checkAfState(Ljava/lang/Integer;)Z
    .locals 1

    const/4 p0, 0x4

    .line 357
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq p0, v0, :cond_1

    const/4 p0, 0x5

    .line 358
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private countValidFace([Landroid/hardware/camera2/params/Face;)I
    .locals 4

    .line 311
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v3, p1, v1

    .line 312
    invoke-direct {p0, v3}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v3

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private isFaceEqualed(Landroid/hardware/camera2/params/Face;Landroid/hardware/camera2/params/Face;)Z
    .locals 4

    .line 320
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 324
    :cond_0
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v0

    if-ne v0, v2, :cond_2

    .line 325
    :cond_1
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v0

    if-eq v0, v2, :cond_3

    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v0

    if-ne v0, v2, :cond_3

    :cond_2
    return v1

    .line 329
    :cond_3
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 330
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    return v1

    .line 333
    :cond_4
    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    if-eqz v0, :cond_5

    return v1

    .line 337
    :cond_5
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 338
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    return v1

    .line 341
    :cond_6
    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_7

    return v1

    .line 345
    :cond_7
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 346
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object p0

    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/Point;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    return v1

    .line 349
    :cond_8
    invoke-virtual {p2}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result p0

    if-eqz p0, :cond_9

    return v1

    :cond_9
    return v2

    :cond_a
    :goto_0
    return v1
.end method

.method private isFaceUpdated([Landroid/hardware/camera2/params/Face;[I[I)Z
    .locals 6

    .line 245
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    array-length v1, v0

    array-length v2, p1

    const/4 v3, 0x1

    if-ne v1, v2, :cond_e

    .line 246
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->countValidFace([Landroid/hardware/camera2/params/Face;)I

    move-result v0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->countValidFace([Landroid/hardware/camera2/params/Face;)I

    move-result v1

    if-eq v0, v1, :cond_0

    goto/16 :goto_7

    .line 251
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSelectArea:[I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    if-eqz p3, :cond_2

    move v0, v1

    .line 253
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSelectArea:[I

    array-length v4, v2

    if-ge v0, v4, :cond_7

    .line 254
    aget v2, v2, v0

    aget v4, p3, v0

    if-eq v2, v4, :cond_1

    return v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v3

    :cond_3
    if-eqz p3, :cond_4

    return v3

    .line 267
    :cond_4
    iget-object p3, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    array-length v0, p3

    move v2, v1

    :goto_1
    if-ge v2, v0, :cond_7

    aget-object v4, p3, v2

    .line 268
    invoke-direct {p0, v4}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 269
    array-length p3, p1

    move v0, v1

    :goto_2
    if-ge v0, p3, :cond_7

    aget-object v2, p1, v0

    .line 270
    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 271
    invoke-direct {p0, v4, v2}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isFaceEqualed(Landroid/hardware/camera2/params/Face;Landroid/hardware/camera2/params/Face;)Z

    move-result p3

    if-nez p3, :cond_7

    return v3

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    move p3, v1

    .line 283
    :goto_3
    array-length v0, p1

    if-ge p3, v0, :cond_d

    .line 284
    aget-object v0, p1, p3

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_5

    :cond_8
    move v0, v1

    .line 288
    :goto_4
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    array-length v4, v2

    if-ge v0, v4, :cond_c

    .line 289
    aget-object v2, v2, p3

    invoke-direct {p0, v2}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_6

    .line 292
    :cond_9
    aget-object v2, p1, p3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    aget-object v4, v4, v0

    invoke-direct {p0, v2, v4}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isFaceEqualed(Landroid/hardware/camera2/params/Face;Landroid/hardware/camera2/params/Face;)Z

    move-result v2

    if-eqz v2, :cond_b

    .line 293
    aget v2, p2, p3

    iget-object v4, p0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSmileScores:[I

    aget v0, v4, v0

    if-eq v2, v0, :cond_a

    return v3

    :cond_a
    :goto_5
    add-int/lit8 p3, p3, 0x1

    goto :goto_3

    :cond_b
    :goto_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_c
    return v3

    :cond_d
    return v1

    :cond_e
    :goto_7
    return v3
.end method

.method private isValidEyePosition(Landroid/graphics/Point;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 240
    iget p0, p1, Landroid/graphics/Point;->x:I

    if-ltz p0, :cond_0

    iget p0, p1, Landroid/graphics/Point;->y:I

    if-ltz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isValidFace(Landroid/hardware/camera2/params/Face;)Z
    .locals 0

    if-eqz p1, :cond_0

    .line 236
    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result p0

    if-lez p0, :cond_0

    invoke-virtual {p1}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isValidResults([Landroid/hardware/camera2/params/Face;[I[I)Z
    .locals 2

    const/4 p0, 0x0

    if-eqz p1, :cond_7

    .line 199
    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p2, :cond_2

    .line 207
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_1

    .line 208
    const-string p1, "Smile score is null."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return p0

    .line 213
    :cond_2
    array-length v0, p1

    array-length v1, p2

    if-eq v0, v1, :cond_4

    .line 214
    sget-boolean p3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p3, :cond_3

    .line 215
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Result is invalid: Number of face rectangle and smile score are different. faces num: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ", smile scores num: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_3
    return p0

    :cond_4
    if-eqz p3, :cond_6

    .line 224
    array-length p1, p3

    const/4 p2, 0x5

    if-eq p1, p2, :cond_6

    .line 225
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_5

    .line 226
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Face select area is invalid: Face select area num: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_5
    return p0

    :cond_6
    const/4 p0, 0x1

    return p0

    .line 200
    :cond_7
    :goto_0
    sget-boolean p1, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p1, :cond_8

    .line 201
    const-string p1, "No face data."

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_8
    return p0
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 1

    .line 51
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatest()Landroid/hardware/camera2/CaptureResult;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->checkSync(Landroid/hardware/camera2/CaptureResult;Z)V

    return-void
.end method

.method checkSync(Landroid/hardware/camera2/CaptureResult;Z)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_0

    return-void

    .line 59
    :cond_0
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->STATISTICS_FACES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v2}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/hardware/camera2/params/Face;

    .line 60
    sget-object v3, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_STATISTICS_FACE_SMILE_SCORES:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 62
    sget-object v4, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_STATISTICS_FACE_SELECT_AREA:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v4}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 65
    new-instance v12, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;

    invoke-direct {v12}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;-><init>()V

    .line 67
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v5}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    .line 68
    invoke-direct {v0, v5}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->checkAfState(Ljava/lang/Integer;)Z

    move-result v13

    .line 70
    invoke-direct {v0, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidResults([Landroid/hardware/camera2/params/Face;[I[I)Z

    move-result v5

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-eqz v5, :cond_f

    .line 72
    iget-object v5, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceDataAccessLock:Ljava/lang/Object;

    monitor-enter v5

    if-nez p2, :cond_1

    .line 73
    :try_start_0
    iget-object v6, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    if-eqz v6, :cond_1

    iget-object v6, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSmileScores:[I

    if-eqz v6, :cond_1

    .line 74
    invoke-direct {v0, v2, v3, v4}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isFaceUpdated([Landroid/hardware/camera2/params/Face;[I[I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 75
    monitor-exit v5

    return-void

    .line 78
    :cond_1
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v11, 0x3

    const/4 v10, 0x2

    if-eqz v4, :cond_3

    .line 82
    sget-boolean v5, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    const/4 v6, 0x4

    if-eqz v5, :cond_2

    .line 84
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Select area: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget v7, v4, v14

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v4, v15

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v4, v10

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v4, v11

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ", "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v7, v4, v6

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 89
    :cond_2
    aget v5, v4, v6

    move/from16 v16, v5

    goto :goto_0

    :cond_3
    move/from16 v16, v14

    :goto_0
    move v8, v14

    move v9, v8

    .line 93
    :goto_1
    array-length v5, v2

    if-ge v9, v5, :cond_e

    .line 94
    aget-object v5, v2, v9

    invoke-direct {v0, v5}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidFace(Landroid/hardware/camera2/params/Face;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 95
    aget-object v5, v2, v9

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    .line 97
    aget-object v5, v2, v9

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 98
    aget-object v5, v2, v9

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getLeftEyePosition()Landroid/graphics/Point;

    move-result-object v5

    goto :goto_2

    .line 99
    :cond_4
    aget-object v5, v2, v9

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object v5

    invoke-direct {v0, v5}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->isValidEyePosition(Landroid/graphics/Point;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 100
    aget-object v5, v2, v9

    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getRightEyePosition()Landroid/graphics/Point;

    move-result-object v5

    goto :goto_2

    :cond_5
    const/4 v5, 0x0

    :goto_2
    move-object/from16 v17, v5

    .line 102
    aget v5, v3, v9

    .line 103
    sget-boolean v6, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v6, :cond_6

    .line 104
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v14, "Face rectangle: "

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/graphics/Rect;->toShortString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 105
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v14, "Smile score: "

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 108
    :cond_6
    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    .line 109
    aget-object v14, v2, v9

    invoke-virtual {v14}, Landroid/hardware/camera2/params/Face;->getScore()I

    move-result v14

    if-eq v14, v15, :cond_9

    if-eq v14, v10, :cond_8

    if-eq v14, v11, :cond_7

    :goto_3
    move-object v14, v6

    goto :goto_4

    .line 117
    :cond_7
    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->HUMAN_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    goto :goto_3

    .line 114
    :cond_8
    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    goto :goto_3

    .line 111
    :cond_9
    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    goto :goto_3

    .line 123
    :goto_4
    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_FACE:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    if-eq v14, v6, :cond_b

    sget-object v6, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;->ANIMAL_BODY:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;

    if-ne v14, v6, :cond_a

    goto :goto_5

    :cond_a
    move/from16 v18, v5

    goto :goto_6

    :cond_b
    :goto_5
    const/16 v18, 0x0

    .line 128
    :goto_6
    aget-object v5, v2, v9

    .line 133
    invoke-virtual {v5}, Landroid/hardware/camera2/params/Face;->getId()I

    move-result v19

    move-object v5, v12

    move v6, v8

    move-object/from16 v20, v7

    move/from16 v21, v8

    move-object/from16 v8, v17

    move/from16 v17, v9

    move/from16 v9, v18

    move/from16 v18, v10

    move/from16 v10, v19

    move/from16 v19, v11

    move-object v11, v14

    .line 128
    invoke-virtual/range {v5 .. v11}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;->addFaceResult(ILandroid/graphics/Rect;Landroid/graphics/Point;IILcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceRectType;)V

    if-eqz v16, :cond_c

    const/4 v5, 0x0

    .line 138
    aget v6, v4, v5

    aget v5, v4, v15

    aget v7, v4, v18

    aget v8, v4, v19

    move-object/from16 v9, v20

    invoke-virtual {v9, v6, v5, v7, v8}, Landroid/graphics/Rect;->contains(IIII)Z

    move-result v5

    if-eqz v5, :cond_c

    move/from16 v14, v21

    .line 141
    invoke-virtual {v12, v14}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;->setFrameResult(I)V

    goto :goto_7

    :cond_c
    move/from16 v14, v21

    :goto_7
    add-int/lit8 v8, v14, 0x1

    goto :goto_8

    :cond_d
    move v14, v8

    move/from16 v17, v9

    move/from16 v18, v10

    move/from16 v19, v11

    :goto_8
    add-int/lit8 v9, v17, 0x1

    move/from16 v10, v18

    move/from16 v11, v19

    const/4 v14, 0x0

    goto/16 :goto_1

    .line 149
    :cond_e
    iget-object v6, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceDataAccessLock:Ljava/lang/Object;

    monitor-enter v6

    .line 150
    :try_start_1
    iput-object v2, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaces:[Landroid/hardware/camera2/params/Face;

    .line 151
    iput-object v3, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSmileScores:[I

    .line 152
    iput-object v4, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mLastFaceSelectArea:[I

    .line 153
    monitor-exit v6

    goto :goto_9

    :catchall_0
    move-exception v0

    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    .line 78
    :try_start_2
    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    .line 156
    :cond_f
    :goto_9
    iget-object v2, v12, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;->extFaceList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_12

    .line 157
    iget v2, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mPreviousCountOfFacesDetected:I

    if-lez v2, :cond_10

    .line 159
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_11

    .line 160
    const-string v2, "Faces are lost."

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_a

    :cond_10
    if-nez v2, :cond_11

    return-void

    :cond_11
    :goto_a
    const/4 v2, 0x0

    .line 166
    iput v2, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mPreviousCountOfFacesDetected:I

    goto :goto_b

    :cond_12
    const/4 v2, 0x0

    .line 168
    iget-object v3, v12, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;->extFaceList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iput v3, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mPreviousCountOfFacesDetected:I

    .line 171
    :goto_b
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v3, :cond_13

    .line 172
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Detected Faces: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 176
    :cond_13
    iget-boolean v3, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mIsYuvFrameDrawSupported:Z

    if-nez v3, :cond_15

    .line 177
    sget-object v3, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_CONTROL_AF_FAILURE_REASON:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {v1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 179
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_14

    goto :goto_c

    :cond_14
    move v14, v2

    goto :goto_d

    :cond_15
    :goto_c
    move v14, v15

    :goto_d
    if-eqz p2, :cond_16

    .line 185
    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mFaceDetectionCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;

    invoke-interface {v0, v12, v15, v14, v13}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionCallback;->onFaceDetection(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;ZZZ)V

    goto :goto_e

    .line 188
    :cond_16
    iget-object v1, v0, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker$1;

    invoke-direct {v2, v0, v12, v14, v13}, Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/FaceDetectionResultChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FaceDetectionResult;ZZ)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_e
    return-void
.end method
