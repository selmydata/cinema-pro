.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "GlobalMenuSetting"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

.field public static final enum METER_MANUAL:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

.field public static final enum TIPS:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

.field public static final enum WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;
    .locals 3

    .line 81
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->METER_MANUAL:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->TIPS:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 82
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    const-string v1, "WIND_NOISE_REDUCTION"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->WIND_NOISE_REDUCTION:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    .line 83
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    const-string v1, "METER_MANUAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->METER_MANUAL:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    .line 84
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    const-string v1, "TIPS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->TIPS:Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    .line 81
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 81
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;
    .locals 1

    .line 81
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;
    .locals 1

    .line 81
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$GlobalMenuSetting;

    return-object v0
.end method
