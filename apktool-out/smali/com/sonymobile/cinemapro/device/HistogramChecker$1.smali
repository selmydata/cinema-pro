.class Lcom/sonymobile/cinemapro/device/HistogramChecker$1;
.super Ljava/lang/Object;
.source "HistogramChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/HistogramChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/HistogramChecker;

.field final synthetic val$histogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/HistogramChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 68
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;->val$histogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/HistogramChecker;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/HistogramChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/HistogramChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/HistogramChecker;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/HistogramChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/HistogramChecker$1;->val$histogramResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResultCallback;->onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    :cond_0
    return-void
.end method
