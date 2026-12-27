.class Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;
.super Landroid/os/Handler;
.source "MarkInMigrationService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/util/MarkInMigrationService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RequestHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/util/MarkInMigrationService;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;Landroid/os/Looper;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;->this$0:Lcom/sonymobile/album/cinema/util/MarkInMigrationService;

    .line 109
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;->this$0:Lcom/sonymobile/album/cinema/util/MarkInMigrationService;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->-$$Nest$misValidCallingUid(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 128
    :cond_1
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x514

    if-eq v0, v1, :cond_2

    .line 141
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto :goto_0

    .line 130
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;->this$0:Lcom/sonymobile/album/cinema/util/MarkInMigrationService;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->-$$Nest$mdoMigrationIfNeeded(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;)V

    .line 131
    iget-object p0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;->this$0:Lcom/sonymobile/album/cinema/util/MarkInMigrationService;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->stopSelf()V

    .line 133
    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object p0

    const/16 v0, 0x515

    .line 134
    iput v0, p0, Landroid/os/Message;->what:I

    .line 135
    iget-object p1, p1, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    invoke-virtual {p1, p0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method public sendMessageAtTime(Landroid/os/Message;J)Z
    .locals 1

    .line 114
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    iput v0, p1, Landroid/os/Message;->arg1:I

    .line 115
    invoke-super {p0, p1, p2, p3}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    move-result p0

    return p0
.end method
