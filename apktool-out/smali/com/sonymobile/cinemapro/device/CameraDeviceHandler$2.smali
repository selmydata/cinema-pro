.class synthetic Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$2;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenClosePerformStatus:[I

.field static final synthetic $SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenCloseRequestStatus:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 294
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$2;->$SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenClosePerformStatus:[I

    const/4 v1, 0x1

    :try_start_0
    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->CAMERA_CLOSED:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenClosePerformStatus;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    .line 285
    :catch_0
    invoke-static {}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->values()[Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$2;->$SwitchMap$com$sonymobile$cinemapro$device$CameraDeviceHandler$OpenCloseRequestStatus:[I

    :try_start_1
    sget-object v2, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->CAMERA_CLOSING:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$OpenCloseRequestStatus;->ordinal()I

    move-result v2

    aput v1, v0, v2
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
