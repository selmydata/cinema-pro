.class Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;
.super Ljava/lang/Object;
.source "ServiceCommandManager.java"

# interfaces
.implements Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CommandImpl"
.end annotation


# instance fields
.field private final mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

.field private final mFlags:I

.field private final mIntent:Landroid/content/Intent;

.field private volatile mListener:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Service;",
            ">;"
        }
    .end annotation
.end field

.field private final mStartId:I


# direct methods
.method constructor <init>(Landroid/app/Service;Landroid/content/Intent;II)V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    .line 70
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mService:Ljava/lang/ref/WeakReference;

    .line 71
    iput-object p2, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mIntent:Landroid/content/Intent;

    .line 72
    iput p3, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mFlags:I

    .line 73
    iput p4, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mStartId:I

    return-void
.end method


# virtual methods
.method public done()V
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method public run()V
    .locals 4

    .line 89
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mCountDownLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 90
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mListener:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandListener;

    if-eqz v0, :cond_0

    .line 92
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mIntent:Landroid/content/Intent;

    iget v2, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mFlags:I

    iget v3, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mStartId:I

    invoke-interface {v0, v1, v2, v3}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandListener;->onStopCommand(Landroid/content/Intent;II)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 97
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Service;

    if-eqz v0, :cond_2

    .line 99
    :goto_0
    iget p0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mStartId:I

    invoke-virtual {v0, p0}, Landroid/app/Service;->stopSelf(I)V

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 97
    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Service;

    if-eqz v1, :cond_1

    .line 99
    iget p0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mStartId:I

    invoke-virtual {v1, p0}, Landroid/app/Service;->stopSelf(I)V

    .line 101
    :cond_1
    throw v0

    .line 97
    :catch_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mService:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Service;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public setCommandListener(Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandListener;)V
    .locals 1

    .line 78
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;->mListener:Ljava/lang/ref/WeakReference;

    return-void
.end method
