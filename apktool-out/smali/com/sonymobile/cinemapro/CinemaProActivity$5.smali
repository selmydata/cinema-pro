.class Lcom/sonymobile/cinemapro/CinemaProActivity$5;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver$BatteryChangedReceiverListener;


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

    .line 490
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBatteryLevelChanged(I)V
    .locals 3

    .line 518
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    .line 519
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onBatteryLevelChanged : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 521
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_BATTERY_LEVEL_CHANGED:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 523
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isAlreadyBcl()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    goto :goto_0

    .line 524
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->isLowBattery()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->WARNING:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->NORMAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    .line 525
    :goto_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0, v0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->batteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    return-void
.end method

.method public onReachBatteryLimit(Z)V
    .locals 3

    .line 499
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 500
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$misRecording(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 501
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->LOW_BATTERY_CRITICAL_ON_RECORDING:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    goto :goto_0

    .line 503
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmViewBinder(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonymobile/cinemapro/view/ViewBinder;

    move-result-object p1

    sget-object v1, Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;->LOW_BATTERY_CRITICAL_ON_IDLE:Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;

    new-array v2, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v2}, Lcom/sonymobile/cinemapro/view/ViewBinder;->showMessageDialog(Lcom/sonymobile/cinemapro/view/messagedialog/DialogId;[Ljava/lang/Object;)V

    .line 506
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object v1, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->CRITICAL:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    iget-object v2, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getBatteryLevel()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->batteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    .line 509
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    if-eqz p1, :cond_2

    .line 510
    iget-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object p1, p1, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_REACH_BATTERY_LIMIT:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p1, v1, v0}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 512
    :cond_2
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$mreleaseCamera(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method

.method public onReachLowBattery()V
    .locals 3

    .line 493
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    iget-object v0, v0, Lcom/sonymobile/cinemapro/CinemaProActivity;->mStateMachine:Lcom/sonymobile/cinemapro/controller/StateMachine;

    sget-object v1, Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;->EVENT_ON_REACH_BATTERY_LOW:Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Lcom/sonymobile/cinemapro/controller/StateMachine;->sendEvent(Lcom/sonymobile/cinemapro/controller/StateMachine$TransitterEvent;[Ljava/lang/Object;)V

    .line 494
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    sget-object v1, Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;->WARNING:Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$5;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getBatteryLevel()I

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->batteryStateChanged(Lcom/sonymobile/cinemapro/SystemEventNotifier$BatteryState;I)V

    return-void
.end method
