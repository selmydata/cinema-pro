.class public final enum Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;
.super Ljava/lang/Enum;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "StaticEvent"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

.field public static final enum EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;
    .locals 1

    .line 562
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 563
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    const-string v1, "EVENT_ON_RECORDING_STARTED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->EVENT_ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    .line 562
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->$values()[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 562
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;
    .locals 1

    .line 562
    const-class v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;
    .locals 1

    .line 562
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/controller/StateMachine$StaticEvent;

    return-object v0
.end method
