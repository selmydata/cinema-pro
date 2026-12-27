.class Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;
.super Ljava/lang/Object;
.source "BaseRecorderController.java"

# interfaces
.implements Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;


# direct methods
.method constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V
    .locals 0

    .line 920
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted()V
    .locals 1

    .line 942
    const-string v0, "onCompleted() E: Audio Track"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    .line 943
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$mplayStopSound(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    .line 944
    const-string p0, "onCompleted() X: Audio Track"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    return-void
.end method

.method public onProgress(J)V
    .locals 0

    .line 936
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {p0, p1, p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$mnotifyDuration(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;J)V

    return-void
.end method

.method public onStarted()V
    .locals 4

    .line 924
    const-string v0, "onStarted() E: Audio Track"

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    .line 925
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$fgetmWaitUntilWriting(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 926
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$fgetmWaitUntilWriting(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Ljava/util/concurrent/CountDownLatch;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    .line 927
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$4;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$fgetmWaitUntilWriting(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Ljava/util/concurrent/CountDownLatch;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 930
    :cond_0
    const-string p0, "onStarted() X: Audio Track"

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    return-void
.end method
