.class public Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "ZoomRatioChecker.java"


# instance fields
.field private final mZoomCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmZoomCallback(Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;->mZoomCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    .line 20
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;->mZoomCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;

    return-void
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 2

    .line 25
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_ZOOM_RATIO:Landroid/hardware/camera2/CaptureResult$Key;

    .line 26
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 28
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
