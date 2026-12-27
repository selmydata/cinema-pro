.class Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;
.super Ljava/lang/Object;
.source "LazyLoaderManager.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "LazyLoaderListener"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener<",
        "TR;>;"
    }
.end annotation


# instance fields
.field private mClient:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "TR;>;"
        }
    .end annotation
.end field

.field private mManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;


# direct methods
.method public constructor <init>(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks<",
            "TR;>;)V"
        }
    .end annotation

    .line 153
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 154
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    .line 155
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mClient:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    return-void
.end method


# virtual methods
.method public onLoadCanceled(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader<",
            "TR;>;)V"
        }
    .end annotation

    .line 166
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->unregisterListener()V

    .line 167
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->-$$Nest$fgetmExecutor(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/ThreadPoolExecutor;->remove(Ljava/lang/Runnable;)Z

    .line 168
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mManager:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;

    invoke-static {v0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;->-$$Nest$fgetmPendingTasks(Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager;)Ljava/util/concurrent/LinkedBlockingQueue;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/concurrent/LinkedBlockingQueue;->remove(Ljava/lang/Object;)Z

    .line 169
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mClient:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    invoke-interface {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;->onLoadCanceled()V

    return-void
.end method

.method public onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader;",
            "TR;)V"
        }
    .end annotation

    .line 160
    invoke-virtual {p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->unregisterListener()V

    .line 161
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderListener;->mClient:Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;

    invoke-interface {p0, p1, p2}, Lcom/sonymobile/album/cinema/common/app/LazyLoaderManager$LazyLoaderCallbacks;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V

    return-void
.end method
