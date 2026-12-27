.class public Lcom/sonymobile/cinemapro/device/PlatformDependencyResolver;
.super Lcom/sonyericsson/cameracommon/device/CommonPlatformDependencyResolver;
.source "PlatformDependencyResolver.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "PlatformDependencyResolver"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lcom/sonyericsson/cameracommon/device/CommonPlatformDependencyResolver;-><init>()V

    return-void
.end method

.method public static getDefaultFocusModeForVideo(Lcom/sonymobile/cinemapro/device/CameraParameters;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/lang/String;
    .locals 2

    .line 35
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->getSupportedFocusModes(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 38
    const-string v0, "continuous-video"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 42
    :cond_0
    const-string v0, "auto"

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v0

    .line 48
    :cond_1
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getFocusMode()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
