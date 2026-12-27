.class public Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "PoseRotationResultChecker.java"


# instance fields
.field private mPoseRotationCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;

.field private mPoseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;


# direct methods
.method static bridge synthetic -$$Nest$fgetmPoseRotationCallback(Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mPoseRotationCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    .line 24
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mPoseRotationCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;

    .line 25
    new-instance p1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-direct {p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;-><init>()V

    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mPoseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    return-void
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 2

    .line 30
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_POSE_ROTATION:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    if-nez p1, :cond_0

    return-void

    .line 35
    :cond_0
    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-direct {v0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;-><init>([F)V

    .line 36
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mPoseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;->getPoseRotation()[F

    move-result-object v1

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([F[F)Z

    move-result p1

    if-nez p1, :cond_1

    .line 37
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mPoseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    .line 38
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;

    invoke-direct {v1, p0, v0}, Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method
