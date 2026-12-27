.class public final Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;
.super Ljava/lang/Object;
.source "TrackFragmentBox.java"


# static fields
.field private static final BOX_HEADER_SIZE:I = 0x8

.field private static final SUB_SAMPLE_INFORMATION_BOX:Ljava/lang/String; = "subs"

.field private static final TRACK_FRAGMENT_BASE_MEDIA_DECODE_TIME_BOX:Ljava/lang/String; = "tfdt"

.field private static final TRACK_FRAGMENT_RUN_BOX:Ljava/lang/String; = "trun"


# instance fields
.field private final mSubsBox:Ljava/nio/ByteBuffer;

.field private final mTfdtBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;

.field private final mTrunBox:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;Ljava/util/List;Ljava/nio/ByteBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;",
            ">;",
            "Ljava/nio/ByteBuffer;",
            ")V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mTfdtBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;

    .line 78
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mTrunBox:Ljava/util/List;

    .line 79
    iput-object p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mSubsBox:Ljava/nio/ByteBuffer;

    return-void
.end method

.method static parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/UnsupportedEncodingException;,
            Ljava/text/ParseException;,
            Ljava/nio/BufferUnderflowException;
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    move-wide v5, v1

    move-object v4, v3

    :goto_0
    cmp-long v7, v5, p1

    if-gez v7, :cond_4

    const-wide/16 v7, 0x8

    .line 107
    :try_start_0
    invoke-static {p0, v7, v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 109
    invoke-static {v9}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readUInt32(Ljava/nio/ByteBuffer;)J

    move-result-wide v10

    cmp-long v12, v10, v1

    if-lez v12, :cond_3

    .line 114
    invoke-static {v9}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/ValueReader;->readFourCC(Ljava/nio/ByteBuffer;)Ljava/lang/String;

    move-result-object v9

    sub-long v7, v10, v7

    add-long/2addr v5, v10

    .line 119
    const-string v10, "tfdt"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 120
    invoke-static {p0, v7, v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;

    move-result-object v3

    goto :goto_0

    .line 122
    :cond_0
    const-string v10, "trun"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1

    .line 123
    invoke-static {p0, v7, v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;->parse(Ljava/nio/channels/FileChannel;J)Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;

    move-result-object v7

    .line 124
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 126
    :cond_1
    const-string v10, "subs"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 129
    invoke-static {p0, v7, v8}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BufferReader;->readBuffer(Ljava/nio/channels/ReadableByteChannel;J)Ljava/nio/ByteBuffer;

    move-result-object v4

    goto :goto_0

    .line 133
    :cond_2
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v9

    add-long/2addr v9, v7

    invoke-virtual {p0, v9, v10}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    goto :goto_0

    .line 111
    :cond_3
    new-instance p1, Ljava/text/ParseException;

    const-string p2, "Box size is cannot read!"

    .line 112
    invoke-virtual {p0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v1

    sub-long/2addr v1, v7

    long-to-int p0, v1

    invoke-direct {p1, p2, p0}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw p1
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    :catch_0
    :cond_4
    new-instance p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;

    invoke-direct {p0, v3, v0, v4}, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;-><init>(Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;Ljava/util/List;Ljava/nio/ByteBuffer;)V

    return-object p0
.end method


# virtual methods
.method public getSubsBox()Ljava/nio/ByteBuffer;
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mSubsBox:Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method public getTfdtBox()Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mTfdtBox:Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBaseMediaDecodeTimeBox;

    return-object p0
.end method

.method public getTrunBox()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentRunBox;",
            ">;"
        }
    .end annotation

    .line 62
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/TrackFragmentBox;->mTrunBox:Ljava/util/List;

    return-object p0
.end method
