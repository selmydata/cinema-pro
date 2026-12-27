.class Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;
.super Ljava/util/concurrent/FutureTask;
.source "LazyLoader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Task"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/FutureTask<",
        "TR;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .locals 1

    .line 169
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    .line 170
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task$1;

    invoke-direct {v0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task$1;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    invoke-direct {p0, v0}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-void
.end method


# virtual methods
.method protected done()V
    .locals 2

    .line 182
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->-$$Nest$mpostResult(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 187
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    .line 184
    :catch_1
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->-$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 185
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;->this$0:Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->-$$Nest$mpostResult(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method
