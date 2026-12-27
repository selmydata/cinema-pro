.class Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;
.super Ljava/lang/Object;
.source "CameraDeviceHandler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->onOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

.field final synthetic val$sessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2745
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;->val$sessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2748
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2749
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;->this$1:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->-$$Nest$fgetmCallback(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$DeviceStateMachineCallbackImpl$4;->val$sessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    invoke-interface {v0, p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraDeviceHandlerCallback;->onCameraOpened(Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    :cond_0
    return-void
.end method
