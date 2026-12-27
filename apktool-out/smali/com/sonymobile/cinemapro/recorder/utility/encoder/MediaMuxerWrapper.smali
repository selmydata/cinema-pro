.class public Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;
.super Ljava/lang/Object;
.source "MediaMuxerWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;
    }
.end annotation


# static fields
.field private static final EXPECTED_OVERHEAD:F = 0.95f

.field private static final MIN_DURATION_MS:I = 0x64


# instance fields
.field private mFirstFramePresentationTimeUs:[J

.field private mIsFirstFrameArrived:[Z

.field private mLastProgressTimeUs:[J

.field private final mListener:Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;

.field private mMaxDurationUs:J

.field private mMaxFileSize:J

.field private mMaxLimitationReached:Z

.field private final mMuxer:Landroid/media/MediaMuxer;


# direct methods
.method public constructor <init>(Ljava/io/FileDescriptor;ILcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide v0, 0x7fffffffffffffffL

    .line 41
    iput-wide v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxDurationUs:J

    const/4 v0, 0x0

    .line 47
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxLimitationReached:Z

    .line 54
    new-instance v0, Landroid/media/MediaMuxer;

    invoke-direct {v0, p1, p2}, Landroid/media/MediaMuxer;-><init>(Ljava/io/FileDescriptor;I)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    .line 55
    iput-object p3, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mListener:Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;

    const/4 p1, 0x1

    .line 56
    new-array p2, p1, [Z

    iput-object p2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mIsFirstFrameArrived:[Z

    .line 57
    new-array p2, p1, [J

    iput-object p2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mFirstFramePresentationTimeUs:[J

    .line 58
    new-array p1, p1, [J

    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    return-void
.end method


# virtual methods
.method public addTrack(Landroid/media/MediaFormat;)I
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1}, Landroid/media/MediaMuxer;->addTrack(Landroid/media/MediaFormat;)I

    move-result p1

    .line 109
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mFirstFramePresentationTimeUs:[J

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-le p1, v0, :cond_0

    add-int/lit8 v0, p1, 0x1

    .line 110
    new-array v1, v0, [Z

    iput-object v1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mIsFirstFrameArrived:[Z

    .line 111
    new-array v1, v0, [J

    iput-object v1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mFirstFramePresentationTimeUs:[J

    .line 112
    new-array v0, v0, [J

    iput-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    :cond_0
    return p1
.end method

.method public release()V
    .locals 0

    .line 135
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0}, Landroid/media/MediaMuxer;->release()V

    return-void
.end method

.method public setLocation(FF)V
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0, p1, p2}, Landroid/media/MediaMuxer;->setLocation(FF)V

    return-void
.end method

.method public setMaxDuration(J)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1

    const-wide/16 v0, 0x64

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Minmimum duration too short"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    const-wide/16 v0, 0x3e8

    mul-long/2addr p1, v0

    .line 70
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxDurationUs:J

    return-void
.end method

.method public setMaxFileSize(J)V
    .locals 2

    const-wide/16 v0, 0x0

    .line 80
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxFileSize:J

    return-void
.end method

.method public setOrientationHint(I)V
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0, p1}, Landroid/media/MediaMuxer;->setOrientationHint(I)V

    return-void
.end method

.method public start()V
    .locals 0

    .line 121
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0}, Landroid/media/MediaMuxer;->start()V

    return-void
.end method

.method public stop()V
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {p0}, Landroid/media/MediaMuxer;->stop()V

    return-void
.end method

.method public writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .locals 7

    .line 149
    iget v0, p3, Landroid/media/MediaCodec$BufferInfo;->flags:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    .line 150
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    aget-wide v0, v0, p1

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    const/4 v0, 0x0

    .line 151
    iput v0, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    .line 154
    :try_start_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 159
    :catch_0
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    iget-wide p2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aput-wide p2, p0, p1

    return-void

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    aget-wide v0, v0, p1

    iget-wide v2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v4, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mFirstFramePresentationTimeUs:[J

    aget-wide v5, v4, p1

    sub-long/2addr v2, v5

    cmp-long v0, v0, v2

    if-gez v0, :cond_4

    .line 166
    iget-boolean v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxLimitationReached:Z

    if-eqz v0, :cond_1

    return-void

    .line 170
    :cond_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    aget-wide v0, v0, p1

    iget-wide v2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxDurationUs:J

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-ltz v0, :cond_2

    const-wide/16 v5, 0x0

    cmp-long v0, v2, v5

    if-lez v0, :cond_2

    .line 172
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxLimitationReached:Z

    .line 173
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mListener:Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;->onMaxDurationReached()V

    return-void

    .line 178
    :cond_2
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mIsFirstFrameArrived:[Z

    aget-boolean v2, v0, p1

    if-nez v2, :cond_3

    .line 179
    aput-boolean v1, v0, p1

    .line 180
    iget-wide v2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aput-wide v2, v4, p1

    .line 183
    :cond_3
    iget-wide v2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mFirstFramePresentationTimeUs:[J

    aget-wide v4, v0, p1

    sub-long/2addr v2, v4

    iput-wide v2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    .line 187
    :try_start_1
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMuxer:Landroid/media/MediaMuxer;

    invoke-virtual {v0, p1, p2, p3}, Landroid/media/MediaMuxer;->writeSampleData(ILjava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 190
    :catch_1
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mMaxLimitationReached:Z

    .line 191
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mListener:Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;

    invoke-interface {p2}, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;->onStorageFull()V

    .line 194
    :goto_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    iget-wide v0, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    aput-wide v0, p2, p1

    .line 196
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mListener:Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper;->mLastProgressTimeUs:[J

    aget-wide p0, p0, p1

    invoke-interface {p2, p0, p1}, Lcom/sonymobile/cinemapro/recorder/utility/encoder/MediaMuxerWrapper$MuxerListener;->onProgress(J)V

    :cond_4
    return-void
.end method
