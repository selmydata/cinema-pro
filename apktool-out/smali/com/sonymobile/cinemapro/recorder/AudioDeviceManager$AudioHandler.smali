.class Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;
.super Ljava/lang/Object;
.source "AudioDeviceManager.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AudioHandler"
.end annotation


# static fields
.field private static final MESSAGE_AUDIO_LEVEL_CHANGE:I = 0x7

.field private static final MESSAGE_DEINIT:I = 0x1

.field private static final MESSAGE_DISABLE:I = 0x9

.field private static final MESSAGE_ENABLE:I = 0x8

.field private static final MESSAGE_ERROR:I = 0x5

.field private static final MESSAGE_INIT:I = 0x0

.field private static final MESSAGE_NOTIFY:I = 0x6

.field private static final MESSAGE_NOTIFY_ENABLE_STATE_CHANGE:I = 0xa

.field private static final MESSAGE_RESTART:I = 0x4

.field private static final MESSAGE_START:I = 0x2

.field private static final MESSAGE_STOP:I = 0x3

.field private static final TAG:Ljava/lang/String; = "AudioHandler"


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field private final mLooper:Landroid/os/Looper;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;


# direct methods
.method public constructor <init>(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V
    .locals 2

    .line 689
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 690
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "AudioHandler"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 691
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 692
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mLooper:Landroid/os/Looper;

    .line 693
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    .line 694
    sget-object p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {p1, p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    return-void
.end method

.method private onError()V
    .locals 2

    .line 841
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    sget-object v1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ERROR:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    .line 842
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmAudioLevelListeners(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Ljava/util/concurrent/CopyOnWriteArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;

    .line 843
    invoke-interface {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioRecorderListener;->onError()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private removeAllMessages()V
    .locals 2

    .line 779
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 780
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 781
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 782
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 783
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 784
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 785
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 786
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 787
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 788
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 789
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    return-void
.end method

.method private sendMessageCommand(I)V
    .locals 1

    .line 848
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 849
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 850
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_0
    return-void
.end method

.method private sendMessageCommand(ILcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V
    .locals 1

    .line 862
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 863
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 864
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method private sendMessageCommand(IZ)V
    .locals 1

    .line 869
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 870
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 871
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method private sendMessageCommand(I[S)V
    .locals 1

    .line 855
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 856
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 857
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method private sendSetupMessageCommand(IZ)V
    .locals 0

    .line 876
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->removeAllMessages()V

    .line 877
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->mHandler:Landroid/os/Handler;

    if-eqz p0, :cond_0

    .line 878
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 2

    .line 699
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-eqz v0, :cond_0

    .line 700
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x6

    if-eq v0, v1, :cond_0

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " msg.what = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AudioHandler"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 705
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 769
    :pswitch_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mnotifyEnableStateChanged(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Z)V

    goto/16 :goto_0

    .line 764
    :pswitch_1
    invoke-virtual {p0, v1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendEnableStateChange(Z)V

    .line 765
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstopRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    goto/16 :goto_0

    :pswitch_2
    const/4 p1, 0x1

    .line 757
    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendEnableStateChange(Z)V

    .line 758
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne p1, v0, :cond_1

    .line 759
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstartRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    goto/16 :goto_0

    .line 753
    :pswitch_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mchangeAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    goto/16 :goto_0

    .line 749
    :pswitch_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [S

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mnotifyAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;[S)V

    goto/16 :goto_0

    .line 745
    :pswitch_5
    invoke-direct {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->onError()V

    goto/16 :goto_0

    .line 738
    :pswitch_6
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne p1, v0, :cond_1

    .line 739
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstopRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 740
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstartRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    goto :goto_0

    .line 731
    :pswitch_7
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstopRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 732
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne p1, v0, :cond_1

    .line 733
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    sget-object p1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    goto :goto_0

    .line 724
    :pswitch_8
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-ne p1, v0, :cond_1

    .line 725
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mstartRecorder(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 726
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    sget-object p1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    goto :goto_0

    .line 717
    :pswitch_9
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-eq p1, v0, :cond_1

    .line 718
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$munregisterAudioDeviceCallback(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 719
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    sget-object p1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->UNINITIALIZED:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    goto :goto_0

    .line 707
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendEnableStateChange(Z)V

    .line 708
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    move-result-object p1

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->ACTIVE:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    if-eq p1, v0, :cond_1

    .line 709
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mregisterAudioDeviceCallback(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 710
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$mupdateAudioSource(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Z

    .line 711
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$minitAudioLevel(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)V

    .line 712
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    sget-object p1, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;->PROXY:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;

    invoke-static {p0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fputmState(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$State;)V

    :cond_1
    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public sendAudioLevelChange(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V
    .locals 1

    const/4 v0, 0x7

    .line 818
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(ILcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V

    return-void
.end method

.method public sendDeinit()V
    .locals 1

    const/4 v0, 0x1

    .line 798
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendDisable()V
    .locals 1

    const/16 v0, 0x9

    .line 826
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendEnable()V
    .locals 1

    const/16 v0, 0x8

    .line 822
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendEnableStateChange(Z)V
    .locals 1

    .line 830
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmIsEnabled(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eq v0, p1, :cond_0

    .line 831
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->this$0:Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;->-$$Nest$fgetmIsEnabled(Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/16 v0, 0xa

    .line 832
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(IZ)V

    :cond_0
    return-void
.end method

.method public sendError()V
    .locals 1

    const/4 v0, 0x5

    .line 837
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendInit(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 794
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendSetupMessageCommand(IZ)V

    return-void
.end method

.method public sendNotify([S)V
    .locals 1

    const/4 v0, 0x6

    .line 814
    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I[S)V

    return-void
.end method

.method public sendRestart()V
    .locals 1

    const/4 v0, 0x4

    .line 810
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendStart()V
    .locals 1

    const/4 v0, 0x2

    .line 802
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method

.method public sendStop()V
    .locals 1

    const/4 v0, 0x3

    .line 806
    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/recorder/AudioDeviceManager$AudioHandler;->sendMessageCommand(I)V

    return-void
.end method
