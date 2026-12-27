.class final Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ThermalAlertReceiverOnCreateTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 798
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 801
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmBackgroundWorkLock(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 802
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmIsBackgroundWorkFinished(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 803
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmThermalAlertReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;->onCreate()V

    .line 804
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverOnCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmBatteryChangedReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/cameracommon/systemmonitor/BatteryChangedReceiver;->onCreate()V

    .line 806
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
