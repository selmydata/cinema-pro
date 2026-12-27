.class Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StatePrepareForRecording"
.end annotation


# instance fields
.field private mIsPrepareStopping:Z

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsPrepareStopping(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->mIsPrepareStopping:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsPrepareStopping(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->mIsPrepareStopping:Z

    return-void
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1736
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone-IA;)V

    const/4 p1, 0x0

    .line 1734
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->mIsPrepareStopping:Z

    .line 1737
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PREPARE_FOR_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method


# virtual methods
.method public varargs handleOnRecordingError([Ljava/lang/Object;)V
    .locals 0

    .line 1772
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoHandleRecordingError(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method public varargs handleOnRecordingStarted([Ljava/lang/Object;)V
    .locals 1

    .line 1752
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1747
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZLcom/sonymobile/cinemapro/controller/StateMachine$StatePause-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleStopRecording([Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x1

    .line 1742
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->mIsPrepareStopping:Z

    return-void
.end method
