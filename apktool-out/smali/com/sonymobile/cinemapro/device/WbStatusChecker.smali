.class public Lcom/sonymobile/cinemapro/device/WbStatusChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "WbStatusChecker.java"


# instance fields
.field private mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;

.field private mIsTemperatureSupported:Z

.field private mStatus:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/WbStatusChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStatus(Lcom/sonymobile/cinemapro/device/WbStatusChecker;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mStatus:I

    return p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    .line 28
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;

    .line 29
    invoke-static {p3}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isWbTemperatureSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mIsTemperatureSupported:Z

    return-void
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 4

    .line 34
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    const-string v0, "check() E"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 36
    :cond_0
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_CONTROL_WB_CUSTOM_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 37
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 38
    iget v1, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mStatus:I

    if-ne v1, v0, :cond_2

    .line 39
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz p0, :cond_1

    const-string p0, "same to previous value of CONTROL_WB_CUSTOM_STATE"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    return-void

    .line 42
    :cond_2
    iput v0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mStatus:I

    .line 43
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_CONTROL_WB_CUSTOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    .line 44
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    .line 47
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mIsTemperatureSupported:Z

    if-eqz v1, :cond_3

    .line 48
    sget-object v1, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_CONTROL_WB_CUSTOM_TEMPERATURE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 49
    invoke-virtual {p1, v1}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    const/4 v1, 0x0

    .line 50
    aget v1, p1, v1

    const/4 v2, 0x1

    .line 51
    aget p1, p1, v2

    goto :goto_0

    :cond_3
    const v1, 0x45abe000    # 5500.0f

    const/4 p1, 0x0

    .line 56
    :goto_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;

    invoke-direct {v3, p0, v0, v1, p1}, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/WbStatusChecker;[IFF)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
