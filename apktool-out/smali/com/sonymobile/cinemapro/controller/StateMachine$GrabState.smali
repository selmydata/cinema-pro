.class final enum Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;
.super Ljava/lang/Enum;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "GrabState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

.field public static final enum STATE_GRABBING:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

.field public static final enum STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;
    .locals 2

    .line 472
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_GRABBING:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 473
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    const-string v1, "STATE_NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    .line 474
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    const-string v1, "STATE_GRABBING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->STATE_GRABBING:Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    .line 472
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->$values()[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 472
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;
    .locals 1

    .line 472
    const-class v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;
    .locals 1

    .line 472
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/controller/StateMachine$GrabState;

    return-object v0
.end method
