.class public Lcom/sonyericsson/album/video/player/PlayerResumeParams;
.super Ljava/lang/Object;
.source "PlayerResumeParams.java"


# instance fields
.field private mDownloadPercent:I

.field private mDuration:I

.field private mIsNeedToPlayPositionUpadte:Z

.field private mPlayPosisiton:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 15
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDuration:I

    .line 17
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mPlayPosisiton:I

    .line 19
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDownloadPercent:I

    return-void
.end method


# virtual methods
.method clearAll()V
    .locals 1

    const/4 v0, -0x1

    .line 59
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDuration:I

    .line 60
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mPlayPosisiton:I

    .line 61
    iput v0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDownloadPercent:I

    return-void
.end method

.method getDownloadPercent()I
    .locals 0

    .line 55
    iget p0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDownloadPercent:I

    return p0
.end method

.method getDuration()I
    .locals 0

    .line 31
    iget p0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDuration:I

    return p0
.end method

.method getPlayPosition()I
    .locals 0

    .line 39
    iget p0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mPlayPosisiton:I

    return p0
.end method

.method isNeedToPlayPositionUpadte()Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mIsNeedToPlayPositionUpadte:Z

    return p0
.end method

.method setDownloadPercent(I)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDownloadPercent:I

    return-void
.end method

.method setDuration(I)V
    .locals 0

    .line 27
    iput p1, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mDuration:I

    return-void
.end method

.method setIsNeedToPlayPositionUpadte(Z)V
    .locals 0

    .line 43
    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mIsNeedToPlayPositionUpadte:Z

    return-void
.end method

.method setPlayPosition(I)V
    .locals 0

    .line 35
    iput p1, p0, Lcom/sonyericsson/album/video/player/PlayerResumeParams;->mPlayPosisiton:I

    return-void
.end method
