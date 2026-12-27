.class public Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;
.super Ljava/lang/Object;
.source "CaptureResultNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CaptureResultNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WbCustomStatusResult"
.end annotation


# instance fields
.field public mCustomGm:F

.field public mCustomRatio:[I

.field public mCustomTemperature:F

.field public mStatus:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;[IFF)V
    .locals 0

    .line 401
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mStatus:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;

    .line 403
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomRatio:[I

    .line 404
    iput p3, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomTemperature:F

    .line 405
    iput p4, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;->mCustomGm:F

    return-void
.end method
