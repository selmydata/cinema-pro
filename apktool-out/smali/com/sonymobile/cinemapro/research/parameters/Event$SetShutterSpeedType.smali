.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SetShutterSpeedType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

.field public static final enum AUTO:Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;
    .locals 1

    .line 77
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->AUTO:Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 78
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    const-string v1, "AUTO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->AUTO:Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    .line 77
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;
    .locals 1

    .line 77
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;
    .locals 1

    .line 77
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$SetShutterSpeedType;

    return-object v0
.end method
