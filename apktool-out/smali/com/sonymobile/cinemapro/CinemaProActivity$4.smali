.class Lcom/sonymobile/cinemapro/CinemaProActivity$4;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 397
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onNotifyThermalNormal()V
    .locals 3

    .line 428
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_0

    .line 429
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_NORMAL:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 431
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->NORMAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    return-void
.end method

.method public onNotifyThermalWarning(Z)V
    .locals 4

    .line 436
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_1

    .line 437
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_WARNING:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v3}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 440
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 443
    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    .line 441
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    goto :goto_0

    .line 445
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 448
    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    .line 446
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    .line 451
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 452
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPowerSavingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 453
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v0, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_ULTRA_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v1, v2, [Ljava/lang/Object;

    .line 454
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 457
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object p1, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->WARNING:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    return-void
.end method

.method public onNotifyThermalWarningExtra(Z)V
    .locals 2

    .line 462
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_3

    .line 463
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningReceived()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 465
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW_ON_STARTUP:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 468
    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    .line 466
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    goto :goto_0

    .line 470
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 472
    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    .line 471
    invoke-virtual {p1, v0, v1}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    .line 476
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmCameraDeviceHandler(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/device/CameraDeviceHandler;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    .line 477
    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/controller/StateMachine;->getCurrentCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    move-result-object p1

    invoke-static {p1}, Lcom/sonymobile/cinemapro/util/capability/PlatformCapability;->isPowerSavingSupported(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 478
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isThermalWarningReceived()Z

    move-result p1

    if-nez p1, :cond_3

    .line 479
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_COOLING_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    goto :goto_1

    .line 482
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_WARNING_EXTRA:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 485
    :cond_3
    :goto_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object p1, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->WARNING_EXTRA:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    return-void
.end method

.method public onReachCriticalTemperature(Z)V
    .locals 3

    .line 402
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 404
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FAIL_TO_START:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 405
    invoke-static {v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v2

    .line 404
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    goto :goto_0

    .line 407
    :cond_0
    invoke-static {}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->getInstance()Lcom/sonymobile/cinemapro/research/ResearchUtil;

    move-result-object v0

    sget-object v1, Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;->FORCE_QUIT:Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    .line 408
    invoke-static {v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v2

    .line 407
    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/research/ResearchUtil;->sendThermalEvent(Lcom/sonymobile/cinemapro/research/parameters/Event$ThermalMitigation;Z)V

    .line 410
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_HEATED_OVER_CRITICAL:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    .line 411
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 413
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 415
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->THERMAL_CRITICAL_ON_LAUNCH:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_1

    .line 417
    :cond_2
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->THERMAL_CRITICAL:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 420
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;

    invoke-virtual {p1, v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->thermalStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$ThermalState;)V

    .line 423
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$4;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mreleaseCamera(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method
