.class public Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;
.super Lcom/sonymobile/cinemapro/status/EnumValue;
.source "PhotoLight.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/EnumValue<",
        "Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;",
        ">;",
        "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;"
    }
.end annotation


# static fields
.field public static final DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;

.field public static final KEY:Ljava/lang/String; = "photo_light"

.field private static REQUIRED_PROVIDER_VERSION:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;

    sput-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;

    const/16 v0, 0xe

    .line 26
    sput v0, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;->REQUIRED_PROVIDER_VERSION:I

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;)V
    .locals 0

    .line 50
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/EnumValue;-><init>(Ljava/lang/Enum;)V

    return-void
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 55
    const-string p0, "photo_light"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 60
    sget p0, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
