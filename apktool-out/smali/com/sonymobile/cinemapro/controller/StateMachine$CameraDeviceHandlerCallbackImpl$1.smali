.class Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->onRecordingStarted(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;)V
    .locals 0

    .line 3385
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3389
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isNagaraBoard()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 3390
    invoke-static {}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isSagamiBoard()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 3391
    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/common/util/storage/StorageType;->EXTERNAL_CARD:Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    if-ne v0, v2, :cond_0

    .line 3392
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_SD_CARD:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 3394
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 3397
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v2, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl$1;->this$1:Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$CameraDeviceHandlerCallbackImpl;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array p0, v1, [Ljava/lang/Object;

    invoke-static {v0, v2, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method
