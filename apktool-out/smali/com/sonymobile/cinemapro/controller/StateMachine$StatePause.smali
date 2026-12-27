.class Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StatePause"
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "StateMachine.StatePause"


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V
    .locals 0

    .line 1957
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    .line 1958
    sget-object p2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_PAUSE:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object p2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    .line 1960
    sget-object p0, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    .line 1962
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    .line 1963
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmPendingTaskListForStandby(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    .line 1967
    :cond_0
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->stopPreview()V

    .line 1969
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p0

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorageStateListener(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    move-result-object p2

    invoke-interface {p0, p2}, Lcom/sonyericsson/cameracommon/storage/Storage;->removeStorageStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageStateListener;)V

    .line 1971
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;

    move-result-object p2

    invoke-interface {p0, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->set(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 1972
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->commit()V

    .line 1979
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mremoveStartRecordingTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1981
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->stop()V

    .line 1982
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->deinit()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;ZLcom/sonymobile/cinemapro/controller/StateMachine$StatePause-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Z)V

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 1

    .line 1987
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke StatePause"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1988
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1989
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstartSavingService(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    :cond_1
    return-void
.end method

.method public varargs handleFinalize([Ljava/lang/Object;)V
    .locals 3

    .line 2005
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateFinalize-IA;)V

    invoke-static {v0, v1, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleResume([Ljava/lang/Object;)V
    .locals 3

    .line 1995
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->isCameraDisabled()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1996
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_USE_OF_CAMERA_RESTRICTED:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    return-void

    .line 2000
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume-IA;)V

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p1, v1, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method

.method public varargs handleSwitchCamera([Ljava/lang/Object;)V
    .locals 1

    .line 2011
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->LENS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;

    .line 2012
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Lens;->getCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$msetCurrentCapturingMode(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 2013
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getUserSetting()Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->commit()V

    return-void
.end method
