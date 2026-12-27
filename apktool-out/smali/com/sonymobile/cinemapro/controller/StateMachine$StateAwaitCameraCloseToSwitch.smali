.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateAwaitCameraCloseToSwitch"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StateAwaitCameraCloseToSwitch"


# instance fields
.field private final mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 1

    .line 1279
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    .line 1280
    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 1281
    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_AWAIT_CAMERA_CLOSE_TO_SWITCH:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    return-void
.end method


# virtual methods
.method public varargs handleOnCameraDeviceClosed([Ljava/lang/Object;)V
    .locals 4

    .line 1286
    invoke-super {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->handleOnCameraDeviceClosed([Ljava/lang/Object;)V

    .line 1288
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mprepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object p1

    .line 1289
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v3, 0x0

    invoke-direct {v1, v2, p1, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;Lcom/sonymobile/cinemapro/controller/StateMachine$StateCameraSwitching-IA;)V

    const/4 p1, 0x0

    new-array v2, p1, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    .line 1290
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->mCapturingMode:Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestResizeEvf(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V

    .line 1291
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestCheckEvfPreparationRetrying()V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1296
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateAwaitCameraCloseToSwitch;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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
