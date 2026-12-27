.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;
.super Ljava/lang/Object;
.source "MovieBox.java"


# static fields
.field private static final BOX_HEADER_SIZE:I = 0x8

.field private static final MOVIE_HEADER_BOX:Ljava/lang/String; = "mvhd"

.field private static final TRACK_BOX:Ljava/lang/String; = "trak"


# instance fields
.field private final mMvhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;

.field private final mTrakBox:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;",
            ">;)V"
        }
    .end annotation

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;->mMvhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;

    .line 63
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;->mTrakBox:Ljava/util/List;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v4, v1

    :goto_0
    cmp-long v6, v4, p1

    if-gez v6, :cond_3

    const-wide/16 v6, 0x8

    .line 89
    :try_start_0
    invoke-static {p0, v6, v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v8

    .line 91
    invoke-static {v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v9

    cmp-long v11, v9, v1

    if-lez v11, :cond_2

    .line 96
    invoke-static {v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFourCC(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v8

    sub-long v6, v9, v6

    add-long/2addr v4, v9

    .line 101
    const-string v9, "mvhd"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 102
    invoke-static {p0, v6, v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;

    move-result-object v3

    goto :goto_0

    .line 104
    :cond_0
    const-string v9, "trak"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 105
    invoke-static {p0, v6, v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;

    move-result-object v6

    .line 106
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 110
    :cond_1
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-virtual {p0, v8, v9}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    goto :goto_0

    .line 93
    :cond_2
    new-instance v1, Ljava/text/ParseException;

    const-string v2, "Box size is cannot read!"

    .line 94
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v4

    sub-long/2addr v4, v6

    long-to-int p0, v4

    invoke-direct {v1, v2, p0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    if-eqz v3, :cond_4

    .line 119
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    if-lez p0, :cond_4

    .line 123
    new-instance p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;

    invoke-direct {p0, v3, v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;Ljava/util/List;)V

    return-object p0

    .line 120
    :cond_4
    new-instance p0, Ljava/text/ParseException;

    const-string v0, "Mandatory boxes are not found!"

    long-to-int p1, p1

    invoke-direct {p0, v0, p1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method


# virtual methods
.method public getMvhdBox()Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;->mMvhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;

    return-object p0
.end method

.method public getTrakBox()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;",
            ">;"
        }
    .end annotation

    .line 58
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieBox;->mTrakBox:Ljava/util/List;

    return-object p0
.end method
