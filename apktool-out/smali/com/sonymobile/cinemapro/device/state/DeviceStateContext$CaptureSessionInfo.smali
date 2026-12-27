.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CaptureSessionInfo"
.end annotation


# instance fields
.field captureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

.field pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 202
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 205
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-void
.end method


# virtual methods
.method clearAll()V
    .locals 1

    const/4 v0, 0x0

    .line 230
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    .line 231
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->pastCaptureSession:Landroid/hardware/camera2/CameraCaptureSession;

    .line 232
    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->captureSession:Landroid/hardware/camera2/CameraCaptureSession;

    return-void
.end method

.method createOutputConfiguration(Landroid/util/Size;)V
    .locals 2

    .line 223
    new-instance v0, Landroid/hardware/camera2/params/OutputConfiguration;

    const-class v1, Landroid/view/SurfaceHolder;

    invoke-direct {v0, p1, v1}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/util/Size;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    return-void
.end method

.method createOutputConfiguration(Landroid/view/Surface;)V
    .locals 1

    .line 214
    new-instance v0, Landroid/hardware/camera2/params/OutputConfiguration;

    invoke-direct {v0, p1}, Landroid/hardware/camera2/params/OutputConfiguration;-><init>(Landroid/view/Surface;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CaptureSessionInfo;->outputConfiguration:Landroid/hardware/camera2/params/OutputConfiguration;

    return-void
.end method
