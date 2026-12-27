.class Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;
.super Ljava/lang/Object;
.source "BaseRecorderController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StartTask"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "Fail to verify state in StartTask. state:"

    .line 403
    iget-object v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    iget-object v1, v1, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 404
    :try_start_0
    iget-object v2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    const/4 v3, 0x2

    new-array v3, v3, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    sget-object v4, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RELEASED:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    invoke-virtual {v2, v3}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 405
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$fgetmState(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->name()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$smtrace(Ljava/lang/String;)V

    .line 406
    monitor-exit v1

    return-void

    .line 408
    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 411
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->-$$Nest$fgetmShouldWaitStartSound(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x12c

    .line 415
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 417
    :catch_0
    const-string v0, "StartTask interrupted"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->w([Ljava/lang/String;)V

    .line 422
    :cond_1
    :goto_0
    :try_start_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->startInternal()Z
    :try_end_2
    .catch Ljava/util/concurrent/TimeoutException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 424
    sget-boolean v1, Lcom/sonymobile/cinemapro/common/util/CamLog;->DEBUG:Z

    if-nez v1, :cond_3

    .line 425
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    invoke-virtual {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->notifyError()V

    .line 427
    :goto_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    iget-object v1, v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->mStateLock:Ljava/lang/Object;

    monitor-enter v1

    .line 428
    :try_start_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    new-array v2, v6, [Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    sget-object v3, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->STARTING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    aput-object v3, v2, v5

    invoke-virtual {v0, v2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->verifyState([Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 429
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$StartTask;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;

    sget-object v0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;->RECORDING:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;

    invoke-virtual {p0, v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController;->changeTo(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/BaseRecorderController$State;)V

    .line 431
    :cond_2
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0

    .line 424
    :cond_3
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    :catchall_1
    move-exception p0

    .line 408
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p0
.end method
