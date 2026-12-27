.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateVideoBase"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1780
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    return-void
.end method


# virtual methods
.method public varargs handleOnHeatedOverCritical([Ljava/lang/Object;)V
    .locals 2

    .line 1789
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1790
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoStopRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    .line 1792
    :cond_0
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnHeatedOverCritical([Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleOnRecordingError([Ljava/lang/Object;)V
    .locals 0

    .line 1784
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mdoHandleRecordingError(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method
