.class public Lcom/sonymobile/album/cinema/util/MarkInMigrationService;
.super Landroid/app/Service;
.source "MarkInMigrationService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;
    }
.end annotation


# instance fields
.field private mHandlerThread:Landroid/os/HandlerThread;

.field private final mIsCompleteMigration:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mIsMigrationDone:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mMessenger:Landroid/os/Messenger;

.field private mMigrateFavoriteInfo:Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;


# direct methods
.method static bridge synthetic -$$Nest$mdoMigrationIfNeeded(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->doMigrationIfNeeded()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misValidCallingUid(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->isValidCallingUid(I)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 38
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsCompleteMigration:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 40
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsMigrationDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private disableService()V
    .locals 3

    .line 89
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 90
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    return-void
.end method

.method private doMigrationIfNeeded()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsMigrationDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 82
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mMigrateFavoriteInfo:Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;

    invoke-virtual {v0}, Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;->registerNewFavoriteInfoTable()Z

    move-result v0

    .line 83
    iget-object v1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsCompleteMigration:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 84
    iget-object p0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsMigrationDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_0
    return-void
.end method

.method private isValidCallingUid(I)Z
    .locals 1

    .line 95
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    if-ne p1, v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 98
    :cond_0
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "com.sonymobile.cinemapro"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 100
    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object p1, Lcom/sonymobile/cinemapro/common/util/Constants;->SOMC_CERT_FINGERPRINTS:Ljava/util/Set;

    invoke-static {p0, v0, p1}, Lcom/sonymobile/album/cinema/util/PackageUtils;->validateSignatures(Landroid/content/Context;Ljava/lang/String;Ljava/util/Set;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    .line 55
    const-string v0, "com.sonymobile.album.cinema.intent.action.MIGRATION_SERVICE"

    .line 56
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsMigrationDone:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_0

    .line 57
    iget-object p0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mMessenger:Landroid/os/Messenger;

    invoke-virtual {p0}, Landroid/os/Messenger;->getBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public onCreate()V
    .locals 3

    .line 44
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 45
    new-instance v0, Landroid/os/HandlerThread;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 46
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 47
    new-instance v0, Landroid/os/Messenger;

    new-instance v1, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;

    iget-object v2, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService$RequestHandler;-><init>(Lcom/sonymobile/album/cinema/util/MarkInMigrationService;Landroid/os/Looper;)V

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mMessenger:Landroid/os/Messenger;

    .line 49
    new-instance v0, Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;

    invoke-virtual {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mMigrateFavoriteInfo:Lcom/sonymobile/album/cinema/util/MigrateFavoriteInfo;

    return-void
.end method

.method public onDestroy()V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mIsCompleteMigration:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->disableService()V

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 74
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->interrupt()V

    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mHandlerThread:Landroid/os/HandlerThread;

    .line 76
    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationService;->mMessenger:Landroid/os/Messenger;

    .line 77
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 0

    .line 65
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method
