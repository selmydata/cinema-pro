.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Mic"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

.field public static final enum EXTERNAL:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

.field public static final enum MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;
    .locals 2

    .line 129
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->EXTERNAL:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    filled-new-array {v0, v1}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 130
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    const-string v1, "MIC"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->MIC:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    .line 131
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    const-string v1, "EXTERNAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->EXTERNAL:Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    .line 129
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 129
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;
    .locals 1

    .line 129
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;
    .locals 1

    .line 129
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$Mic;

    return-object v0
.end method
