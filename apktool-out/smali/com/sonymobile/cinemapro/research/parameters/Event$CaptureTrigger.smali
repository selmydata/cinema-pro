.class public final enum Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;
.super Ljava/lang/Enum;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/research/parameters/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CaptureTrigger"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

.field public static final enum CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

.field public static final enum SW_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

.field public static final enum VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;
    .locals 3

    .line 119
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->SW_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    sget-object v2, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 120
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    const-string v1, "SW_BUTTON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->SW_BUTTON:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 121
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    const-string v1, "CAMERA_KEY"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->CAMERA_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 122
    new-instance v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    const-string v1, "VOLUME_KEY"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->VOLUME_KEY:Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    .line 119
    invoke-static {}, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->$values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 119
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;
    .locals 1

    .line 119
    const-class v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;
    .locals 1

    .line 119
    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->$VALUES:[Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/research/parameters/Event$CaptureTrigger;

    return-object v0
.end method
