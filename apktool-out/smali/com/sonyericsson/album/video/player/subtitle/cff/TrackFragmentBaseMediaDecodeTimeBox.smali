.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;
.super Ljava/lang/Object;
.source "TrackFragmentBaseMediaDecodeTimeBox.java"


# instance fields
.field private final mBaseMediaDecodeTime:J

.field private final mFlags:I

.field private final mVersion:I


# direct methods
.method private constructor <init>(IIJ)V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mVersion:I

    .line 64
    iput p2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mFlags:I

    .line 65
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mBaseMediaDecodeTime:J

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 82
    invoke-static {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 84
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 85
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 89
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    goto :goto_0

    .line 91
    :cond_0
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    .line 94
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result p0

    int-to-long v4, p0

    cmp-long p0, v4, p1

    if-ltz p0, :cond_1

    .line 98
    new-instance p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;-><init>(IIJ)V

    return-object p0

    .line 95
    :cond_1
    new-instance p0, Ljava/text/ParseException;

    const-string v0, "Mandatory boxes are not found!"

    long-to-int p1, p1

    invoke-direct {p0, v0, p1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p0
.end method


# virtual methods
.method public getBaseMediaDecodeTime()J
    .locals 2

    .line 59
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mBaseMediaDecodeTime:J

    return-wide v0
.end method

.method public getFlags()I
    .locals 0

    .line 50
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mFlags:I

    return p0
.end method

.method public getVersion()I
    .locals 0

    .line 41
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->mVersion:I

    return p0
.end method
