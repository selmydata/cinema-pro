.class Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;
.super Ljava/lang/Object;
.source "CinemaProApplication.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/CinemaProApplication;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CreateStorageThread"
.end annotation


# instance fields
.field private mService:Ljava/util/concurrent/ExecutorService;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;


# direct methods
.method static bridge synthetic -$$Nest$fgetmService(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->mService:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->mService:Ljava/util/concurrent/ExecutorService;

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 272
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->call()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public call()Ljava/lang/String;
    .locals 3

    .line 281
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    new-instance v1, Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    invoke-direct {v1}, Lcom/sonyericsson/cameracommon/storage/StorageImpl;-><init>()V

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fputmStorage(Lcom/sonymobile/cinemapro/CinemaProApplication;Lcom/sonyericsson/cameracommon/storage/StorageImpl;)V

    .line 282
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProApplication;)Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    move-result-object v0

    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-virtual {v1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/cameracommon/storage/StorageImpl;->open(Landroid/content/Context;)V

    .line 284
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 285
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-static {v1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fgetmStorage(Lcom/sonymobile/cinemapro/CinemaProApplication;)Lcom/sonyericsson/cameracommon/storage/StorageImpl;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 288
    iget-object v1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    new-instance v2, Lcom/sonymobile/cinemapro/CinemaProApplication$ActivityLifeCycleCallbackImpl;

    invoke-direct {v2, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication$ActivityLifeCycleCallbackImpl;-><init>(Ljava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/sonymobile/cinemapro/CinemaProApplication;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 289
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 294
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 295
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateStorageThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fputmCreateStorageTask(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/Future;)V

    return-object v0
.end method
