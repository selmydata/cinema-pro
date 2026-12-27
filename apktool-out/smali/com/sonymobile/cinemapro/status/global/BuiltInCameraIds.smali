.class public Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;
.super Lcom/sonymobile/cinemapro/status/CameraIdArrayValue;
.source "BuiltInCameraIds.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/GlobalCameraStatusValue;


# static fields
.field public static final DEFAULT_VALUE:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field public static final KEY:Ljava/lang/String; = "built_in_camera_ids"

.field private static REQUIRED_PROVIDER_VERSION:I = 0xe


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    new-array v0, v0, [Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    sput-object v0, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;->DEFAULT_VALUE:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-void
.end method

.method public varargs constructor <init>([Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/CameraIdArrayValue;-><init>([Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 39
    const-string p0, "built_in_camera_ids"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 44
    sget p0, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
