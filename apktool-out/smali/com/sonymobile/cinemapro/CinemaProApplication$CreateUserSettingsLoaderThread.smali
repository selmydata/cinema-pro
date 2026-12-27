.class Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;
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
    name = "CreateUserSettingsLoaderThread"
.end annotation


# instance fields
.field private mService:Ljava/util/concurrent/ExecutorService;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;


# direct methods
.method static bridge synthetic -$$Nest$fgetmService(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->mService:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/ExecutorService;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 304
    iput-object p2, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->mService:Ljava/util/concurrent/ExecutorService;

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

    .line 300
    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->call()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public call()Ljava/lang/String;
    .locals 3

    .line 309
    iget-object v0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    new-instance v1, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;

    invoke-static {}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$sfgetsContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fputmUserSettingsLoader(Lcom/sonymobile/cinemapro/CinemaProApplication;Lcom/sonymobile/cinemapro/parameter/UserSettingsLoaderImpl;)V

    .line 310
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread$1;

    invoke-direct {v1, p0}, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread$1;-><init>(Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 315
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 316
    iget-object p0, p0, Lcom/sonymobile/cinemapro/CinemaProApplication$CreateUserSettingsLoaderThread;->this$0:Lcom/sonymobile/cinemapro/CinemaProApplication;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/sonymobile/cinemapro/CinemaProApplication;->-$$Nest$fputmCreateUserSettingsLoaderTask(Lcom/sonymobile/cinemapro/CinemaProApplication;Ljava/util/concurrent/Future;)V

    return-object v0
.end method
