.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateCameraSwitching"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateCameraSwitching"


# instance fields
.field private mIsCameraOpened:Z

.field private mIsEvfPrepared:Z

.field private final mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V
    .locals 2

    .line 1309
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    const/4 v0, 0x0

    .line 1305
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsEvfPrepared:Z

    .line 1306
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsCameraOpened:Z

    .line 1310
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_CAMERA_SWITCHING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 1311
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1313
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object p0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1314
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object p0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;

    move-result-object p1

    const-wide/16 v0, 0x1b58

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;)V

    return-void
.end method

.method private moveStateIfCaptureReady()V
    .locals 1

    .line 1323
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsCameraOpened:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsEvfPrepared:Z

    if-eqz v0, :cond_0

    .line 1324
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onSwitchCameraFinished()V

    .line 1326
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstartFastCapture(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1328
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public exit()V
    .locals 1

    .line 1366
    invoke-super {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->exit()V

    .line 1367
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public varargs handleOnCameraActivated([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 1334
    aget-object p1, p1, v0

    check-cast p1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1335
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    .line 1336
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsCameraOpened:Z

    .line 1337
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->moveStateIfCaptureReady()V

    :cond_0
    return-void
.end method

.method public varargs handleOnEvfPrepared([Ljava/lang/Object;)V
    .locals 2

    .line 1343
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    check-cast p1, Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$msetEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V

    const/4 p1, 0x1

    .line 1344
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->mIsEvfPrepared:Z

    .line 1345
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->moveStateIfCaptureReady()V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1361
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    aget-object v2, p1, v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZLcom/sonymobile/cinemapro/controller/StateMachine$StatePause-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleResumeTimeout([Ljava/lang/Object;)V
    .locals 3

    .line 1350
    const-string p1, "StateMachine.StateCameraSwitching"

    const-string v0, "[CameraNotAvailable] resume timeout."

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->i([Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 1352
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 1354
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 1356
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array p0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method
