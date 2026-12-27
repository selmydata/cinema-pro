.class public Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;
.super Lcom/sonymobile/cinemapro/status/EnumValue;
.source "Hdr.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/EnumValue<",
        "Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;",
        ">;",
        "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;"
    }
.end annotation


# static fields
.field public static final DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

.field public static final KEY:Ljava/lang/String; = "hdr"

.field private static REQUIRED_PROVIDER_VERSION:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    sput-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    const/16 v0, 0xe

    .line 23
    sput v0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;->REQUIRED_PROVIDER_VERSION:I

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/EnumValue;-><init>(Ljava/lang/Enum;)V

    return-void
.end method

.method public static fromCameraParameter(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;
    .locals 1

    .line 26
    sget-object v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_ON:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-ne p0, v0, :cond_0

    .line 27
    sget-object p0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;->ON:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    return-object p0

    .line 29
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    return-object p0
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 60
    const-string p0, "hdr"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 65
    sget p0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
