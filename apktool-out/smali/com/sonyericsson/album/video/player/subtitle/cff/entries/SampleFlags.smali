.class public Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;
.super Ljava/lang/Object;
.source "SampleFlags.java"


# instance fields
.field private final mReserved:I

.field private final mSampleDegradationPriority:I

.field private final mSampleDependsOn:I

.field private final mSampleHasRedundancy:I

.field private final mSampleIsDependedOn:I

.field private final mSampleIsDifferenceSample:Z

.field private final mSamplePaddingValue:I


# direct methods
.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;

    invoke-direct {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;-><init>(Ljava/nio/ByteBuffer;)V

    const/4 p1, 0x6

    .line 41
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mReserved:I

    const/4 p1, 0x2

    .line 42
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result v1

    iput v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleDependsOn:I

    .line 43
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result v1

    iput v1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleIsDependedOn:I

    .line 44
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleHasRedundancy:I

    const/4 p1, 0x3

    .line 45
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSamplePaddingValue:I

    const/4 p1, 0x1

    .line 46
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result v1

    if-ne v1, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleIsDifferenceSample:Z

    const/16 p1, 0x10

    .line 47
    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/player/subtitle/cff/util/BitReader;->readBits(I)I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleDegradationPriority:I

    return-void
.end method


# virtual methods
.method public getReserved()I
    .locals 0

    .line 56
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mReserved:I

    return p0
.end method

.method public getSampleDegradationPriority()I
    .locals 0

    .line 110
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleDegradationPriority:I

    return p0
.end method

.method public getSampleDependsOn()I
    .locals 0

    .line 65
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleDependsOn:I

    return p0
.end method

.method public getSampleHasRedundancy()I
    .locals 0

    .line 83
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleHasRedundancy:I

    return p0
.end method

.method public getSampleIsDependedOn()I
    .locals 0

    .line 74
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleIsDependedOn:I

    return p0
.end method

.method public getSampleIsDifferenceSample()Z
    .locals 0

    .line 101
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSampleIsDifferenceSample:Z

    return p0
.end method

.method public getSamplePaddingValue()I
    .locals 0

    .line 92
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;->mSamplePaddingValue:I

    return p0
.end method
