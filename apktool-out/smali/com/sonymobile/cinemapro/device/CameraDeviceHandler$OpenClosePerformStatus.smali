.class final enum Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;
.super Ljava/lang/Enum;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "OpenClosePerformStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

.field public static final enum CAMERA_CLOSED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

.field public static final enum CAMERA_OPENED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

.field public static final enum NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;


# direct methods
.method private static synthetic $values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;
    .locals 3

    .line 477
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    sget-object v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->CAMERA_OPENED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->CAMERA_CLOSED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    filled-new-array {v0, v1, v2}, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 478
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->NONE:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    .line 479
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    const-string v1, "CAMERA_OPENED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->CAMERA_OPENED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    .line 480
    new-instance v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    const-string v1, "CAMERA_CLOSED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->CAMERA_CLOSED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    .line 477
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->$values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 477
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;
    .locals 1

    .line 477
    const-class v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    return-object p0
.end method

.method public static values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;
    .locals 1

    .line 477
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->$VALUES:[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    invoke-virtual {v0}, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    return-object v0
.end method
