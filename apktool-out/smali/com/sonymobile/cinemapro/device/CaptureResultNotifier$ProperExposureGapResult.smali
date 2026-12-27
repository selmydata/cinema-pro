.class public Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;
.super Ljava/lang/Object;
.source "CaptureResultNotifier.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CaptureResultNotifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ProperExposureGapResult"
.end annotation


# instance fields
.field private mProperExposureGap:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    iput p1, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;->mProperExposureGap:I

    return-void
.end method


# virtual methods
.method public getProperExposureGap()I
    .locals 0

    .line 145
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;->mProperExposureGap:I

    return p0
.end method
