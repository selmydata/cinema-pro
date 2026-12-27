.class public Lcom/sonymobile/cinemapro/controller/FocusMovingController;
.super Ljava/lang/Object;
.source "FocusMovingController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;,
        Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;,
        Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;
    }
.end annotation


# static fields
.field private static final MICRO_ADJUSTMENT_VELOCITY:I = 0x2

.field private static final UPDATE_INTERVAL_DIVISOR:I = 0x2


# instance fields
.field private final mCallBackHandler:Landroid/os/Handler;

.field private mCurrentFocus:I

.field private mCurrentTimeMillis:J

.field private final mHandler:Landroid/os/Handler;

.field private mIsCanceled:Z

.field private mMarkerValue:I

.field private mMovePosition:I

.field private mPostTimeMillis:J

.field private mPullFocusSpeed:F

.field private mRequestTimeMillis:J

.field private mUpdateDurationMillis:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallBackHandler(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCallBackHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentFocus(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCurrentFocus:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCurrentTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCanceled(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mIsCanceled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMarkerValue(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mMarkerValue:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPostTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mPostTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmPullFocusSpeed(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)F
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mPullFocusSpeed:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRequestTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)J
    .locals 2

    iget-wide v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mRequestTimeMillis:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmUpdateDurationMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;)I
    .locals 0

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;J)V
    .locals 0

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCurrentTimeMillis:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPostTimeMillis(Lcom/sonymobile/cinemapro/controller/FocusMovingController;J)V
    .locals 0

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mPostTimeMillis:J

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;

    .line 38
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$1;-><init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCallBackHandler:Landroid/os/Handler;

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    const/4 v0, 0x1

    .line 158
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mIsCanceled:Z

    .line 159
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 8

    .line 146
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    const/16 v0, 0x3e8

    .line 147
    div-int/2addr v0, p3

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    const/4 p3, 0x0

    .line 148
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mIsCanceled:Z

    .line 149
    iget-object p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;

    const/4 v5, 0x1

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;-><init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;IIIZLcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    int-to-long p0, p0

    invoke-virtual {p3, v7, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public requestMicroAdjustment(IIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 6

    const/4 v4, 0x2

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    .line 131
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->requestMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    return-void
.end method

.method public startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 8

    .line 113
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    const/16 v0, 0x3e8

    .line 114
    div-int/2addr v0, p3

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    const/4 p3, 0x0

    .line 115
    iput-boolean p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mIsCanceled:Z

    .line 116
    iget-object p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    new-instance v7, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$MicroAdjustmentTask;-><init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;IIIZLcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    int-to-long p0, p0

    invoke-virtual {p3, v7, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public startMicroAdjustment(IIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 6

    const/4 v4, 0x2

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-object v5, p4

    .line 98
    invoke-virtual/range {v0 .. v5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->startMicroAdjustment(IIIILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    return-void
.end method

.method public startMoveFocus(IIFILcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->cancel()V

    .line 76
    iput p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mCurrentFocus:I

    .line 77
    iput p2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mMovePosition:I

    .line 78
    iput p3, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mPullFocusSpeed:F

    const/16 p1, 0x3e8

    .line 79
    div-int/2addr p1, p4

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    .line 80
    iput p2, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mMarkerValue:I

    .line 81
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mRequestTimeMillis:J

    .line 82
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mPostTimeMillis:J

    const/4 p1, 0x0

    .line 83
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mIsCanceled:Z

    .line 84
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mHandler:Landroid/os/Handler;

    new-instance p2, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;

    invoke-direct {p2, p0, p5}, Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingTask;-><init>(Lcom/sonymobile/cinemapro/controller/FocusMovingController;Lcom/sonymobile/cinemapro/controller/FocusMovingController$FocusMovingControlListener;)V

    iget p0, p0, Lcom/sonymobile/cinemapro/controller/FocusMovingController;->mUpdateDurationMillis:I

    int-to-long p3, p0

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
