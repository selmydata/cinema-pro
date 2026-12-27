.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;
.super Ljava/lang/Object;
.source "ValueReader.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static byteToInt(B)I
    .locals 0

    if-gez p0, :cond_0

    add-int/lit16 p0, p0, 0x100

    :cond_0
    return p0
.end method

.method public static readByte(Ljava/nio/ByteBuffer;I)J
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    .line 41
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide p0

    return-wide p0

    .line 43
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Unsupported bytes"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 39
    :cond_1
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide p0

    return-wide p0

    .line 37
    :cond_2
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result p0

    :goto_0
    int-to-long p0, p0

    return-wide p0

    .line 35
    :cond_3
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    move-result p0

    goto :goto_0

    .line 33
    :cond_4
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result p0

    goto :goto_0
.end method

.method public static readFixedPoint1616(Ljava/nio/ByteBuffer;)D
    .locals 4

    const/4 v0, 0x4

    .line 156
    new-array v0, v0, [B

    .line 157
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    .line 160
    aget-byte p0, v0, p0

    shl-int/lit8 p0, p0, 0x18

    const/high16 v1, -0x1000000

    and-int/2addr p0, v1

    const/4 v1, 0x1

    .line 161
    aget-byte v1, v0, v1

    shl-int/lit8 v1, v1, 0x10

    const/high16 v2, 0xff0000

    and-int/2addr v1, v2

    or-int/2addr p0, v1

    const/4 v1, 0x2

    .line 162
    aget-byte v1, v0, v1

    shl-int/lit8 v1, v1, 0x8

    const v2, 0xff00

    and-int/2addr v1, v2

    or-int/2addr p0, v1

    const/4 v1, 0x3

    .line 163
    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    or-int/2addr p0, v0

    int-to-double v0, p0

    const-wide/high16 v2, 0x40f0000000000000L    # 65536.0

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public static readFixedPoint88(Ljava/nio/ByteBuffer;)F
    .locals 2

    const/4 v0, 0x2

    .line 175
    new-array v0, v0, [B

    .line 176
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    const/4 p0, 0x0

    .line 179
    aget-byte p0, v0, p0

    shl-int/lit8 p0, p0, 0x8

    const v1, 0xff00

    and-int/2addr p0, v1

    int-to-short p0, p0

    const/4 v1, 0x1

    .line 180
    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    or-int/2addr p0, v0

    int-to-short p0, p0

    int-to-float p0, p0

    const/high16 v0, 0x43800000    # 256.0f

    div-float/2addr p0, v0

    return p0
.end method

.method public static readFourCC(Ljava/nio/ByteBuffer;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/UnsupportedEncodingException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 194
    new-array v0, v0, [B

    .line 195
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 197
    new-instance p0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method public static readUInt16(Ljava/nio/ByteBuffer;)I
    .locals 1

    .line 129
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    .line 130
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static readUInt16BE(Ljava/nio/ByteBuffer;)I
    .locals 1

    .line 115
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result v0

    .line 116
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    add-int/2addr v0, p0

    return v0
.end method

.method public static readUInt24(Ljava/nio/ByteBuffer;)I
    .locals 1

    .line 101
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    .line 102
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method public static readUInt32(Ljava/nio/ByteBuffer;)J
    .locals 4

    .line 86
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    int-to-long v0, p0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const-wide v2, 0x100000000L

    add-long/2addr v0, v2

    :cond_0
    return-wide v0
.end method

.method public static readUInt32BE(Ljava/nio/ByteBuffer;)J
    .locals 8

    .line 71
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v0

    int-to-long v0, v0

    .line 72
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v2

    int-to-long v2, v2

    .line 73
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v4

    int-to-long v4, v4

    .line 74
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result p0

    int-to-long v6, p0

    const/16 p0, 0x18

    shl-long/2addr v6, p0

    const/16 p0, 0x10

    shl-long/2addr v4, p0

    add-long/2addr v6, v4

    const/16 p0, 0x8

    shl-long/2addr v2, p0

    add-long/2addr v6, v2

    add-long/2addr v6, v0

    return-wide v6
.end method

.method public static readUInt64(Ljava/nio/ByteBuffer;)J
    .locals 4

    .line 55
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    .line 59
    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v2

    add-long/2addr v0, v2

    return-wide v0

    .line 57
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Too big. long is not sufficient"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static readUInt8(Ljava/nio/ByteBuffer;)I
    .locals 0

    .line 142
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->get()B

    move-result p0

    invoke-static {p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->byteToInt(B)I

    move-result p0

    return p0
.end method
