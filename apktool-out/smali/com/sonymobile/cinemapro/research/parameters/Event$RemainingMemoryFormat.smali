.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RemainingMemoryFormat"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

.field public static final enum REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;
    .locals 1

    .line 125
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 126
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    const-string v1, "REMAINING_MEMORY_FORMAT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->REMAINING_MEMORY_FORMAT:Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    .line 125
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;
    .locals 1

    .line 125
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;
    .locals 1

    .line 125
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$RemainingMemoryFormat;

    return-object v0
.end method
