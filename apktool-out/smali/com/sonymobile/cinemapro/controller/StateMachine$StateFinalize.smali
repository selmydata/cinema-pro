.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateFinalize"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 2231
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    .line 2232
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_FINALIZE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 1

    .line 2237
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke StateFinalize"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 2240
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstoreSavingRequestList(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method
