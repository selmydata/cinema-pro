.class public Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;
.super Ljava/lang/Object;
.source "ParsedPadding.java"


# instance fields
.field public after:Ljava/lang/String;

.field public before:Ljava/lang/String;

.field public end:Ljava/lang/String;

.field public start:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 12
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->before:Ljava/lang/String;

    .line 14
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->after:Ljava/lang/String;

    .line 16
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->start:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->end:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public merge(Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;)V
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->before:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 43
    iput-object v0, p1, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->before:Ljava/lang/String;

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->after:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 46
    iput-object v0, p1, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->after:Ljava/lang/String;

    .line 48
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->start:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 49
    iput-object v0, p1, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->start:Ljava/lang/String;

    .line 51
    :cond_2
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->end:Ljava/lang/String;

    if-eqz p0, :cond_3

    .line 52
    iput-object p0, p1, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->end:Ljava/lang/String;

    :cond_3
    return-void
.end method

.method public setDefault()V
    .locals 1

    .line 30
    const-string v0, "0px"

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->before:Ljava/lang/String;

    .line 31
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->after:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->start:Ljava/lang/String;

    .line 33
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/model/ParsedPadding;->end:Ljava/lang/String;

    return-void
.end method
