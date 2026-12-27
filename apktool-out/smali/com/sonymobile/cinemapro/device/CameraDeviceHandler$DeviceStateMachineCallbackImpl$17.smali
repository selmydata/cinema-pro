.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

.field final synthetic val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2978
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2981
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2982
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCameraSessionId(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$mgetParameters(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)Lcom/sonymobile/cinemapro/device/CameraParameters;

    move-result-object v0

    if-nez v0, :cond_1

    .line 2984
    sget-boolean p0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz p0, :cond_0

    const-string p0, "This session has been closed,so this request was refused."

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    :cond_0
    return-void

    .line 2988
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v1

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$17;->val$poseRotationResult:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v0

    invoke-interface {v1, p0, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;->onPoseRotationChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$PoseRotationResult;Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V

    :cond_2
    return-void
.end method
