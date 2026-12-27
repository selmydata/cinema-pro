.class Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;
.super Lcom/sonymobile/cinemapro/controller/StateMachine$State;
.source "StateMachine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/controller/StateMachine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "StateResume"
.end annotation


# instance fields
.field private mIsCameraStarted:Z

.field private mIsCurrentStorageReady:Z

.field private mIsEvfPrepared:Z

.field private mIsResumeSequenceStarted:Z

.field private mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

.field private mStorageReadyStateListener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V
    .locals 3

    .line 1406
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State-IA;)V

    .line 1378
    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume$1;

    invoke-direct {v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume$1;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mStorageReadyStateListener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

    .line 1407
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->STATE_RESUME:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1408
    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;->STATE_RESUME:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mCaptureState:Lcom/sonymobile/cinemapro/controller/StateMachine$CaptureState;

    const/4 v0, 0x0

    .line 1409
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsResumeSequenceStarted:Z

    .line 1410
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCameraStarted:Z

    .line 1411
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/sonyericsson/cameracommon/storage/Storage;->isStorageReadable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_0

    .line 1415
    invoke-static {p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$msetEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V

    .line 1416
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    goto :goto_0

    .line 1418
    :cond_0
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    .line 1421
    :goto_0
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p0

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p0, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;

    .line 1422
    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object p1

    sget-object p2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {p1, p2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object p1

    check-cast p1, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 1423
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/configuration/parameters/Fps;->getFpsIntValue()I

    move-result p0

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result p1

    if-eq p0, p1, :cond_1

    move v0, v1

    .line 1424
    :cond_1
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object p0

    xor-int/lit8 p1, v0, 0x1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->init(Z)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V

    return-void
.end method

.method private moveStateIfCaptureReady()V
    .locals 2

    .line 1435
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "invoke isStorageReady:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isCameraStarted:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCameraStarted:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEvfPrepared:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1442
    :cond_0
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCameraStarted:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    if-eqz v0, :cond_1

    .line 1443
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->reportFullyDrawnOnce()V

    .line 1445
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstartFastCapture(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1447
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeToVideoReadyIfPossible(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    :cond_1
    return-void
.end method

.method private startResuming()V
    .locals 3

    .line 1579
    invoke-static {}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->getInstance()Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->start()V

    const/4 v0, 0x1

    .line 1581
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsResumeSequenceStarted:Z

    .line 1583
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showSurface()V

    .line 1584
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mrequestResizeEvf(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Z)V

    .line 1585
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->RESIZE_EVF:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->begin()V

    .line 1588
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;

    move-result-object p0

    const-wide/16 v1, 0x1b58

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public entry()V
    .locals 3

    .line 1453
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "invoke StateResume"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 1454
    :cond_0
    invoke-super {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->entry()V

    .line 1455
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmIsSavingServiceRunning(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1456
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mstopSavingService(Lcom/sonymobile/cinemapro/controller/StateMachine;)V

    .line 1458
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorageStateListener(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;->-$$Nest$mresume(Lcom/sonymobile/cinemapro/controller/StateMachine$StorageStateAdapter;)V

    .line 1459
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fputmLastVideoSavingRequest(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonyericsson/cameracommon/storage/RequestFactory$VideoSavingRequestBuilder;)V

    .line 1460
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/sonyericsson/cameracommon/storage/Storage;->isStorageReadable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    .line 1461
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mStorageReadyStateListener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

    invoke-interface {v0, v2}, Lcom/sonyericsson/cameracommon/storage/Storage;->addStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V

    .line 1463
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v0

    sget-object v2, Lcom/sonymobile/cinemapro/configuration/UserSettingKey;->CAPTURE_FPS:Lcom/sonymobile/cinemapro/configuration/UserSettingKey;

    invoke-interface {v0, v2}, Lcom/sonymobile/cinemapro/setting/UserSettings;->get(Lcom/sonymobile/cinemapro/configuration/UserSettingKey;)Lcom/sonymobile/cinemapro/configuration/parameters/UserSettingValue;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;

    .line 1464
    sget-object v2, Lcom/sonymobile/cinemapro/util/FpsUtil;->INSTANCE:Lcom/sonymobile/cinemapro/util/FpsUtil;

    .line 1465
    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;->getCaptureFpsIntValue()I

    move-result v0

    .line 1464
    invoke-virtual {v2, v0}, Lcom/sonymobile/cinemapro/util/FpsUtil;->isHighSpeedFps(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1467
    iput-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    goto :goto_0

    .line 1469
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mprepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1472
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmIsVideoRecording(Lcom/sonymobile/cinemapro/controller/StateMachine;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1474
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmAutoPowerOffTimer(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->disableAutoPowerOffTimer()V

    goto :goto_1

    .line 1476
    :cond_3
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->startResuming()V

    .line 1477
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->moveStateIfCaptureReady()V

    :goto_1
    return-void
.end method

.method public exit()V
    .locals 2

    .line 1484
    invoke-super {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$State;->exit()V

    .line 1485
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mStorageReadyStateListener:Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;

    invoke-interface {v0, v1}, Lcom/sonyericsson/cameracommon/storage/Storage;->removeStorageReadyStateListener(Lcom/sonyericsson/cameracommon/storage/Storage$StorageReadyStateListener;)V

    .line 1487
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;)Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmNotifyResumeTimeoutTask(Lcom/sonymobile/cinemapro/controller/StateMachine;)Ljava/lang/Runnable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1489
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->STATE_RESUME:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    return-void
.end method

.method public varargs handleOnCameraActivated([Ljava/lang/Object;)V
    .locals 0

    const/4 p1, 0x1

    .line 1548
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCameraStarted:Z

    .line 1549
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->moveStateIfCaptureReady()V

    return-void
.end method

.method public varargs handleOnCameraDeviceClosed([Ljava/lang/Object;)V
    .locals 0

    .line 1541
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsResumeSequenceStarted:Z

    if-nez p1, :cond_0

    .line 1542
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->startResuming()V

    :cond_0
    return-void
.end method

.method public varargs handleOnCameraDeviceOpened([Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    .line 1528
    aget-object p1, p1, v0

    check-cast p1, Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1529
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    if-eq p1, v0, :cond_0

    if-nez v0, :cond_2

    :cond_0
    if-nez v0, :cond_1

    .line 1531
    iput-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1533
    :cond_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 1534
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmActivity(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/CinemaProActivity;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->disablePreviewScreenshots()V

    :cond_2
    return-void
.end method

.method public varargs handleOnEvfPrepared([Ljava/lang/Object;)V
    .locals 3

    .line 1494
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsResumeSequenceStarted:Z

    if-nez v0, :cond_0

    .line 1495
    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->requestCheckEvfPreparationRetrying()V

    return-void

    .line 1499
    :cond_0
    sget-object v0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->RESIZE_EVF:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->end()V

    .line 1502
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 1503
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    .line 1507
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mSessionId:Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    if-nez v0, :cond_1

    .line 1508
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCapturingMode()Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmUserSettings(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/setting/UserSettings;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mprepareCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;Lcom/sonymobile/cinemapro/setting/UserSettings;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler$CameraSessionId;

    .line 1513
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    check-cast p1, Lcom/sonymobile/cameracommon/evf/Evf;

    invoke-static {v0, p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$msetEvfSurfaceToCameraDeviceHandler(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cameracommon/evf/Evf;)V

    .line 1515
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->moveStateIfCaptureReady()V

    return-void
.end method

.method public varargs handleOnStorageReadyStateChanged([Ljava/lang/Object;)V
    .locals 1

    .line 1572
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonyericsson/cameracommon/storage/Storage;

    move-result-object p1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mgetCurrentStorage(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/sonyericsson/cameracommon/storage/Storage;->isStorageReadable(Lcom/sonymobile/cinemapro/common/util/storage/StorageType;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    if-eqz p1, :cond_0

    .line 1574
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->moveStateIfCaptureReady()V

    :cond_0
    return-void
.end method

.method public varargs handleOnVideoRecordingDone([Ljava/lang/Object;)V
    .locals 0

    .line 1521
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmAutoPowerOffTimer(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/AutoPowerOffTimer;

    move-result-object p1

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/AutoPowerOffTimer;->enableAutoPowerOffTimer()V

    .line 1522
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->startResuming()V

    .line 1523
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->moveStateIfCaptureReady()V

    return-void
.end method

.method public varargs handlePause([Ljava/lang/Object;)V
    .locals 4

    .line 1567
    iget-object v0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v1, Lcom/sonymobile/cinemapro/controller/StateMachine$StatePause;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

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

    .line 1554
    const-string p1, "Camera application resume is timed-out."

    const-string v0, "StateMachine"

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 1555
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "  CameraDevice is ready:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCameraStarted:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 1556
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "  Evf is ready:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsEvfPrepared:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    .line 1557
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "  Storage is ready:"

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->mIsCurrentStorageReady:Z

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->e([Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 1559
    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->setDeviceError(Z)V

    .line 1561
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/controller/StateMachine;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->ERROR_IN_USE_BY_ANOTHER_APPLICATION:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 1562
    iget-object p1, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    new-instance v0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/controller/StateMachine$StateResume;->this$0:Lcom/sonymobile/cinemapro/controller/StateMachine;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning;-><init>(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$StateWarning-IA;)V

    new-array p0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0, p0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->-$$Nest$mchangeTo(Lcom/sonymobile/cinemapro/controller/StateMachine;Lcom/sonymobile/cinemapro/controller/StateMachine$State;[Ljava/lang/Object;)V

    return-void
.end method
