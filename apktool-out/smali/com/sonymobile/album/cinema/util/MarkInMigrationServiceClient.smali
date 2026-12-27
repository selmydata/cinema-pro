.class public Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;
.super Ljava/lang/Object;
.source "MarkInMigrationServiceClient.java"

# interfaces
.implements Landroid/content/ServiceConnection;
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final ACTION_MIGRATE_MARK_IN:Ljava/lang/String; = "com.sonymobile.album.cinema.intent.action.MIGRATION_SERVICE"

.field static final MSG_COMPLETE_MIGRATION:I = 0x515

.field static final MSG_START_MIGRATION:I = 0x514

.field private static final SERVICE_INTENT:Landroid/content/Intent;


# instance fields
.field private final mContext:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/content/Context;",
            ">;"
        }
    .end annotation
.end field

.field private mIsServiceBound:Z

.field private final mReplyMessageHandler:Landroid/os/Handler;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 30
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.album.cinema.intent.action.MIGRATION_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.sonymobile.cinemapro"

    .line 31
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->SERVICE_INTENT:Landroid/content/Intent;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mContext:Ljava/lang/ref/WeakReference;

    .line 45
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object p1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mReplyMessageHandler:Landroid/os/Handler;

    return-void
.end method

.method private bindInternal()V
    .locals 3

    .line 106
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mIsServiceBound:Z

    if-eqz v1, :cond_1

    return-void

    .line 114
    :cond_1
    sget-object v1, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->SERVICE_INTENT:Landroid/content/Intent;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p0, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mIsServiceBound:Z

    return-void
.end method

.method private unbindInternal()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 123
    :cond_0
    iget-boolean v1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mIsServiceBound:Z

    if-nez v1, :cond_1

    return-void

    .line 128
    :cond_1
    :try_start_0
    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mIsServiceBound:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 1

    .line 96
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x515

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 98
    :cond_0
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->unbindInternal()V

    const/4 p0, 0x1

    return p0
.end method

.method public onNullBinding(Landroid/content/ComponentName;)V
    .locals 0

    .line 92
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->unbindInternal()V

    return-void
.end method

.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    .line 69
    iget-object p1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mContext:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    if-nez p1, :cond_0

    return-void

    .line 75
    :cond_0
    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x514

    .line 76
    iput v1, v0, Landroid/os/Message;->what:I

    .line 77
    new-instance v1, Landroid/os/Messenger;

    iget-object p0, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mReplyMessageHandler:Landroid/os/Handler;

    invoke-direct {v1, p0}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v1, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 78
    new-instance p0, Landroid/os/Messenger;

    invoke-direct {p0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V

    .line 79
    sget-object p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->SERVICE_INTENT:Landroid/content/Intent;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const/4 p1, 0x0

    .line 87
    iput-boolean p1, p0, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->mIsServiceBound:Z

    return-void
.end method

.method public startMigration()V
    .locals 0

    .line 56
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->bindInternal()V

    return-void
.end method

.method public stopMigration()V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/sonymobile/album/cinema/util/MarkInMigrationServiceClient;->unbindInternal()V

    return-void
.end method
