.class public final enum Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
.super Ljava/lang/Enum;
.source "VolumeKey.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

.field public static final enum FOCUS:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

.field public static final enum OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

.field public static final enum RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

.field public static final enum VOLUME:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

.field public static final enum ZOOM:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 5

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    sget-object v1, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->VOLUME:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    sget-object v2, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->FOCUS:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    sget-object v3, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ZOOM:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    sget-object v4, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 11
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    const-string v1, "RECORDING"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->RECORDING:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 12
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    const-string v1, "VOLUME"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->VOLUME:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 13
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    const-string v1, "FOCUS"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->FOCUS:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 14
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    const-string v1, "ZOOM"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->ZOOM:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 15
    new-instance v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    const-string v1, "OFF"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->OFF:Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    .line 10
    invoke-static {}, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->$values()[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 1

    .line 10
    const-class v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;
    .locals 1

    .line 10
    sget-object v0, Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->$VALUES:[Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;

    return-object v0
.end method
