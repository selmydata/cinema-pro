.class public Lcom/sonymobile/cinemapro/device/FocusResultChecker;
.super Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;
.source "FocusResultChecker.java"


# static fields
.field private static final TRACE:Z = false


# instance fields
.field private mAfState:I

.field private mFocusCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

.field private mStart:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmFocusCallback(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mFocusCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    return-object p0
.end method

.method public constructor <init>(Landroid/os/Handler;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CaptureResultCheckerBase;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x0

    .line 21
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mStart:Z

    .line 26
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mFocusCallback:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$FocusCallback;

    return-void
.end method

.method private afStateToString(I)Ljava/lang/String;
    .locals 0

    packed-switch p1, :pswitch_data_0

    .line 95
    const-string p0, "unknown"

    return-object p0

    .line 93
    :pswitch_0
    const-string p0, "CONTROL_AF_STATE_PASSIVE_UNFOCUSED"

    return-object p0

    .line 91
    :pswitch_1
    const-string p0, "CONTROL_AF_STATE_NOT_FOCUSED_LOCKED"

    return-object p0

    .line 89
    :pswitch_2
    const-string p0, "CONTROL_AF_STATE_FOCUSED_LOCKED"

    return-object p0

    .line 87
    :pswitch_3
    const-string p0, "CONTROL_AF_STATE_ACTIVE_SCAN"

    return-object p0

    .line 85
    :pswitch_4
    const-string p0, "CONTROL_AF_STATE_PASSIVE_FOCUSED"

    return-object p0

    .line 83
    :pswitch_5
    const-string p0, "CONTROL_AF_STATE_PASSIVE_SCAN"

    return-object p0

    .line 81
    :pswitch_6
    const-string p0, "CONTROL_AF_STATE_INACTIVE"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public check(Lcom/sonymobile/cinemapro/device/CaptureResultHolder;)V
    .locals 3

    .line 32
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 33
    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mStart:Z

    if-nez v1, :cond_1

    const/4 p1, 0x1

    if-ne v0, p1, :cond_0

    .line 35
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mStart:Z

    :cond_0
    return-void

    .line 40
    :cond_1
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 41
    iget v1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mAfState:I

    if-ne v1, v0, :cond_2

    return-void

    .line 45
    :cond_2
    iput v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mAfState:I

    .line 47
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->LENS_FOCUS_DISTANCE:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/device/CaptureResultHolder;->getLatestValue(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 50
    iget v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mAfState:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    const/4 p1, 0x5

    if-eq v0, p1, :cond_3

    goto :goto_0

    .line 64
    :cond_3
    iget-object p1, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/device/FocusResultChecker$2;-><init>(Lcom/sonymobile/cinemapro/device/FocusResultChecker;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 73
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mStart:Z

    goto :goto_0

    .line 52
    :cond_4
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/cinemapro/device/FocusResultChecker$1;-><init>(Lcom/sonymobile/cinemapro/device/FocusResultChecker;F)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 61
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/device/FocusResultChecker;->mStart:Z

    :goto_0
    return-void
.end method
