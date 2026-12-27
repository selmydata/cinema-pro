.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

.field final synthetic val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2944
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2947
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2948
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$15;->val$result:Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;->onProperExposureGapChanged(Lcom/sonymobile/cinemapro/device/CaptureResultNotifier$ProperExposureGapResult;)V

    :cond_0
    return-void
.end method
