.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SurfaceInfo"
.end annotation


# instance fields
.field private previewSurface:Landroid/view/Surface;

.field private recordingSurface:Landroid/view/Surface;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 240
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->previewSurface:Landroid/view/Surface;

    .line 241
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->recordingSurface:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method getPreviewSurface()Landroid/view/Surface;
    .locals 0

    .line 244
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->previewSurface:Landroid/view/Surface;

    return-object p0
.end method

.method getRecordingSurface()Landroid/view/Surface;
    .locals 0

    .line 248
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->recordingSurface:Landroid/view/Surface;

    return-object p0
.end method

.method setPreviewSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 260
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetsessionId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 261
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->previewSurface:Landroid/view/Surface;

    const/4 p0, 0x1

    return p0

    .line 264
    :cond_0
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "failed set surface. current session ID="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetsessionId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ", notified session ID="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method setRecordingSurface(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Landroid/view/Surface;)Z
    .locals 2

    if-eqz p1, :cond_0

    .line 278
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetsessionId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    .line 279
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;->toString()Ljava/lang/String;

    move-result-object v1

    .line 278
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 280
    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->recordingSurface:Landroid/view/Surface;

    const/4 p0, 0x1

    return p0

    .line 283
    :cond_0
    sget-boolean p2, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "failed set surface. current session ID="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$SurfaceInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->-$$Nest$fgetsessionId(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ", notified session ID="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method
