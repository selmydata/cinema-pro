.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback$1;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;->onClosed(Landroid/hardware/camera2/CameraDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;)V
    .locals 0

    .line 1030
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback$1;->this$1:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1033
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback$1;->this$1:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmLifeCycleCallback(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback$1;->this$1:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraStateCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCameraDeviceInfo(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$CameraDeviceInfo;->getSessionId()Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;->onInvalid(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method
