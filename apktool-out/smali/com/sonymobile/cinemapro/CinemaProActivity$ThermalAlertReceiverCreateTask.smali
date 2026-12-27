.class final Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;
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
    name = "ThermalAlertReceiverCreateTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V
    .locals 0

    .line 786
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;-><init>(Lcom/sonymobile/cinemapro/CinemaProActivity;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 789
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmBackgroundWorkLock(Lcom/sonymobile/cinemapro/CinemaProActivity;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 790
    :try_start_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmIsBackgroundWorkFinished(Lcom/sonymobile/cinemapro/CinemaProActivity;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 791
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    new-instance v2, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$ThermalAlertReceiverCreateTask;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fgetmThermalAlertListener(Lcom/sonymobile/cinemapro/CinemaProActivity;)Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;-><init>(Landroid/app/Activity;Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver$ThermalAlertReceiverListener;)V

    invoke-static {v1, v2}, Lcom/sonymobile/cinemapro/CinemaProActivity;->-$$Nest$fputmThermalAlertReceiver(Lcom/sonymobile/cinemapro/CinemaProActivity;Lcom/sonyericsson/cameracommon/systemmonitor/ThermalAlertReceiver;)V

    .line 794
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
