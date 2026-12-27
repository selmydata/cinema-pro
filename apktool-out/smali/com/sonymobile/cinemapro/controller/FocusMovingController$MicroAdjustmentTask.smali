.class Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;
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
    name = "MicroAdjustmentTask"
.end annotation


# instance fields
.field private mCurrentValue:I

.field private mIsExecuteOnce:Z

.field private mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

.field private final mMoveFrom:I

.field private final mMoveTo:I

.field private final mVelocity:I

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;IIIZLcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 0

    .line 227
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 228
    iput p2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mMoveFrom:I

    .line 229
    iput p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mMoveTo:I

    .line 230
    iput p4, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mVelocity:I

    .line 231
    iput p2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    .line 232
    iput-boolean p5, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mIsExecuteOnce:Z

    .line 233
    iput-object p6, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 238
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmIsCanceled(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 242
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mMoveTo:I

    iget v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mMoveFrom:I

    if-le v0, v1, :cond_1

    .line 243
    iget v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    iget v2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mVelocity:I

    add-int/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    goto :goto_0

    .line 245
    :cond_1
    iget v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    iget v2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mVelocity:I

    sub-int/2addr v1, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    .line 248
    :goto_0
    iget v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    iget v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mMoveTo:I

    if-eq v0, v1, :cond_2

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mIsExecuteOnce:Z

    if-nez v0, :cond_2

    .line 249
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->this$0:Lcom/sonymobile/cinemapro/controller/FocusMovingController;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->-$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 252
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mListener:Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;->mCurrentValue:I

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;->onFocusMoved(I)V

    return-void
.end method
