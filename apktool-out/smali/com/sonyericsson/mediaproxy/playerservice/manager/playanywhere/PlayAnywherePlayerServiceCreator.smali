.class public Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;
.super Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
.source "PlayAnywherePlayerServiceCreator.java"


# static fields
.field private static final DOLOGGING:Z = false

.field private static final PA_PLAYER_SERVICE_CLASS_NAME:Ljava/lang/String; = "com.sonymobile.playanywhere.player.PlayAnywherePlayerService"

.field private static final PA_PLAYER_SERVICE_INTENT_ACTION:Ljava/lang/String; = "com.sonymobile.playanywhere.intent.action.PLAYANYWHERE_PLAYER_SERVICE"

.field private static final PA_PLAYER_SERVICE_PACKAGE_NAME:Ljava/lang/String; = "com.sonymobile.playanywhere"


# instance fields
.field private mBinded:Z

.field private mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

.field private mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    .line 38
    new-instance p1, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;

    invoke-direct {p1, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator$1;-><init>(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)V

    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p0
.end method

.method static synthetic access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 22
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p1
.end method

.method static synthetic access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Ljava/lang/String;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mPlayerServiceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getListener()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    .locals 0

    .line 22
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getListener()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public create()V
    .locals 4

    .line 88
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sonymobile.playanywhere.intent.action.PLAYANYWHERE_PLAYER_SERVICE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 89
    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.sonymobile.playanywhere"

    const-string v3, "com.sonymobile.playanywhere.player.PlayAnywherePlayerService"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 91
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 98
    :cond_0
    const-string v1, "MediaProxyPlayerService"

    const-string v2, "Failed to start PlayAnywhere service!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    :goto_0
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mBinded:Z

    return-void
.end method

.method public disconnect()V
    .locals 2

    .line 111
    iget-boolean v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mBinded:Z

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mServiceConnection:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 114
    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->setListener(Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    .line 115
    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mBinded:Z

    :cond_0
    return-void
.end method

.method public getPlayerService()Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 122
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p0
.end method
