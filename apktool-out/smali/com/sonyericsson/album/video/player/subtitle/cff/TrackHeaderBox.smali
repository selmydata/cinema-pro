.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;
.super Ljava/lang/Object;
.source "TrackHeaderBox.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;
    }
.end annotation


# instance fields
.field private final mAlternativeGroup:I

.field private final mCreationTime:J

.field private final mDuration:J

.field private final mFlags:I

.field private final mHeight:D

.field private final mLayer:I

.field private final mMatrix:[J

.field private final mModificationTime:J

.field private final mTrackId:J

.field private final mVersion:I

.field private final mVolume:F

.field private final mWidth:D


# direct methods
.method private constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)V
    .locals 2

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mVersion:I

    .line 168
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mFlags:I

    .line 169
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mCreationTime:J

    .line 170
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mModificationTime:J

    .line 171
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mTrackId:J

    .line 172
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mDuration:J

    .line 173
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmLayer(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mLayer:I

    .line 174
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmAlternativeGroup(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)I

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mAlternativeGroup:I

    .line 175
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)F

    move-result v0

    iput v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mVolume:F

    .line 176
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)[J

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mMatrix:[J

    .line 177
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmWidth(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mWidth:D

    .line 178
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$fgetmHeight(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mHeight:D

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 195
    invoke-static {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 196
    invoke-static {p0, p1, p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->parseFromByteBuffer(Ljava/nio/ByteBuffer;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;

    move-result-object p0

    return-object p0
.end method

.method public static parseFromByteBuffer(Ljava/nio/ByteBuffer;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    move-wide/from16 v0, p1

    .line 202
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v2

    .line 203
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    .line 210
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    .line 211
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    .line 212
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    .line 213
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    .line 214
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v10

    goto :goto_0

    .line 216
    :cond_0
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v4

    .line 217
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    .line 218
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    .line 219
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    .line 220
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v10

    .line 222
    :goto_0
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    .line 223
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    .line 224
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    move-result v12

    .line 225
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    move-result v13

    .line 226
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFixedPoint88(Ljava/nio/ByteBuffer;)F

    move-result v14

    .line 227
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt16(Ljava/nio/ByteBuffer;)I

    const/16 v15, 0x9

    move/from16 v16, v14

    .line 228
    new-array v14, v15, [J

    const/16 v17, 0x0

    move/from16 v18, v13

    move/from16 v13, v17

    :goto_1
    if-ge v13, v15, :cond_1

    .line 230
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v19

    aput-wide v19, v14, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_1

    :cond_1
    move-object/from16 v17, v14

    .line 232
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFixedPoint1616(Ljava/nio/ByteBuffer;)D

    move-result-wide v13

    move-wide/from16 v19, v13

    .line 233
    invoke-static/range {p0 .. p0}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFixedPoint1616(Ljava/nio/ByteBuffer;)D

    move-result-wide v13

    .line 235
    invoke-virtual/range {p0 .. p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v15

    move-wide/from16 v21, v13

    int-to-long v13, v15

    cmp-long v13, v13, v0

    if-ltz v13, :cond_2

    .line 239
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder-IA;)V

    .line 240
    invoke-static {v0, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetVersion(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;I)V

    .line 241
    invoke-static {v0, v3}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetFlags(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;I)V

    .line 242
    invoke-static {v0, v4, v5}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetCreationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;J)V

    .line 243
    invoke-static {v0, v6, v7}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetModificationTime(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;J)V

    .line 244
    invoke-static {v0, v8, v9}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetTrackId(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;J)V

    .line 245
    invoke-static {v0, v10, v11}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetDuration(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;J)V

    .line 246
    invoke-static {v0, v12}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetLayer(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;I)V

    move/from16 v1, v18

    .line 247
    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetAlternativeGroup(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;I)V

    move/from16 v1, v16

    .line 248
    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetVolume(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;F)V

    move-object/from16 v1, v17

    .line 249
    invoke-static {v0, v1}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetMatrix(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;[J)V

    move-wide/from16 v1, v19

    .line 250
    invoke-static {v0, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetWidth(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;D)V

    move-wide/from16 v1, v21

    .line 251
    invoke-static {v0, v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;->-$$Nest$msetHeight(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;D)V

    .line 253
    new-instance v1, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;

    invoke-direct {v1, v0}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox$Builder;)V

    return-object v1

    .line 236
    :cond_2
    new-instance v2, Ljava/text/ParseException;

    const-string v3, "Mandatory boxes are not found!"

    long-to-int v0, v0

    invoke-direct {v2, v3, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method


# virtual methods
.method public getAlternativeGroup()I
    .locals 0

    .line 123
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mAlternativeGroup:I

    return p0
.end method

.method public getCreationTime()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mCreationTime:J

    return-wide v0
.end method

.method public getDuration()J
    .locals 2

    .line 105
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mDuration:J

    return-wide v0
.end method

.method public getFlags()I
    .locals 0

    .line 69
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mFlags:I

    return p0
.end method

.method public getHeight()D
    .locals 2

    .line 163
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mHeight:D

    return-wide v0
.end method

.method public getLayer()I
    .locals 0

    .line 114
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mLayer:I

    return p0
.end method

.method public getMatrix(I)J
    .locals 0

    .line 142
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mMatrix:[J

    if-eqz p0, :cond_0

    .line 143
    aget-wide p0, p0, p1

    return-wide p0

    :cond_0
    const-wide/16 p0, -0x1

    return-wide p0
.end method

.method public getModificationTime()J
    .locals 2

    .line 87
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mModificationTime:J

    return-wide v0
.end method

.method public getTrackId()J
    .locals 2

    .line 96
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mTrackId:J

    return-wide v0
.end method

.method public getVersion()I
    .locals 0

    .line 60
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mVersion:I

    return p0
.end method

.method public getVolume()F
    .locals 0

    .line 132
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mVolume:F

    return p0
.end method

.method public getWidth()D
    .locals 2

    .line 154
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackHeaderBox;->mWidth:D

    return-wide v0
.end method
