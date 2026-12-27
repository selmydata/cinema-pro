.class Lcom/sonymobile/cinemapro/CinemaProActivity$7;
.super Ljava/lang/Object;
.source "CinemaProActivity.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/util/capability/PlatformCapability$OnPlatformCapabilityPreparedCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/CinemaProActivity;->setup()V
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

    .line 654
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$7;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared()V
    .locals 1

    .line 657
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "PlatformCapability Prepared"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 658
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProActivity$7;->this$0:Lcom/sonymobile/cinemapro/CinemaProActivity;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProActivity;->getApplication()Landroid/app/Application;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getUserSettingsLoader()Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/setting/UserSettingsLoader;->load()V

    .line 659
    sget-object p0, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->INSTANCE:Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/device/CameraServiceMonitor;->startAvailabilityMonitoring()V

    return-void
.end method
