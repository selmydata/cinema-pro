.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;
.super Ljava/lang/Object;
.source "TrackFragmentRunBox.java"


# static fields
.field private static final DATA_OFFSET_PRESENT:I = 0x1

.field private static final FIRST_SAMPLE_FLAGS_PRESENT:I = 0x4

.field private static final SAMPLE_COMPOSITION_TIME_OFFSET_PRESENT:I = 0x800

.field private static final SAMPLE_DURATION_PRESENT:I = 0x100

.field private static final SAMPLE_FLAGS_PRESENT:I = 0x400

.field private static final SAMPLE_SIZE_PRESENT:I = 0x200


# instance fields
.field private final mDataOffset:I

.field private final mEntries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;",
            ">;"
        }
    .end annotation
.end field

.field private final mFirstSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

.field private final mFlags:I

.field private final mSampleCount:J

.field private final mVersion:I


# direct methods
.method private constructor <init>(IIJILcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIJI",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;",
            ">;)V"
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mVersion:I

    .line 116
    iput p2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mFlags:I

    .line 117
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mSampleCount:J

    .line 118
    iput p5, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mDataOffset:I

    .line 119
    iput-object p6, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mFirstSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    .line 120
    iput-object p7, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mEntries:Ljava/util/List;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    move-wide/from16 v0, p1

    .line 137
    invoke-static/range {p0 .. p2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 139
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt8(Ljava/nio/ByteBuffer;)I

    move-result v4

    .line 140
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt24(Ljava/nio/ByteBuffer;)I

    move-result v5

    .line 142
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v6

    and-int/lit8 v3, v5, 0x1

    const/4 v8, -0x1

    const/4 v9, 0x1

    if-ne v3, v9, :cond_0

    .line 145
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v9

    long-to-int v3, v9

    move v9, v3

    goto :goto_0

    :cond_0
    move v9, v8

    :goto_0
    and-int/lit8 v3, v5, 0x4

    const/4 v10, 0x4

    const/4 v11, 0x0

    if-ne v3, v10, :cond_1

    .line 152
    new-instance v3, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    invoke-direct {v3, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;-><init>(Ljava/nio/ByteBuffer;)V

    move-object v10, v3

    goto :goto_1

    :cond_1
    move-object v10, v11

    .line 155
    :goto_1
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_2
    int-to-long v13, v3

    cmp-long v13, v13, v6

    if-gez v13, :cond_6

    and-int/lit16 v13, v5, 0x100

    const/16 v14, 0x100

    const-wide/16 v15, -0x1

    if-ne v13, v14, :cond_2

    .line 162
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v13

    move-wide/from16 v18, v13

    goto :goto_3

    :cond_2
    move-wide/from16 v18, v15

    :goto_3
    and-int/lit16 v13, v5, 0x200

    const/16 v14, 0x200

    if-ne v13, v14, :cond_3

    .line 165
    invoke-static {v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v15

    :cond_3
    move-wide/from16 v20, v15

    and-int/lit16 v13, v5, 0x400

    const/16 v14, 0x400

    if-ne v13, v14, :cond_4

    .line 168
    new-instance v13, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    invoke-direct {v13, v2}, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;-><init>(Ljava/nio/ByteBuffer;)V

    move-object/from16 v22, v13

    goto :goto_4

    :cond_4
    move-object/from16 v22, v11

    :goto_4
    and-int/lit16 v13, v5, 0x800

    const/16 v14, 0x800

    if-ne v13, v14, :cond_5

    .line 171
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v13

    move/from16 v23, v13

    goto :goto_5

    :cond_5
    move/from16 v23, v8

    .line 173
    :goto_5
    new-instance v13, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;

    move-object/from16 v17, v13

    invoke-direct/range {v17 .. v23}, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;-><init>(JJLcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;I)V

    .line 175
    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 178
    :cond_6
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->position()I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, v2, v0

    if-ltz v2, :cond_7

    .line 182
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;

    move-object v3, v0

    move v8, v9

    move-object v9, v10

    move-object v10, v12

    invoke-direct/range {v3 .. v10}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;-><init>(IIJILcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;Ljava/util/List;)V

    return-object v0

    .line 179
    :cond_7
    new-instance v2, Ljava/text/ParseException;

    const-string v3, "Mandatory boxes are not found!"

    long-to-int v0, v0

    invoke-direct {v2, v3, v0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method


# virtual methods
.method public getDataOffset()I
    .locals 0

    .line 92
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mDataOffset:I

    return p0
.end method

.method public getEntries()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;",
            ">;"
        }
    .end annotation

    .line 110
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mEntries:Ljava/util/List;

    return-object p0
.end method

.method public getFirstSampleFlags()Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;
    .locals 0

    .line 101
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mFirstSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    return-object p0
.end method

.method public getFlags()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mFlags:I

    return p0
.end method

.method public getSampleCount()J
    .locals 2

    .line 83
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mSampleCount:J

    return-wide v0
.end method

.method public getVersion()I
    .locals 0

    .line 65
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->mVersion:I

    return p0
.end method
