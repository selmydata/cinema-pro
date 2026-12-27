.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/DeviceStateMachine$IDeviceStateMachineLifeCycle;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DeviceStateMachineLifeCycleCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V
    .locals 0

    .line 3120
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;-><init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)V

    return-void
.end method


# virtual methods
.method public onInvalid(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 3

    .line 3126
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DeviceStateMachineLifeCycle#onInvalid is called. notice CameraSessionId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3130
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmDeviceStateMachineSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->remove(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/DeviceStateMachine;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 3132
    sget-object v1, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_FINALIZE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/DeviceStateMachine;->sendEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    .line 3136
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCloseCameraLatchSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCloseCameraLatchSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    if-ne v0, p1, :cond_2

    .line 3137
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCloseCameraLatchSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Landroid/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 3140
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmDeviceStateMachineSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    move-result-object v0

    .line 3141
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->getActiveDeviceStateMachineCount()I

    move-result v0

    if-lez v0, :cond_3

    .line 3144
    const-string v0, "Need broadcast for release pending camera open."

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 3145
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineLifeCycleCallback;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmDeviceStateMachineSet(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;->EVENT_FINALIZE:Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineSet;->broadcastEvent(Lcom/sonymobile/cinemapro/device/DeviceStateMachine$DeviceTransitterEvent;[Ljava/lang/Object;)V

    :cond_3
    return-void
.end method
