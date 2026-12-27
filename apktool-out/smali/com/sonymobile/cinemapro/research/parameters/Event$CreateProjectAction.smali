.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;
.super Ljava/lang/Enum;
.source "Event.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/research/parameters/Event$Action;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CreateProjectAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;",
        ">;",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Action;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

.field public static final enum CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

.field public static final enum CREATE:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

.field public static final enum LOAD:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;
    .locals 3

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CREATE:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->LOAD:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 36
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    const-string v1, "CREATE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CREATE:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    const-string v1, "CANCEL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->CANCEL:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    const-string v1, "LOAD"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->LOAD:Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    .line 35
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;
    .locals 1

    .line 35
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;
    .locals 1

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$CreateProjectAction;

    return-object v0
.end method
