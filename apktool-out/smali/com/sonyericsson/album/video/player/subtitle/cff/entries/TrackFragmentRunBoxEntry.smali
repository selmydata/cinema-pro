.class public Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;
.super Ljava/lang/Object;
.source "TrackFragmentRunBoxEntry.java"


# instance fields
.field private final mSampleCompositionTimeOffset:I

.field private final mSampleDuration:J

.field private final mSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

.field private final mSampleSize:J


# direct methods
.method public constructor <init>(JJLcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;I)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleDuration:J

    .line 35
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleSize:J

    .line 36
    iput-object p5, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    .line 37
    iput p6, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleCompositionTimeOffset:I

    return-void
.end method


# virtual methods
.method public getSampleCompositionTimeOffset()I
    .locals 0

    .line 73
    iget p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleCompositionTimeOffset:I

    return p0
.end method

.method public getSampleDuration()J
    .locals 2

    .line 46
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleDuration:J

    return-wide v0
.end method

.method public getSampleFlags()Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleFlags:Lcom/sonyericsson/album/video/player/subtitle/cff/entries/SampleFlags;

    return-object p0
.end method

.method public getSampleSize()J
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRunBoxEntry;->mSampleSize:J

    return-wide v0
.end method
