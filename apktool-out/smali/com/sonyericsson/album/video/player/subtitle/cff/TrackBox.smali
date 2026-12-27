.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;
.super Ljava/lang/Object;
.source "TrackBox.java"


# static fields
.field private static final BOX_HEADER_SIZE:I = 0x8

.field private static final TRACK_HEADER_BOX:Ljava/lang/String; = "tkhd"


# instance fields
.field private final mTkhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;


# direct methods
.method private constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;->mTkhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move-wide v3, v0

    :goto_0
    cmp-long v5, v3, p1

    if-gez v5, :cond_2

    const-wide/16 v5, 0x8

    .line 72
    :try_start_0
    invoke-static {p0, v5, v6}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v7

    .line 74
    invoke-static {v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    cmp-long v10, v8, v0

    if-lez v10, :cond_1

    .line 79
    invoke-static {v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFourCC(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v7

    sub-long v5, v8, v5

    add-long/2addr v3, v8

    .line 84
    const-string v8, "tkhd"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 85
    invoke-static {p0, v5, v6}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;

    move-result-object v2

    goto :goto_0

    .line 89
    :cond_0
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v7

    add-long/2addr v7, v5

    invoke-virtual {p0, v7, v8}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    goto :goto_0

    .line 76
    :cond_1
    new-instance v0, Ljava/text/ParseException;

    const-string v1, "Box size is cannot read!"

    .line 77
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v3

    sub-long/2addr v3, v5

    long-to-int p0, v3

    invoke-direct {v0, v1, p0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    if-eqz v2, :cond_3

    .line 102
    new-instance p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;

    invoke-direct {p0, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;)V

    return-object p0

    .line 99
    :cond_3
    new-instance p0, Ljava/text/ParseException;

    const-string v0, "Mandatory boxes are not found!"

    long-to-int p1, p1

    invoke-direct {p0, v0, p1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method


# virtual methods
.method public getTkhdBox()Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackBox;->mTkhdBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;

    return-object p0
.end method
