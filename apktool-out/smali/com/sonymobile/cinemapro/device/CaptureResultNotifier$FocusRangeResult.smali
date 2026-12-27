.class public Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;
.super Ljava/lang/Object;
.source "CaptureResultNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CaptureResultNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FocusRangeResult"
.end annotation


# instance fields
.field private mDistance:F

.field private mIsSuccess:Z


# direct methods
.method public constructor <init>(FZ)V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 163
    iput p1, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->mDistance:F

    .line 164
    iput-boolean p2, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->mIsSuccess:Z

    return-void
.end method


# virtual methods
.method public getDistance()F
    .locals 0

    .line 173
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->mDistance:F

    return p0
.end method

.method public isSuccess()Z
    .locals 0

    .line 182
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;->mIsSuccess:Z

    return p0
.end method
