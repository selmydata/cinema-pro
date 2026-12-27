.class final Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;
.super Ljava/lang/Object;
.source "MediaDataBox.java"


# instance fields
.field private final mOffset:J

.field private final mSize:J


# direct methods
.method private constructor <init>(JJ)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mOffset:J

    .line 32
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mSize:J

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 78
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;

    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v1

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;-><init>(JJ)V

    return-object v0
.end method


# virtual methods
.method getData(Ljava/nio/channels/FileChannel;)Ljava/nio/ByteBuffer;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mOffset:J

    invoke-virtual {p1, v0, v1}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 63
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mSize:J

    invoke-static {p1, v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method getOffset()J
    .locals 2

    .line 41
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mOffset:J

    return-wide v0
.end method

.method getSize()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MediaDataBox;->mSize:J

    return-wide v0
.end method
