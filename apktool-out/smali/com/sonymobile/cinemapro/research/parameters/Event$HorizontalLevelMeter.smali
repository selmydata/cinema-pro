.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HorizontalLevelMeter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

.field public static final enum HORIZONTAL_LEVEL_METER:Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;
    .locals 1

    .line 91
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->HORIZONTAL_LEVEL_METER:Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    filled-new-array {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 92
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    const-string v1, "HORIZONTAL_LEVEL_METER"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->HORIZONTAL_LEVEL_METER:Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    .line 91
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 91
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;
    .locals 1

    .line 91
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;
    .locals 1

    .line 91
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$HorizontalLevelMeter;

    return-object v0
.end method
