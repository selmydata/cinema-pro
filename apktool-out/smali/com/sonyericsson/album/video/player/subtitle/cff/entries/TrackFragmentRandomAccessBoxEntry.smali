.class public Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;
.super Ljava/lang/Object;
.source "TrackFragmentRandomAccessBoxEntry.java"


# instance fields
.field private final mMoofOffset:J

.field private final mSampleNumber:J

.field private final mTime:J

.field private final mTrafNumber:J

.field private final mTrunNumber:J


# direct methods
.method public constructor <init>(JJJJJ)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-wide p1, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTime:J

    .line 39
    iput-wide p3, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mMoofOffset:J

    .line 40
    iput-wide p5, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTrafNumber:J

    .line 41
    iput-wide p7, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTrunNumber:J

    .line 42
    iput-wide p9, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mSampleNumber:J

    return-void
.end method


# virtual methods
.method public getMoofOffset()J
    .locals 2

    .line 60
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mMoofOffset:J

    return-wide v0
.end method

.method public getSampleNumber()J
    .locals 2

    .line 87
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mSampleNumber:J

    return-wide v0
.end method

.method public getTime()J
    .locals 2

    .line 51
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTime:J

    return-wide v0
.end method

.method public getTrafNumber()J
    .locals 2

    .line 69
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTrafNumber:J

    return-wide v0
.end method

.method public getTrunNumber()J
    .locals 2

    .line 78
    iget-wide v0, p0, Lcom/sonyericsson/album/video/player/subtitle/cff/entries/TrackFragmentRandomAccessBoxEntry;->mTrunNumber:J

    return-wide v0
.end method
