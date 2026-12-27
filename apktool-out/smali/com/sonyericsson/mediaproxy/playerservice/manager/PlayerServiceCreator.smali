.class public abstract Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;
.super Ljava/lang/Object;
.source "PlayerServiceCreator.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mListener:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

.field protected final mPlayerServiceId:Ljava/lang/String;

.field private final mRequestId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p4, :cond_0

    .line 46
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mContext:Landroid/content/Context;

    .line 47
    iput p2, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mRequestId:I

    .line 48
    iput-object p3, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mPlayerServiceId:Ljava/lang/String;

    .line 49
    iput-object p4, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mListener:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    return-void

    .line 43
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Listener not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 39
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Context not allowed to be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abstract create()V
.end method

.method public abstract disconnect()V
.end method

.method protected getContext()Landroid/content/Context;
    .locals 0

    .line 71
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method protected getListener()Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mListener:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    return-object p0
.end method

.method public abstract getPlayerService()Lcom/sonyericsson/mediaproxy/playerservice/IPlayerService;
.end method

.method public getRequestId()I
    .locals 0

    .line 59
    iget p0, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mRequestId:I

    return p0
.end method

.method public setListener(Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceCreator;->mListener:Lcom/sonyericsson/mediaproxy/playerservice/manager/PlayerServiceManager$PlayerServiceListener;

    return-void
.end method
