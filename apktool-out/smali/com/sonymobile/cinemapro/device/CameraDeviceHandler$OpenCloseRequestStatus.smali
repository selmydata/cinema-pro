.class final enum Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;
.super Ljava/lang/Enum;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "OpenCloseRequestStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

.field public static final enum CAMERA_CLOSING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

.field public static final enum CAMERA_OPENING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

.field public static final enum NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;
    .locals 3

    .line 470
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_OPENING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_CLOSING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 471
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    .line 472
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    const-string v1, "CAMERA_OPENING"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_OPENING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    .line 473
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    const-string v1, "CAMERA_CLOSING"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_CLOSING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    .line 470
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->$values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 470
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;
    .locals 1

    .line 470
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;
    .locals 1

    .line 470
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    return-object v0
.end method
