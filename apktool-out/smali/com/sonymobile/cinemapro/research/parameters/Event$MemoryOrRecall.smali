.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "MemoryOrRecall"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

.field public static final enum MEMORY:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

.field public static final enum RECALL:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;
    .locals 2

    .line 148
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->MEMORY:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->RECALL:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 149
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    const-string v1, "MEMORY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->MEMORY:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    .line 150
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    const-string v1, "RECALL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->RECALL:Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    .line 148
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 148
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;
    .locals 1

    .line 148
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;
    .locals 1

    .line 148
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$MemoryOrRecall;

    return-object v0
.end method
