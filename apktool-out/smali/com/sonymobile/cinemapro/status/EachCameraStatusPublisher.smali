.class public Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;
.super Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;
.source "EachCameraStatusPublisher.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/sonymobile/cinemapro/status/CameraStatusPublisher<",
        "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;",
        ">;"
    }
.end annotation


# static fields
.field private static final KEY_PREFIX_BACK:Ljava/lang/String; = "camera0_"


# instance fields
.field private final mKeyPrefix:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;-><init>(Landroid/content/Context;)V

    .line 42
    const-string p1, "camera0_"

    iput-object p1, p0, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->mKeyPrefix:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected keyPrefix()Ljava/lang/String;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->mKeyPrefix:Ljava/lang/String;

    return-object p0
.end method

.method public putDefaultAll()Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/sonymobile/cinemapro/status/CameraStatusPublisher<",
            "Lcom/sonymobile/cinemapro/status/EachCameraStatusValue;",
            ">;"
        }
    .end annotation

    .line 52
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/DeviceStatus$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 53
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;->DEFAULT_VALUE:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewResolution;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 54
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoResolution;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/VideoResolution;->DEFAULT_VALUE:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoResolution;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 55
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/PreviewMaxFps;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 56
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoRecordingFps;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoRecordingFps;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 57
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoStabilizerStatus$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 58
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/PhotoLight$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 59
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/VideoNoiseReduction;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/VideoNoiseReduction;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/VideoNoiseReduction$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/VideoNoiseReduction;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/VideoNoiseReduction$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 60
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/Metadata;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/Metadata;->DEFAULT_VALUE:Lcom/sonymobile/cinemapro/status/eachcamera/Metadata$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/Metadata;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/Metadata$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    .line 61
    new-instance v0, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;

    sget-object v1, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;->OFF:Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;

    invoke-direct {v0, v1}, Lcom/sonymobile/cinemapro/status/eachcamera/Hdr;-><init>(Lcom/sonymobile/cinemapro/status/eachcamera/Hdr$Value;)V

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/status/EachCameraStatusPublisher;->put(Lcom/sonymobile/cinemapro/status/CameraStatusValue;)Lcom/sonymobile/cinemapro/status/CameraStatusPublisher;

    return-object p0
.end method
