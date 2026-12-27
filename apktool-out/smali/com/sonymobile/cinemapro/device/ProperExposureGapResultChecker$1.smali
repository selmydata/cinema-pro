.class Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;
.super Ljava/lang/Object;
.source "ProperExposureGapResultChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

.field final synthetic val$properExposureGap:I


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    iput p2, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;->val$properExposureGap:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;->-$$Nest$fgetmProperExposureGapChangedCallback(Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    iget p0, p0, Lcom/sonymobile/cinemapro/device/ProperExposureGapResultChecker$1;->val$properExposureGap:I

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;-><init>(I)V

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapChangedCallback;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    return-void
.end method
