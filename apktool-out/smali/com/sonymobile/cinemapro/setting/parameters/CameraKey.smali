.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
.super Ljava/lang/Enum;
.source "CameraKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

.field public static final enum GRAB:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

.field public static final enum RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 3

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->GRAB:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    const-string v1, "RECORDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    const-string v1, "GRAB"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->GRAB:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    const-string v1, "OFF"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    .line 11
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 1

    .line 11
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;
    .locals 1

    .line 11
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;

    return-object v0
.end method
