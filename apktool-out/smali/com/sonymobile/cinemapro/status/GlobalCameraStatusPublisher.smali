.class public Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;
.super Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;
.source "GlobalCameraStatusPublisher.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/CameraStatusPublisher<",
        "Lcom/sonymobile/cinemapro/status/GlobalCameraStatusValue;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public putDefaultAll()Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sonymobile/cinemapro/status/CameraStatusPublisher<",
            "Lcom/sonymobile/cinemapro/status/GlobalCameraStatusValue;",
            ">;"
        }
    .end annotation

    .line 42
    new-instance v0, Lcom/sonymobile/cinemapro/status/global/CameraId;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/global/CameraId;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 43
    new-instance v0, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;

    sget-object v2, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;->DEFAULT_VALUE:[Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    invoke-direct {v0, v2}, Lcom/sonymobile/cinemapro/status/global/BuiltInCameraIds;-><init>([Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 44
    new-instance v0, Lcom/sonymobile/cinemapro/status/global/RemovableCameraClients;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/global/RemovableCameraClients;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/GlobalCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    return-object p0
.end method
