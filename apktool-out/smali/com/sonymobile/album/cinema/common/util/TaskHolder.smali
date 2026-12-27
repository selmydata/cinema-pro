.class public Lcom/sonymobile/album/cinema/common/util/TaskHolder;
.super Ljava/lang/Object;
.source "TaskHolder.java"


# instance fields
.field private final mTask:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->mTask:Ljava/util/ArrayDeque;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Runnable;)V
    .locals 0

    .line 20
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->mTask:Ljava/util/ArrayDeque;

    invoke-virtual {p0, p1}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->mTask:Ljava/util/ArrayDeque;

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->clear()V

    return-void
.end method

.method public executeAll()V
    .locals 1

    .line 28
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->mTask:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    .line 29
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/util/TaskHolder;->mTask:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 31
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    return-void
.end method
