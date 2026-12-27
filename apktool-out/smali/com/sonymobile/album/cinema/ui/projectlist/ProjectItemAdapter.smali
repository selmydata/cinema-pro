.class abstract Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;
.super Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;
.source "ProjectItemAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;",
        "VH:",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">",
        "Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter<",
        "TK;TV;TVH;>;"
    }
.end annotation


# static fields
.field private static final MSG_NO_PROJECT:I = 0x1


# instance fields
.field handler:Landroid/os/Handler;

.field private mCheckProjectThread:Ljava/lang/Thread;


# direct methods
.method public constructor <init>(Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "TV;>;)V"
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;-><init>(Ljava/lang/Class;)V

    .line 30
    new-instance p1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$1;-><init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Ljava/util/Map;)Ljava/util/List;
    .locals 0

    .line 19
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->entryList(Ljava/util/Map;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method abstract checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)Z"
        }
    .end annotation
.end method

.method public doPause()V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->mCheckProjectThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 103
    iget-object p0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->mCheckProjectThread:Ljava/lang/Thread;

    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void
.end method

.method public put(Ljava/lang/Object;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    .line 50
    iget-boolean v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->isChecked:Z

    if-eqz v0, :cond_0

    .line 51
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    return-object p0

    .line 53
    :cond_0
    invoke-virtual {p0, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->checkProjectItem(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;->isChecked:Z

    .line 55
    invoke-super {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    return-object p0

    .line 57
    :cond_1
    invoke-super {p0, p1}, Lcom/sonymobile/album/cinema/common/widget/SortedMapAdapter;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    return-object p0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 19
    check-cast p2, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    invoke-virtual {p0, p1, p2}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->put(Ljava/lang/Object;Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;)Lcom/sonymobile/album/cinema/ui/projectlist/ProjectBaseItem;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)V"
        }
    .end annotation

    .line 65
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter$2;-><init>(Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;Ljava/util/Map;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/ui/projectlist/ProjectItemAdapter;->mCheckProjectThread:Ljava/lang/Thread;

    .line 98
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
