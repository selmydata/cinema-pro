.class Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;
.super Ljava/lang/Object;
.source "StateMachine.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingApplicable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SettingsController"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V
    .locals 0

    .line 613
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    return-void
.end method

.method private notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V
    .locals 3

    .line 858
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    monitor-enter v0

    .line 859
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCurrentState(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$State;

    move-result-object v1

    .line 860
    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->getCaptureState()Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_CAMERA_SWITCHING:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    if-eq v1, v2, :cond_0

    .line 861
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onSettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 863
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method


# virtual methods
.method public commit()V
    .locals 4

    .line 742
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 744
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$misVideo(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 745
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mcreateRecordingProfile(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/recorder/RecordingProfile;

    move-result-object v0

    .line 746
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->updateRecordingProfile(Lcom/sonymobile/cinemapro/recorder/RecordingProfile;)V

    .line 747
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/RecordingProfile;->getMinFileSize()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onRecordingFileSizeChanged(J)V

    .line 750
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->commit()V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;)V
    .locals 1

    .line 733
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setAwbLock(Lcom/sonymobile/cinemapro/configuration/parameters/AwbLock;)V

    .line 735
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 736
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->onAwbLockStateChanged()V

    :cond_0
    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V
    .locals 3

    .line 787
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->SHUTTER_SPEED:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;

    .line 788
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v2

    .line 787
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setShutterSpeed(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;F)V

    .line 789
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ISO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/Iso;

    .line 790
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v2

    .line 789
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setIso(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;F)V

    .line 791
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setCaptureFps(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V

    .line 792
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V

    .line 794
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 796
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 798
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 799
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    const/4 v0, 0x1

    if-eq p0, p1, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 800
    :goto_0
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    xor-int/2addr p0, v0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->setEnabled(Z)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V
    .locals 3

    .line 616
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 618
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setCapturingMode(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)V

    .line 620
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getFocalLength(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocalLength(Ljava/lang/Float;)V

    .line 624
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 626
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V
    .locals 1

    .line 631
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusMode(Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;)V

    .line 633
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V
    .locals 3

    .line 761
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;->FIXED:Lcom/sonymobile/cinemapro/configuration/parameters/FocusMode;

    if-eq v0, v1, :cond_0

    .line 762
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FOCUS_RANGE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 763
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getInt(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setFocusRange(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;I)V

    .line 764
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    :cond_0
    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V
    .locals 1

    .line 778
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 780
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object v0, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, v0}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 781
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result p1

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p0

    const/4 v0, 0x1

    if-eq p1, p0, :cond_0

    move p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 782
    :goto_0
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p1

    xor-int/2addr p0, v0

    invoke-virtual {p1, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->setEnabled(Z)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V
    .locals 0

    .line 824
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V
    .locals 1

    .line 829
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setIris(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V

    .line 830
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V
    .locals 2

    .line 638
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 639
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v0

    invoke-virtual {v1, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setIso(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;F)V

    .line 641
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V
    .locals 0

    .line 807
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V
    .locals 1

    .line 812
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setLook(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V

    .line 814
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V
    .locals 0

    .line 819
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V
    .locals 3

    .line 653
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V

    .line 654
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 657
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V
    .locals 1

    .line 841
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPeaking(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V

    .line 842
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V
    .locals 1

    .line 847
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPeakingColor(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V

    .line 848
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V
    .locals 2

    .line 770
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 771
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getFpsValue()F

    move-result v0

    invoke-virtual {v1, p1, v0}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setShutterSpeed(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;F)V

    .line 773
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoCodec;)V
    .locals 0

    .line 756
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V
    .locals 5

    .line 680
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 683
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_SIZE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    check-cast v1, Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    .line 685
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V

    .line 687
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v3

    sget-object v4, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v3, v4}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v3

    check-cast v3, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 690
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 692
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewSizeForVideo(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 694
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 p1, 0x1

    invoke-static {p0, v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestResizeEvf(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 4

    .line 662
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURING_MODE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    .line 664
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-static {v0}, Lcom/sonymobile/cinemapro/util/CameraInfoUtil;->getCameraId(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setPreviewSizeForVideo(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 665
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V

    .line 666
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_MFHDR:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V

    .line 668
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    sget-object v3, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->VIDEO_STABILIZER:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v2, v3}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v2

    check-cast v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 671
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 673
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestResizeEvf(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V

    .line 675
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object p1, Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;->PREPARE:Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangePreviewState(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$PreviewState;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V
    .locals 1

    .line 646
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setVideoStabilizer(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V

    .line 648
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V
    .locals 0

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V
    .locals 4

    .line 699
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 700
    invoke-interface {v0, v1}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getExtensionValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/ExtensionData;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;

    .line 701
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceCustom()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 702
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    .line 703
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getCustomRatio(Ljava/lang/String;)[I

    move-result-object v2

    .line 702
    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setWhiteBalanceRatio([I)V

    .line 704
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 705
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 704
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getCustomGm(Ljava/lang/String;)F

    move-result v1

    .line 706
    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setCustomGm(F)V

    .line 709
    :cond_0
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->isWhiteBalanceTemperature()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 710
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v1

    .line 711
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;->getValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getTemperature(Ljava/lang/String;)F

    move-result v2

    .line 710
    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setWhiteBalanceTemperature(F)V

    .line 714
    :cond_1
    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    .line 715
    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v1

    invoke-interface {v1}, Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;->getValue()Ljava/lang/String;

    move-result-object v1

    .line 714
    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/configuration/parameters/WbExtensionData;->getAbGmValue(Ljava/lang/String;)[F

    move-result-object v1

    const/4 v2, 0x0

    .line 716
    aget v2, v1, v2

    const/4 v3, 0x1

    .line 717
    aget v1, v1, v3

    .line 719
    iget-object v3, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v3

    invoke-virtual {v3, p1, v2, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setWhiteBalance(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;FF)V

    .line 721
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    .line 722
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p0

    sget-object v1, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->WHITE_BALANCE:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-virtual {p0, v1, p1, v0}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->setAdditionalSettingsValue(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;Ljava/lang/Object;)V

    return-void
.end method

.method public set(Lcom/sonymobile/cinemapro/configuration/parameters/ZoomRatio;)V
    .locals 3

    .line 835
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v1

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->ZOOM_RATIO:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v1, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->getFloat(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;->setZoomRatio(Ljava/lang/Float;)V

    .line 836
    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine$SettingsController;->notifySettingChanged(Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;)V

    return-void
.end method
