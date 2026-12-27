.class Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;
.super Landroid/os/Handler;
.source "ProjectItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;


# direct methods
.method constructor <init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Landroid/os/Looper;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 35
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map$Entry;

    .line 37
    iget-object v1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    invoke-virtual {v1, v2, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->put(Ljava/lang/Object;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    .line 40
    :cond_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 41
    iget-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->clear()V

    .line 42
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;->this$0:Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method
