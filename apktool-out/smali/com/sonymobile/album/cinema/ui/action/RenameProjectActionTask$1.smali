.class Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;
.super Ljava/lang/Object;
.source "RenameProjectActionTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->doInBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

.field final synthetic val$directoryMonitoringHandler:Landroid/os/Handler;

.field final synthetic val$dstRelativePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;Ljava/lang/String;Landroid/os/Handler;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 99
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->val$dstRelativePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->val$directoryMonitoringHandler:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->-$$Nest$fgetmContext(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-static {v1}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->-$$Nest$fgetmStorageType(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)Lcom/sonymobile/cinemapro/common/util/storage/StorageType;

    move-result-object v1

    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->val$dstRelativePath:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/sonymobile/cinemapro/common/util/FileUtils;->exists(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/storage/StorageType;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->val$directoryMonitoringHandler:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 105
    :cond_0
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask$1;->this$0:Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;

    invoke-static {p0}, Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;->-$$Nest$mnotifyFinished(Lcom/sonymobile/album/cinema/ui/action/RenameProjectActionTask;)V

    :goto_0
    return-void
.end method
