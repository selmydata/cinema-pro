.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateNone"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1224
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    .line 1225
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_NONE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method


# virtual methods
.method public varargs handleInitialize([Ljava/lang/Object;)V
    .locals 3

    .line 1230
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateInitialize;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateInitialize;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateInitialize-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1235
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateNone;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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
