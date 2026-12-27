.class Lcom/sonyericsson/album/video/player/PlayerDetailsItem;
.super Ljava/lang/Object;
.source "PlayerDetailsItem.java"


# instance fields
.field private final mMessage:Ljava/lang/String;

.field private final mMessageDescription:Ljava/lang/String;

.field private final mTitle:Ljava/lang/String;

.field private final mTitleDescription:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitle:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessage:Ljava/lang/String;

    .line 24
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitleDescription:Ljava/lang/String;

    .line 25
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessageDescription:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitle:Ljava/lang/String;

    .line 31
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessage:Ljava/lang/String;

    .line 32
    iput-object p3, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitleDescription:Ljava/lang/String;

    .line 33
    iput-object p4, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessageDescription:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method getMessage()Ljava/lang/String;
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitle:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessage:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method getMessageDescription()Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mTitleDescription:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/PlayerDetailsItem;->mMessageDescription:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
