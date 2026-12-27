.class Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;
.super Ljava/lang/Object;
.source "FocusMovingController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/FocusMovingController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FocusMovingTask"
.end annotation


# instance fields
.field private mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 185
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmMarkerValue(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    .line 188
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmMarkerValue(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v1

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v3

    goto :goto_1

    .line 190
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v1

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmMarkerValue(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v3

    :goto_1
    sub-int/2addr v1, v3

    .line 192
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmPullFocusSpeed(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)F

    move-result v3

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float/2addr v3, v4

    iget-object v4, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v4}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-double v3, v3

    .line 193
    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v5

    iget-object v7, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v7}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmRequestTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_2

    .line 194
    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v5

    iget-object v7, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v7}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmRequestTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-double v5, v5

    goto :goto_2

    :cond_2
    iget-object v5, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v5

    int-to-double v5, v5

    .line 195
    :goto_2
    iget-object v7, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v7}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v7

    int-to-double v7, v7

    div-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    .line 196
    new-instance v7, Ljava/math/BigDecimal;

    int-to-double v8, v1

    div-double/2addr v8, v3

    invoke-direct {v7, v8, v9}, Ljava/math/BigDecimal;-><init>(D)V

    const/4 v1, 0x2

    const/4 v3, 0x4

    .line 197
    invoke-virtual {v7, v1, v3}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v1

    .line 199
    new-instance v4, Landroid/os/Message;

    invoke-direct {v4}, Landroid/os/Message;-><init>()V

    .line 200
    new-instance v7, Ljava/math/BigDecimal;

    invoke-direct {v7, v5, v6}, Ljava/math/BigDecimal;-><init>(D)V

    invoke-virtual {v1, v7}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v1

    .line 201
    invoke-virtual {v1, v2, v3}, Ljava/math/BigDecimal;->setScale(II)Ljava/math/BigDecimal;

    move-result-object v1

    if-eqz v0, :cond_3

    .line 203
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v0

    invoke-virtual {v1}, Ljava/math/BigDecimal;->intValue()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, v4, Landroid/os/Message;->arg1:I

    goto :goto_3

    .line 205
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v0

    invoke-virtual {v1}, Ljava/math/BigDecimal;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, v4, Landroid/os/Message;->arg1:I

    .line 207
    :goto_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    iput-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 208
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmCallBackHandler(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p0, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
