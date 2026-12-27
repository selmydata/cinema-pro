.class public Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;
.super Lcom/sonymobile/cinemapro/status/EnumValue;
.source "VideoStabilizerStatus.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/EnumValue<",
        "Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;",
        ">;",
        "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;"
    }
.end annotation


# static fields
.field public static final DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

.field public static final KEY:Ljava/lang/String; = "video_stabilizer"

.field private static REQUIRED_PROVIDER_VERSION:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    sput-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    const/16 v0, 0xe

    .line 27
    sput v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;->REQUIRED_PROVIDER_VERSION:I

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/EnumValue;-><init>(Ljava/lang/Enum;)V

    return-void
.end method

.method public static fromCameraParameter(Ljava/lang/String;)Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;
    .locals 1

    .line 61
    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 62
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;

    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;->ON:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;)V

    return-object p0

    .line 63
    :cond_0
    const-string v0, "intelligent_active"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 64
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;

    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;->INTELLIGENT_ACTIVE:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;)V

    return-object p0

    .line 66
    :cond_1
    new-instance p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;

    sget-object v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;)V

    return-object p0
.end method


# virtual methods
.method public getKey()Ljava/lang/String;
    .locals 0

    .line 57
    const-string p0, "video_stabilizer"

    return-object p0
.end method

.method public minRequiredVersion()I
    .locals 0

    .line 72
    sget p0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;->REQUIRED_PROVIDER_VERSION:I

    return p0
.end method
