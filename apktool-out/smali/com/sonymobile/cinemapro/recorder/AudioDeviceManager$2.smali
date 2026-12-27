.class Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$2;
.super Ljava/lang/Object;
.source "AudioDeviceManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->captureAudioData()V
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

    .line 510
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$2;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    const/16 v0, -0x10

    .line 514
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 515
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$2;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mcaptureAudio(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    return-void
.end method
