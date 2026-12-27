.class Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;
.super Ljava/lang/Object;
.source "RenameProjectActionTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->notifyFinished()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->-$$Nest$fgetmDirectoryMonitoringThread(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Landroid/os/HandlerThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 137
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$3;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->-$$Nest$fgetmCallBack(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;

    move-result-object p0

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$Callback;->onFinished()V

    return-void
.end method
