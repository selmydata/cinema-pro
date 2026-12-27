.class public abstract Lcom/sonymobile/album/cinema/common/app/LazyLoader;
.super Ljava/lang/Object;
.source "LazyLoader.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;,
        Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# static fields
.field private static final sHandler:Landroid/os/Handler;


# instance fields
.field private final mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mContext:Landroid/content/Context;

.field private final mExecuted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener<",
            "TR;>;"
        }
    .end annotation
.end field

.field private mTag:Ljava/lang/String;

.field private final mTask:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "TR;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmCancelled(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfinish(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->finish(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDoInBackground(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->onDoInBackground()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpostResult(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->postResult(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->sHandler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mExecuted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 45
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mContext:Landroid/content/Context;

    .line 51
    new-instance p1, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;

    invoke-direct {p1, p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Task;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTask:Ljava/util/concurrent/FutureTask;

    return-void
.end method

.method private finish(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    .line 129
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 130
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->onCancelled()V

    .line 131
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->notifyCanceled()V

    goto :goto_0

    .line 133
    :cond_0
    invoke-virtual {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->onComplete(Ljava/lang/Object;)V

    .line 134
    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->notifyCompleted(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method private notifyCanceled()V
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;

    if-eqz v0, :cond_0

    .line 148
    invoke-interface {v0, p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;->onLoadCanceled(Lcom/sonymobile/album/cinema/common/app/LazyLoader;)V

    :cond_0
    return-void
.end method

.method private notifyCompleted(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;

    if-eqz v0, :cond_0

    .line 141
    invoke-interface {v0, p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;->onLoadCompleted(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method private onDoInBackground()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->doInBackground()Ljava/lang/Object;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private postResult(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    .line 120
    sget-object v0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;

    invoke-direct {v1, p0, p1}, Lcom/sonymobile/album/cinema/common/app/LazyLoader$1;-><init>(Lcom/sonymobile/album/cinema/common/app/LazyLoader;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final cancelLoading(Z)Z
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 105
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->notifyCanceled()V

    .line 106
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTask:Ljava/util/concurrent/FutureTask;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result p0

    return p0
.end method

.method protected abstract doInBackground()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    .line 159
    instance-of v0, p1, Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTag:Ljava/lang/String;

    check-cast p1, Lcom/sonymobile/album/cinema/common/app/LazyLoader;

    iget-object p1, p1, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTag:Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getContext()Landroid/content/Context;
    .locals 0

    .line 77
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTag:Ljava/lang/String;

    return-object p0
.end method

.method public final hashCode()I
    .locals 0

    .line 164
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTag:Ljava/lang/String;

    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public final isCancelled()Z
    .locals 0

    .line 100
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0
.end method

.method protected onCancelled()V
    .locals 0

    return-void
.end method

.method protected onComplete(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TR;)V"
        }
    .end annotation

    return-void
.end method

.method protected onStart()V
    .locals 0

    return-void
.end method

.method registerListener(Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener<",
            "TR;>;)V"
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;

    if-nez v0, :cond_0

    .line 92
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;

    return-void

    .line 90
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method public final run()V
    .locals 0

    .line 154
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTask:Ljava/util/concurrent/FutureTask;

    invoke-virtual {p0}, Ljava/util/concurrent/FutureTask;->run()V

    return-void
.end method

.method setTag(Ljava/lang/String;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mTag:Ljava/lang/String;

    return-void
.end method

.method public final startLoading(Ljava/util/concurrent/Executor;)V
    .locals 2

    .line 110
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mExecuted:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mExecuted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 115
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->onStart()V

    .line 116
    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 112
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    throw p0
.end method

.method unregisterListener()V
    .locals 1

    const/4 v0, 0x0

    .line 96
    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/LazyLoader;->mOnLoadCompleteListener:Lcom/sonymobile/album/cinema/common/app/LazyLoader$Listener;

    return-void
.end method
