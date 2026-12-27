.class public Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;
.super Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
.source "WalkmanDefaultPlayerServiceCreator.java"


# static fields
.field private static final DOLOGGING:Z = false


# instance fields
.field private mCreator:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

.field private mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

.field private final mServiceCreatorListener:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator$Listener;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V
    .locals 0

    .line 70
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    .line 31
    new-instance p1, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;

    invoke-direct {p1, p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator$1;-><init>(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)V

    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mServiceCreatorListener:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator$Listener;

    return-void
.end method

.method static synthetic access$000(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mCreator:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    return-object p0
.end method

.method static synthetic access$002(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;)Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mCreator:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    return-object p1
.end method

.method static synthetic access$100(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p0
.end method

.method static synthetic access$102(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 25
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p1
.end method

.method static synthetic access$200(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Ljava/lang/String;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerServiceId:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$300(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->getListener()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    .locals 0

    .line 25
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->getListener()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public create()V
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mServiceCreatorListener:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator$Listener;

    invoke-static {v0, p0}, Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;->create(Landroid/content/Context;Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator$Listener;)V

    return-void
.end method

.method public disconnect()V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    if-eqz v0, :cond_0

    .line 89
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mCreator:Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;

    invoke-virtual {v0}, Lcom/sony/walkman/media/proxy/creator/WmMediaServiceCreator;->disconnect()V

    const/4 v0, 0x0

    .line 91
    invoke-virtual {p0, v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->setListener(Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    .line 92
    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    :cond_0
    return-void
.end method

.method public getPlayerService()Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
    .locals 0

    .line 98
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;->mPlayerService:Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    return-object p0
.end method
