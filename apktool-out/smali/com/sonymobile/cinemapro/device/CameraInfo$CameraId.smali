.class public final enum Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
.super Ljava/lang/Enum;
.source "CameraInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CameraId"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public static final enum EXTERNAL:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public static final enum PHYSICAL_1:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public static final enum PHYSICAL_2:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public static final enum PHYSICAL_3:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 4

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_1:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_2:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_3:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    sget-object v3, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->EXTERNAL:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    filled-new-array {v0, v1, v2, v3}, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 36
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    const-string v1, "PHYSICAL_1"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_1:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 37
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    const-string v1, "PHYSICAL_2"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_2:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 38
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    const-string v1, "PHYSICAL_3"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->PHYSICAL_3:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 39
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    const-string v1, "EXTERNAL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->EXTERNAL:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 35
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->$values()[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 1

    .line 35
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 1

    .line 35
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-object v0
.end method


# virtual methods
.method public getCameraDeviceId()Ljava/lang/String;
    .locals 1

    .line 43
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getAvailableCameraIdsMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method
