.class Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;
.super Ljava/lang/Object;
.source "WbStatusChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/WbStatusChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

.field final synthetic val$gm:F

.field final synthetic val$ratio:[I

.field final synthetic val$temperature:F


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/WbStatusChecker;[IFF)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$ratio:[I

    iput p3, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$temperature:F

    iput p4, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$gm:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 59
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/WbStatusChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/WbStatusChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;

    move-result-object v0

    new-instance v1, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/WbStatusChecker;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/device/WbStatusChecker;->-$$Nest$fgetmStatus(Lcom/sonymobile/cinemapro/device/WbStatusChecker;)I

    move-result v2

    .line 61
    invoke-static {v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;->getStatus(I)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$ratio:[I

    iget v4, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$temperature:F

    iget p0, p0, Lcom/sonymobile/cinemapro/device/WbStatusChecker$1;->val$gm:F

    invoke-direct {v1, v2, v3, v4, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;-><init>(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatus;[IFF)V

    .line 60
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbStateChangedCallback;->onStatusChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$WbCustomStatusResult;)V

    :cond_0
    return-void
.end method
