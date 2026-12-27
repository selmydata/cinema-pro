.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateVideoStore"
.end annotation


# instance fields
.field private final mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 1

    .line 1929
    sget-object v0, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->SUCCESS:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V
    .locals 0

    .line 1923
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoBase;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1924
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_VIDEO_STORE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 1925
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;)V

    return-void
.end method


# virtual methods
.method public varargs handleOnStoreRequested([Ljava/lang/Object;)V
    .locals 1

    .line 1934
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1935
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$4;->$SwitchMap$com$sonymobile$cinemapro$recorder$RecorderController$Result:[I

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->mResult:Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/RecorderController$Result;->ordinal()I

    move-result v0

    aget p1, p1, v0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1941
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onMaxFileSizeReached()V

    goto :goto_0

    .line 1937
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onMaxDurationReached()V

    :goto_0
    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1948
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateVideoStore;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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
