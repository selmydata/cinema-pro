.class Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;
.super Landroid/os/Handler;
.source "FocusMovingController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/FocusMovingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;Landroid/os/Looper;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 7

    .line 40
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmIsCanceled(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 43
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fputmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;J)V

    .line 44
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmPostTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 45
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v3

    invoke-static {v2, v3, v4}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fputmPostTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;J)V

    .line 46
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmRequestTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v2

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmPullFocusSpeed(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)F

    move-result v4

    const/high16 v5, 0x447a0000    # 1000.0f

    mul-float/2addr v4, v5

    float-to-long v4, v4

    add-long/2addr v2, v4

    .line 47
    iget-object v4, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v4, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    .line 48
    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v5

    cmp-long v2, v5, v2

    if-gtz v2, :cond_2

    .line 49
    iget p1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v4, p1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;->onFocusMoved(I)V

    .line 50
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Landroid/os/Handler;

    move-result-object p1

    new-instance v2, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {v2, v3, v4}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;-><init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    .line 51
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v3

    int-to-long v3, v3

    cmp-long v3, v0, v3

    if-nez v3, :cond_1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result p0

    int-to-long v0, p0

    goto :goto_0

    .line 52
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result p0

    int-to-long v3, p0

    rem-long/2addr v0, v3

    .line 50
    :goto_0
    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1

    .line 54
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmMarkerValue(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result p0

    invoke-interface {v4, p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;->onFocusMoved(I)V

    :goto_1
    return-void
.end method
