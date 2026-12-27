.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;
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
    name = "ThermalMitigation"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;",
        ">;",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$Action;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum FAIL_TO_START:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum FORCE_QUIT:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

.field public static final enum HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;
    .locals 6

    .line 46
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FAIL_TO_START:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FORCE_QUIT:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    sget-object v3, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    sget-object v4, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    sget-object v5, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    filled-new-array/range {v0 .. v5}, [Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 47
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "FAIL_TO_START"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FAIL_TO_START:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 48
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "FORCE_QUIT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FORCE_QUIT:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 49
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "HEATED_OVER_COOLING_LOW"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 50
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "HEATED_OVER_COOLING_ULTRA_LOW"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 51
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "HEATED_OVER_COOLING_LOW_ON_STARTUP"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 52
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    const-string v1, "HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    .line 46
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 46
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;
    .locals 1

    .line 46
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;
    .locals 1

    .line 46
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    return-object v0
.end method
