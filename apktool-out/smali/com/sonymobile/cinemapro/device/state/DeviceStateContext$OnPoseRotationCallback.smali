.class Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;
.super Ljava/lang/Object;
.source "DeviceStateContext.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnPoseRotationCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V
    .locals 0

    .line 1234
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;-><init>(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)V

    return-void
.end method


# virtual methods
.method public onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V
    .locals 2

    .line 1237
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmCaptureResultCheckerLock(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1238
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->-$$Nest$fgetmPoseRotationResultChecker(Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;)Lcom/sonymobile/cinemapro/device/PoseRotationResultChecker;

    move-result-object v1

    if-nez v1, :cond_1

    .line 1239
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/String;

    const-string p1, "poseRotation is stopped."

    const/4 v1, 0x0

    aput-object p1, p0, v1

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1240
    :cond_0
    monitor-exit v0

    return-void

    .line 1242
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1243
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext$OnPoseRotationCallback;->this$0:Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/state/DeviceStateContext;->getCameraDeviceHandlerCallback()Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/sonymobile/cinemapro/device/state/IDeviceStateMachineCallback;->onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V

    return-void

    :catchall_0
    move-exception p0

    .line 1242
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method
