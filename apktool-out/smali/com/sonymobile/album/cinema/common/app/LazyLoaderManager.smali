.class public Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
.super Ljava/lang/Object;
.source "LazyLoaderManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;,
        Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;,
        Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;,
        Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Factory;
    }
.end annotation


# static fields
.field private static final sThreadFactory:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

.field private mPaused:Z

.field private final mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmExecutor(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;)Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPendingTasks(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;)Ljava/util/concurrent/LinkedBlockingQueue;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$1;

    invoke-direct {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$1;-><init>()V

    sput-object v0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    invoke-static {p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->newExecutor(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 50
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    iget p1, p1, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->capacity:I

    invoke-direct {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    return-void
.end method

.method private static newExecutor(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;)Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 10

    .line 97
    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor;

    iget v1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->corePoolSize:I

    iget v2, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->maximumPoolSize:I

    iget-wide v3, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->keepAlive:J

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    iget v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->capacity:I

    invoke-direct {v6, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sget-object v7, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    iget-object v8, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$Config;->rejectionPolicy:Ljava/util/concurrent/RejectedExecutionHandler;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    return-object v9
.end method


# virtual methods
.method public pause()V
    .locals 1

    const/4 v0, 0x1

    .line 78
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPaused:Z

    .line 79
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-interface {v0, p0}, Ljava/util/concurrent/BlockingQueue;->drainTo(Ljava/util/Collection;)I

    return-void
.end method

.method public resume()V
    .locals 2

    .line 84
    :goto_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 87
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPaused:Z

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->clear()V

    .line 93
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public submit(Ljava/lang/String;Lcom/sonymobile/album/cinema/common/app/LazyLoader;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "TR;>;",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "TR;>;)V"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_2

    .line 61
    invoke-virtual {p2, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->setTag(Ljava/lang/String;)V

    .line 62
    new-instance p1, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;

    invoke-direct {p1, p0, p3}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V

    invoke-virtual {p2, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->registerListener(Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;)V

    .line 64
    iget-boolean p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPaused:Z

    if-nez p1, :cond_0

    .line 65
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    .line 66
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mExecutor:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p2, p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->startLoading(Ljava/util/concurrent/Executor;)V

    goto :goto_0

    .line 68
    :cond_0
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->remove(Ljava/lang/Object;)Z

    .line 69
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->remainingCapacity()I

    move-result p1

    if-gtz p1, :cond_1

    .line 70
    iget-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/LinkedBlockingQueue;->poll()Ljava/lang/Object;

    .line 72
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->mPendingTasks:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {p0, p2}, Ljava/util/concurrent/LinkedBlockingQueue;->offer(Ljava/lang/Object;)Z

    :goto_0
    return-void

    .line 58
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method
