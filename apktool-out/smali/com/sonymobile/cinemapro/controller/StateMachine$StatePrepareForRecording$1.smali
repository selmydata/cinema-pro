.class Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->handleOnRecordingStarted([Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;)V
    .locals 0

    .line 1752
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1755
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    monitor-enter v0

    .line 1756
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-ne v1, v2, :cond_0

    .line 1757
    monitor-exit v0

    return-void

    .line 1759
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1760
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mtransitionToRecordingState(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1761
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onStartRecording()V

    .line 1762
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->-$$Nest$fgetmIsPrepareStopping(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1763
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_STOP_RECORDING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 1764
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;

    invoke-static {p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;->-$$Nest$fputmIsPrepareStopping(Lcom/sonymobile/cinemapro/controller/StateMachine$StatePrepareForRecording;Z)V

    :cond_1
    return-void

    :catchall_0
    move-exception p0

    .line 1759
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
