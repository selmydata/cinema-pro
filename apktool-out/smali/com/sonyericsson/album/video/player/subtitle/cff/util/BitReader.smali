.class public Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;
.super Ljava/lang/Object;
.source "BitReader.java"


# instance fields
.field private final mBuffer:Ljava/nio/ByteBuffer;

.field private final mInitialPos:I

.field private mPosition:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 33
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mBuffer:Ljava/nio/ByteBuffer;

    .line 34
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mInitialPos:I

    const/4 p1, 0x0

    .line 35
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mPosition:I

    return-void

    .line 31
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "buffer cannot be null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public readBits(I)I
    .locals 6

    .line 45
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mInitialPos:I

    iget v2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mPosition:I

    div-int/lit8 v2, v2, 0x8

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-gez v0, :cond_0

    add-int/lit16 v0, v0, 0x100

    .line 47
    :cond_0
    iget v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mPosition:I

    rem-int/lit8 v2, v1, 0x8

    rsub-int/lit8 v2, v2, 0x8

    if-gt p1, v2, :cond_1

    .line 50
    rem-int/lit8 v3, v1, 0x8

    shl-int/2addr v0, v3

    and-int/lit16 v0, v0, 0xff

    rem-int/lit8 v3, v1, 0x8

    sub-int/2addr v2, p1

    add-int/2addr v3, v2

    shr-int/2addr v0, v3

    add-int/2addr v1, p1

    .line 51
    iput v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mPosition:I

    goto :goto_0

    :cond_1
    sub-int/2addr p1, v2

    .line 55
    invoke-virtual {p0, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result v0

    shl-int/2addr v0, p1

    .line 57
    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result p1

    add-int/2addr v0, p1

    .line 59
    :goto_0
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mBuffer:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mInitialPos:I

    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->mPosition:I

    int-to-double v2, p0

    const-wide/high16 v4, 0x4020000000000000L    # 8.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p0, v2

    add-int/2addr v1, p0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return v0
.end method
