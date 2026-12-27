.class Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;
.super Ljava/lang/Object;
.source "DeviceStateMachineManager.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceStateMachineLifeCycleCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;-><init>(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;)V

    return-void
.end method


# virtual methods
.method public onInvalid(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->removeActiveCameraSession(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->-$$Nest$fgetmDeviceStateMachineCallback(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 139
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;->-$$Nest$fgetmDeviceStateMachineCallback(Lcom/sonymobile/cinemapro/device/DeviceStateMachineManager;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;->onInvalid(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    :cond_1
    return-void
.end method
