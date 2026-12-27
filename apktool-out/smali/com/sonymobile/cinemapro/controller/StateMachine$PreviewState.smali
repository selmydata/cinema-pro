.class final enum Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
.super Ljava/lang/Enum;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "PreviewState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

.field public static final enum PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

.field public static final enum READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
    .locals 2

    .line 218
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 219
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    const-string v1, "PREPARE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    .line 220
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    const-string v1, "READY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->READY:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    .line 218
    invoke-static {}, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->$values()[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 218
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
    .locals 1

    .line 218
    const-class v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;
    .locals 1

    .line 218
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->$VALUES:[Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    return-object v0
.end method
