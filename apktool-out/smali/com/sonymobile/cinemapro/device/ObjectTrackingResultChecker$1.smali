.class Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;
.super Ljava/lang/Object;
.source "ObjectTrackingResultChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

.field final synthetic val$objectTrackingResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;->val$objectTrackingResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->-$$Nest$fgetmObjectTrackingCallback(Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;->-$$Nest$fgetmObjectTrackingCallback(Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/ObjectTrackingResultChecker$1;->val$objectTrackingResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingCallback;->onObjectTracked(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ObjectTrackingResult;)V

    :cond_0
    return-void
.end method
