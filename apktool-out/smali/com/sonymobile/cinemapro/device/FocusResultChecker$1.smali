.class Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;
.super Ljava/lang/Object;
.source "FocusResultChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/FocusResultChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

.field final synthetic val$focusDistance:F


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/FocusResultChecker;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    iput p2, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;->val$focusDistance:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->-$$Nest$fgetmFocusCallback(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->-$$Nest$fgetmFocusCallback(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;

    iget p0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;->val$focusDistance:F

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;-><init>(FZ)V

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;->onFocusRangeChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;)V

    :cond_0
    return-void
.end method
