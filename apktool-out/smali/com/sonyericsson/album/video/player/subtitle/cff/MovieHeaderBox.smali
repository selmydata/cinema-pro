.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;
.super Ljava/lang/Object;
.source "MovieHeaderBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;
    }
.end annotation


# instance fields
.field private final mCreationTime:J

.field private final mDuration:J

.field private final mFlags:I

.field private final mMatrix:[J

.field private final mModificationTime:J

.field private final mNextTrackId:J

.field private final mRate:D

.field private final mTimescale:J

.field private final mVersion:I

.field private final mVolume:F


# direct methods
.method private constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)V
    .locals 2

    .line 144
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 145
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mVersion:I

    .line 146
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mFlags:I

    .line 147
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mCreationTime:J

    .line 148
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mModificationTime:J

    .line 149
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmTimescale(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mTimescale:J

    .line 150
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mDuration:J

    .line 151
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmRate(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mRate:D

    .line 152
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)F

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mVolume:F

    .line 153
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)[J

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mMatrix:[J

    .line 154
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$fgetmNextTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mNextTrackId:J

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    move-wide/from16 v0, p1

    .line 171
    invoke-static/range {p0 .. p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 173
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v3

    .line 174
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v3, v5, :cond_0

    .line 181
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    .line 182
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v7

    .line 183
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v9

    .line 184
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v11

    goto :goto_0

    .line 186
    :cond_0
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v5

    .line 187
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v7

    .line 188
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v9

    .line 189
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v11

    .line 191
    :goto_0
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFixedPoint1616(Ljava/nio/ByteBuffer;)D

    move-result-wide v13

    .line 192
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFixedPoint88(Ljava/nio/ByteBuffer;)F

    move-result v15

    .line 193
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    .line 194
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    .line 195
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move/from16 p0, v15

    const/16 v15, 0x9

    move-wide/from16 v16, v13

    .line 196
    new-array v13, v15, [J

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v15, :cond_1

    .line 198
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v18

    aput-wide v18, v13, v14

    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 200
    :cond_1
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 201
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 202
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 203
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 204
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 205
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    .line 206
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v14

    .line 208
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    move-wide/from16 v18, v14

    int-to-long v14, v2

    cmp-long v2, v14, v0

    if-ltz v2, :cond_2

    .line 212
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder-IA;)V

    .line 213
    invoke-static {v0, v3}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;I)V

    .line 214
    invoke-static {v0, v4}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;I)V

    .line 215
    invoke-static {v0, v5, v6}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V

    .line 216
    invoke-static {v0, v7, v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V

    .line 217
    invoke-static {v0, v9, v10}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetTimescale(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V

    .line 218
    invoke-static {v0, v11, v12}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V

    move-wide/from16 v1, v16

    .line 219
    invoke-static {v0, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetRate(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;D)V

    move/from16 v1, p0

    .line 220
    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;F)V

    .line 221
    invoke-static {v0, v13}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;[J)V

    move-wide/from16 v1, v18

    .line 222
    invoke-static {v0, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;->-$$Nest$msetNextTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;J)V

    .line 224
    new-instance v1, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;

    invoke-direct {v1, v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox$Builder;)V

    return-object v1

    .line 209
    :cond_2
    new-instance v2, Ljava/text/ParseException;

    const-string v3, "Mandatory boxes are not found!"

    long-to-int v0, v0

    invoke-direct {v2, v3, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method


# virtual methods
.method public getCreationTime()J
    .locals 2

    .line 74
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mCreationTime:J

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 101
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mDuration:J

    return-wide v0
.end method

.method public getFlags()I
    .locals 0

    .line 65
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mFlags:I

    return p0
.end method

.method public getMatrix(I)J
    .locals 0

    .line 129
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mMatrix:[J

    if-eqz p0, :cond_0

    .line 130
    aget-wide p0, p0, p1

    return-wide p0

    :cond_0
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method public getModificationTime()J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mModificationTime:J

    return-wide v0
.end method

.method public getNextTrackId()J
    .locals 2

    .line 141
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mNextTrackId:J

    return-wide v0
.end method

.method public getRate()D
    .locals 2

    .line 110
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mRate:D

    return-wide v0
.end method

.method public getTimescale()J
    .locals 2

    .line 92
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mTimescale:J

    return-wide v0
.end method

.method public getVersion()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mVersion:I

    return p0
.end method

.method public getVolume()F
    .locals 0

    .line 119
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/MovieHeaderBox;->mVolume:F

    return p0
.end method
