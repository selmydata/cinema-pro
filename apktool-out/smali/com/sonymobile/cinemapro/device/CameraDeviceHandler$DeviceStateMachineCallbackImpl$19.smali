.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

.field final synthetic val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3032
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3035
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 3036
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$19;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;->onHistogramChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$HistogramResult;)V

    :cond_0
    return-void
.end method
