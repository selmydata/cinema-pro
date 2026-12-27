.class Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;
.super Landroid/media/AudioDeviceCallback;
.source "AudioDeviceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 360
    invoke-super {p0, p1}, Landroid/media/AudioDeviceCallback;->onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V

    .line 361
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mupdateAudioSource(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 362
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendRestart()V

    :cond_0
    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .locals 0

    .line 368
    invoke-super {p0, p1}, Landroid/media/AudioDeviceCallback;->onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V

    .line 369
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mupdateAudioSource(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 370
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$1;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmHandler(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendRestart()V

    :cond_0
    return-void
.end method
