.class public Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "ProperExposureGapResultChecker.java"


# static fields
.field private static final TRACE:Z = false


# instance fields
.field private mPrevProperExposureGap:I

.field private final mProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;


# direct methods
.method static bridge synthetic -$$Nest$fgetmProperExposureGapChangedCallback(Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->mProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    .line 27
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->mProperExposureGapChangedCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;

    return-void
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 2

    .line 32
    sget-object v0, Lcom/sonymobile/camera/device/SomcCaptureResultKeys;->SONYMOBILE_SENSOR_PROPER_EXPOSURE_GAP:Landroid/hardware/camera2/CaptureResult$Key;

    .line 33
    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 34
    iget v0, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->mPrevProperExposureGap:I

    if-ne v0, p1, :cond_0

    return-void

    .line 38
    :cond_0
    iput p1, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->mPrevProperExposureGap:I

    .line 40
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
