.class public Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;
.super Ljava/lang/Object;
.source "ServiceCommandManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;,
        Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;,
        Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandListener;
    }
.end annotation


# instance fields
.field private final mService:Landroid/app/Service;

.field private final mSignalQueue:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public constructor <init>(Landroid/app/Service;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->mService:Landroid/app/Service;

    .line 42
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->mSignalQueue:Ljava/util/concurrent/ExecutorService;

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->mSignalQueue:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public newCommand(Landroid/content/Intent;II)Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$Command;
    .locals 2

    .line 46
    new-instance v0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;

    iget-object v1, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->mService:Landroid/app/Service;

    invoke-direct {v0, v1, p1, p2, p3}, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager$CommandImpl;-><init>(Landroid/app/Service;Landroid/content/Intent;II)V

    .line 47
    iget-object p0, p0, Lcom/sonymobile/album/cinema/common/app/ServiceCommandManager;->mSignalQueue:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p0, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-object v0
.end method
