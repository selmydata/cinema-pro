.class Lcom/sonymobile/cinemapro/view/ViewBinder$27;
.super Ljava/lang/Object;
.source "ViewBinder.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/view/ViewBinder;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

.field final synthetic val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/view/ViewBinder;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 830
    iput-object p1, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$27;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$27;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 834
    iget-object v0, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$27;->this$0:Lcom/sonymobile/cinemapro/view/ViewBinder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->-$$Nest$fgetmProperExposureGapChangedListeners(Lcom/sonymobile/cinemapro/view/ViewBinder;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;

    .line 835
    iget-object v2, p0, Lcom/sonymobile/cinemapro/view/ViewBinder$27;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/CameraAccessor$ProperExposureGapChangedListener;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    goto :goto_0

    :cond_0
    return-void
.end method
