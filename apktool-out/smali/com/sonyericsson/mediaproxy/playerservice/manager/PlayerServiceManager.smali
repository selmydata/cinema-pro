.class public Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;
.super Ljava/lang/Object;
.source "PlayerServiceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    }
.end annotation


# static fields
.field private static final DOLOGGING:Z = false

.field private static final INVALID_INDEX:I = -0x1

.field public static final INVALID_REQUEST_ID:I = -0x1

.field public static final OUTPUT_TYPE_DEFAULT:I = 0x0

.field public static final OUTPUT_TYPE_DLNA:I = 0x1

.field private static final OUTPUT_TYPE_NUM:I = 0x3

.field public static final OUTPUT_TYPE_PLAYANYWHERE:I = 0x2

.field private static final PACKAGE_NAME_WALKMAN_PLAYER_SERVICE:Ljava/lang/String; = "com.sony.walkman.media.service"

.field private static sInstance:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;


# instance fields
.field private final mCreators:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;",
            ">;"
        }
    .end annotation
.end field

.field private mCurrentRequestId:I

.field private mDefaultPlayerServiceCreatorClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    return-void
.end method

.method private createDefaultPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
    .locals 8

    .line 235
    const-string v0, "MediaProxyPlayerService"

    .line 237
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->isWalkmanPlayerServiceAvailable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 238
    new-instance p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/walkman/WalkmanDefaultPlayerServiceCreator;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    goto :goto_1

    .line 242
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mDefaultPlayerServiceCreatorClass:Ljava/lang/Class;

    if-eqz p0, :cond_1

    const/4 v1, 0x4

    .line 247
    :try_start_0
    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Landroid/content/Context;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-class v3, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    invoke-virtual {p0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p0

    .line 250
    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v1, v5

    aput-object p3, v1, v6

    aput-object p4, v1, v7

    invoke-virtual {p0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/InstantiationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 262
    :catch_0
    const-string p0, "Failed to instantiate by invocation target."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 260
    :catch_1
    const-string p0, "Failed to instantiate by illegal access."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 258
    :catch_2
    const-string p0, "Failed to instantiate."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 256
    :catch_3
    const-string p0, "Argument is mismatch in calling function."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 254
    :catch_4
    const-string p0, "Current class does not have such methood."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0

    .line 243
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "PlayerServiceCreator does not register."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private createDlnaPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
    .locals 0

    .line 287
    new-instance p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/dlna/DlnaPlayerServiceCreator;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    return-object p0
.end method

.method private createPAPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
    .locals 0

    .line 292
    new-instance p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/playanywhere/PlayAnywherePlayerServiceCreator;-><init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V

    return-object p0
.end method

.method private find(I)I
    .locals 2

    const/4 v0, 0x0

    .line 222
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 223
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->getRequestId()I

    move-result v1

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method private find(Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)I
    .locals 2

    const/4 v0, 0x0

    .line 208
    :goto_0
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 209
    iget-object v1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    invoke-virtual {v1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->getPlayerService()Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;

    move-result-object v1

    if-ne v1, p1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_1
    return v0
.end method

.method public static getInstance()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;
    .locals 1

    .line 91
    sget-object v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->sInstance:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;

    if-nez v0, :cond_0

    .line 92
    new-instance v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;

    invoke-direct {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;-><init>()V

    sput-object v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->sInstance:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;

    .line 95
    :cond_0
    sget-object v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->sInstance:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;

    return-object v0
.end method

.method private isWalkmanPlayerServiceAvailable(Landroid/content/Context;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public createPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)I
    .locals 2

    if-eqz p1, :cond_5

    if-eqz p4, :cond_4

    if-ltz p2, :cond_3

    const/4 v0, 0x3

    if-ge p2, v0, :cond_3

    .line 128
    iget v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCurrentRequestId:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCurrentRequestId:I

    if-nez p2, :cond_0

    .line 132
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->createDefaultPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    move-result-object p1

    goto :goto_0

    :cond_0
    if-ne p2, v1, :cond_1

    .line 135
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->createDlnaPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    move-result-object p1

    goto :goto_0

    .line 137
    :cond_1
    invoke-direct {p0, p1, v0, p3, p4}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->createPAPlayerService(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    .line 141
    iget-object p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    invoke-virtual {p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->create()V

    .line 143
    iget p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCurrentRequestId:I

    return p0

    .line 145
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Failed to create PlayerServiceCreator."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 120
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Output type is not available"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 116
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Listener not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 112
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Context not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public releasePlayerService(I)V
    .locals 1

    .line 179
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->find(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 181
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    .line 182
    invoke-virtual {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->disconnect()V

    .line 183
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public releasePlayerService(Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)V
    .locals 1

    .line 161
    invoke-direct {p0, p1}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->find(Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 163
    iget-object v0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;

    .line 164
    invoke-virtual {v0}, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->disconnect()V

    .line 165
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mCreators:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public setDefaultPlayerServiceCreator(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 202
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager;->mDefaultPlayerServiceCreatorClass:Ljava/lang/Class;

    return-void

    .line 195
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Class not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
