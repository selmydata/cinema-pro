.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;
.super Ljava/lang/Object;
.source "MovieFragmentBox.java"


# static fields
.field private static final BOX_HEADER_SIZE:I = 0x8

.field private static final TRACK_FRAGMENT_BOX:Ljava/lang/String; = "traf"


# instance fields
.field private final mTrafBox:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;->mTrafBox:Ljava/util/List;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x0

    move-wide v3, v1

    :goto_0
    cmp-long v5, v3, p1

    if-gez v5, :cond_2

    const-wide/16 v5, 0x8

    .line 75
    :try_start_0
    invoke-static {p0, v5, v6}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 77
    invoke-static {v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    cmp-long v10, v8, v1

    if-lez v10, :cond_1

    .line 82
    invoke-static {v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFourCC(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v7

    sub-long v5, v8, v5

    add-long/2addr v3, v8

    .line 87
    const-string v8, "traf"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 88
    invoke-static {p0, v5, v6}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;

    move-result-object v5

    .line 89
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-virtual {p0, v7, v8}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    goto :goto_0

    .line 79
    :cond_1
    new-instance p1, Ljava/text/ParseException;

    const-string p2, "Box size is cannot read!"

    .line 80
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v1

    sub-long/2addr v1, v5

    long-to-int p0, v1

    invoke-direct {p1, p2, p0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 102
    :catch_0
    :cond_2
    new-instance p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;-><init>(Ljava/util/List;)V

    return-object p0
.end method


# virtual methods
.method public getTrafBox()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;",
            ">;"
        }
    .end annotation

    .line 45
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieFragmentBox;->mTrafBox:Ljava/util/List;

    return-object p0
.end method
