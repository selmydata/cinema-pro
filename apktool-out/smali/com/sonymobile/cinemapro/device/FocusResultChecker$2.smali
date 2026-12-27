.class Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;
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


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 67
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->-$$Nest$fgetmFocusCallback(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 68
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;->this$0:Lcom/sonymobile/cinemapro/device/FocusResultChecker;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->-$$Nest$fgetmFocusCallback(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    move-result-object p0

    new-instance v0, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;-><init>(FZ)V

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;->onFocusRangeChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusRangeResult;)V

    :cond_0
    return-void
.end method
