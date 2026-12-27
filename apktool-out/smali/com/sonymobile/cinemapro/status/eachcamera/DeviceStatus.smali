.class public Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;
.super Lcom/sonymobile/cinemapro/status/EnumValue;
.source "DeviceStatus.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/EnumValue<",
        "Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;",
        ">;",
        "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;"
    }
.end annotation


# static fields
.field public static final DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

.field public static final KEY:Ljava/lang/String; = "device_status"

.field private static REQUIRED_PROVIDER_VERSION:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;->POWER_OFF:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    sput-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    const/16 v0, 0xe

    .line 26
    sput v0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;->REQUIRED_PROVIDER_VERSION:I

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/EnumValue;-><init>(Ljava/lang/Enum;)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 57
    const-string p0, "device_status"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 62
    sget p0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
