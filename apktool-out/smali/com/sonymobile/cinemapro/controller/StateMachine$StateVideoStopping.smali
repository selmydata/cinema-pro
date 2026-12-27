.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateVideoStopping"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateVideoStopping"


# instance fields
.field private final mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1807
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->SUCCESS:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V
    .locals 0

    .line 1801
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1802
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STOPPING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 1803
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    return-void
.end method


# virtual methods
.method public varargs handleOnVideoRecordingDone([Ljava/lang/Object;)V
    .locals 4

    .line 1812
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p0, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1817
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStopping;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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
