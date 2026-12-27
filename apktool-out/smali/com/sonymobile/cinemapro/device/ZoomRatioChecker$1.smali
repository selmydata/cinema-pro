.class Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;
.super Ljava/lang/Object;
.source "ZoomRatioChecker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;->check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

.field final synthetic val$zoomRatioResult:F


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;F)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    iput p2, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;->val$zoomRatioResult:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;->this$0:Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;->-$$Nest$fgetmZoomCallback(Lcom/sonymobile/cinemapro/device/ZoomRatioChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;

    move-result-object v0

    iget p0, p0, Lcom/sonymobile/cinemapro/device/ZoomRatioChecker$1;->val$zoomRatioResult:F

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ZoomRatioCallback;->onZoomRatioChanged(F)V

    return-void
.end method
