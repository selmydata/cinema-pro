.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;
.super Ljava/lang/Object;
.source "TrackFragmentRandomAccessBox.java"


# static fields
.field private static final LENGTH_SIZE_OF_SAMPLE_NUM:I = 0x3

.field private static final LENGTH_SIZE_OF_TRAF_NUM:I = 0x3f

.field private static final LENGTH_SIZE_OF_TRUN_NUM:I = 0xc


# instance fields
.field private final mEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final mFlags:I

.field private final mLengthSizeOfSampleNum:I

.field private final mLengthSizeOfTrafNum:I

.field private final mLengthSizeOfTrunNum:I

.field private final mTrackId:J

.field private final mVersion:I


# direct methods
.method private constructor <init>(IIJIIILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJIII",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;",
            ">;)V"
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mVersion:I

    .line 129
    iput p2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mFlags:I

    .line 130
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mTrackId:J

    .line 131
    iput p5, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfTrafNum:I

    .line 132
    iput p6, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfTrunNum:I

    .line 133
    iput p7, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfSampleNum:I

    .line 134
    iput-object p8, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mEntries:Ljava/util/List;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    move-wide/from16 v0, p1

    .line 151
    invoke-static/range {p0 .. p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 153
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v4

    .line 154
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result v5

    .line 156
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    .line 157
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    const-wide/16 v10, 0x3f

    and-long/2addr v10, v8

    long-to-int v3, v10

    shr-int/lit8 v3, v3, 0x4

    const/4 v10, 0x1

    add-int/lit8 v11, v3, 0x1

    const-wide/16 v12, 0xc

    and-long/2addr v12, v8

    long-to-int v3, v12

    shr-int/lit8 v3, v3, 0x2

    add-int/lit8 v12, v3, 0x1

    const-wide/16 v13, 0x3

    and-long/2addr v8, v13

    long-to-int v3, v8

    add-int/lit8 v13, v3, 0x1

    .line 161
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v8

    .line 163
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_0
    move v15, v11

    int-to-long v10, v3

    cmp-long v10, v10, v8

    if-gez v10, :cond_1

    const/4 v10, 0x1

    if-ne v4, v10, :cond_0

    .line 168
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v16

    .line 169
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt64(Ljava/nio/ByteBuffer;)J

    move-result-wide v18

    goto :goto_1

    .line 171
    :cond_0
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v16

    .line 172
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v18

    :goto_1
    move v11, v15

    move-wide/from16 v21, v16

    move-wide/from16 v23, v18

    .line 174
    invoke-static {v2, v11}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readByte(Ljava/nio/ByteBuffer;I)J

    move-result-wide v25

    .line 175
    invoke-static {v2, v12}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readByte(Ljava/nio/ByteBuffer;I)J

    move-result-wide v27

    .line 176
    invoke-static {v2, v13}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readByte(Ljava/nio/ByteBuffer;I)J

    move-result-wide v29

    .line 178
    new-instance v15, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;

    move-object/from16 v20, v15

    invoke-direct/range {v20 .. v30}, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;-><init>(JJJJJ)V

    .line 180
    invoke-interface {v14, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v11, v15

    .line 183
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, v2, v0

    if-ltz v2, :cond_2

    .line 187
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;

    move-object v3, v0

    move v8, v11

    move v9, v12

    move v10, v13

    move-object v11, v14

    invoke-direct/range {v3 .. v11}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;-><init>(IIJIIILjava/util/List;)V

    return-object v0

    .line 184
    :cond_2
    new-instance v2, Ljava/text/ParseException;

    const-string v3, "Mandatory boxes are not found!"

    long-to-int v0, v0

    invoke-direct {v2, v3, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method


# virtual methods
.method public getEntries()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mEntries:Ljava/util/List;

    return-object p0
.end method

.method public getFlags()I
    .locals 0

    .line 68
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mFlags:I

    return p0
.end method

.method public getLengthSizeOfSampleNum()I
    .locals 0

    .line 104
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfSampleNum:I

    return p0
.end method

.method public getLengthSizeOfTrafNum()I
    .locals 0

    .line 86
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfTrafNum:I

    return p0
.end method

.method public getLengthSizeOfTrunNum()I
    .locals 0

    .line 95
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mLengthSizeOfTrunNum:I

    return p0
.end method

.method public getNumberOfEntry()J
    .locals 2

    .line 113
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mEntries:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public getTrackId()J
    .locals 2

    .line 77
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mTrackId:J

    return-wide v0
.end method

.method public getVersion()I
    .locals 0

    .line 59
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRandomAccessBox;->mVersion:I

    return p0
.end method
