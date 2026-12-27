.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;
.super Ljava/lang/Object;
.source "ProjectItemAdapter.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->putAll(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

.field final synthetic val$map:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 65
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    iput-object p2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->val$map:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 71
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->val$map:Ljava/util/Map;

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->access$000(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 73
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 77
    :cond_1
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-virtual {v4}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 81
    :cond_2
    iget-object v4, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    invoke-virtual {v4, v5}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 82
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    iput-boolean v3, v4, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->isChecked:Z

    .line 83
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v3

    .line 84
    iput-object v2, v3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 85
    iget-object v2, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    iget-object v2, v2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->handler:Landroid/os/Handler;

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    if-nez v1, :cond_4

    .line 91
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 92
    iput v3, v0, Landroid/os/Message;->what:I

    .line 93
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->handler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_4
    return-void
.end method
