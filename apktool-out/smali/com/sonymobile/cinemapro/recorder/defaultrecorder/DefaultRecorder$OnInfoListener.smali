.class Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;
.super Ljava/lang/Object;
.source "DefaultRecorder.java"

# interfaces
.implements Landroid/media/MediaRecorder$OnInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OnInfoListener"
.end annotation


# static fields
.field private static final MEDIA_RECORDER_INFO_KIND_MASK:I = 0xf

.field private static final MEDIA_RECORDER_INFO_KIND_SHIFT:I = 0x1c

.field private static final MEDIA_RECORDER_INFO_KIND_VIDEO:I = 0x1

.field private static final MEDIA_RECORDER_INFO_KIND_VIDEO_AUDIO:I = 0x2

.field private static final MEDIA_RECORDER_INFO_MASK:I = 0xfffffff


# instance fields
.field private final mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

.field private mIsAudioTrackStarted:Z

.field private mIsVideoTrackStarted:Z

.field private final mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

.field private final mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

.field final synthetic this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;


# direct methods
.method private constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;)V
    .locals 0

    .line 542
    iput-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 543
    iput-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 544
    iput-object p3, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    .line 545
    iput-object p4, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    const/4 p1, 0x0

    .line 546
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsAudioTrackStarted:Z

    .line 547
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsVideoTrackStarted:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;-><init>(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;)V

    return-void
.end method

.method private onCompleted(I)V
    .locals 1

    .line 593
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 595
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onCompleted()V

    goto :goto_0

    .line 596
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 598
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onCompleted()V

    :cond_1
    :goto_0
    return-void
.end method

.method private onInfo(Lcom/sonymobile/android/media/MediaRecorder;II)V
    .locals 1

    const p1, 0xfffffff

    and-int/2addr p1, p2

    shr-int/lit8 p2, p2, 0x1c

    and-int/lit8 p2, p2, 0xf

    const/16 v0, 0x320

    if-eq p1, v0, :cond_4

    const/16 v0, 0x321

    if-eq p1, v0, :cond_3

    const/16 v0, 0x3e8

    if-eq p1, v0, :cond_2

    const/16 v0, 0x3e9

    if-eq p1, v0, :cond_1

    const/16 p0, 0x3f2

    if-eq p1, p0, :cond_0

    goto :goto_0

    .line 578
    :cond_0
    sget-object p0, Lcom/sonymobile/cinemapro/common/util/PerfLog;->ON_RECORDING_STARTED:Lcom/sonymobile/cinemapro/common/util/PerfLog;

    invoke-virtual {p0}, Lcom/sonymobile/cinemapro/common/util/PerfLog;->transit()V

    goto :goto_0

    .line 565
    :cond_1
    invoke-direct {p0, p3, p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->onProgress(II)V

    goto :goto_0

    .line 560
    :cond_2
    invoke-direct {p0, p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->onCompleted(I)V

    goto :goto_0

    .line 575
    :cond_3
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;->onMaxFileSizeReached()V

    goto :goto_0

    .line 570
    :cond_4
    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mOnMaxReachedListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;

    invoke-interface {p0}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$OnMaxReachedListener;->onMaxDurationReached()V

    :goto_0
    return-void
.end method

.method private onProgress(II)V
    .locals 4

    .line 603
    iget-object v0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {v0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmIsMicrophoneEnabled(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 607
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsAudioTrackStarted:Z

    if-nez p2, :cond_0

    .line 608
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    invoke-interface {p2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onStarted()V

    .line 609
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsAudioTrackStarted:Z

    .line 611
    :cond_0
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {p2, v0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fputmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;J)V

    .line 612
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mAudioTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onProgress(J)V

    goto :goto_0

    :cond_1
    if-ne p2, v1, :cond_4

    .line 616
    iget-boolean p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsVideoTrackStarted:Z

    if-nez p1, :cond_4

    .line 617
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    invoke-interface {p1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onStarted()V

    .line 618
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsVideoTrackStarted:Z

    goto :goto_0

    :cond_2
    if-ne p2, v1, :cond_4

    .line 625
    iget-boolean p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsVideoTrackStarted:Z

    if-nez p2, :cond_3

    .line 626
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    invoke-interface {p2}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onStarted()V

    .line 627
    iput-boolean v1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mIsVideoTrackStarted:Z

    .line 629
    :cond_3
    iget-object p2, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {p2}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)J

    move-result-wide v0

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {p2, v0, v1}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fputmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;J)V

    .line 630
    iget-object p1, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->mVideoTrackListener:Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;

    iget-object p0, p0, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->this$0:Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;

    invoke-static {p0}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;->-$$Nest$fgetmLastProgressMillis(Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder;)J

    move-result-wide v0

    invoke-interface {p1, v0, v1}, Lcom/sonymobile/cinemapro/recorder/RecorderInterface$RecordTrackListener;->onProgress(J)V

    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method public onInfo(Landroid/media/MediaRecorder;II)V
    .locals 1

    const/4 p1, 0x0

    .line 589
    move-object v0, p1

    check-cast v0, Lcom/sonymobile/android/media/MediaRecorder;

    invoke-direct {p0, p1, p2, p3}, Lcom/sonymobile/cinemapro/recorder/defaultrecorder/DefaultRecorder$OnInfoListener;->onInfo(Lcom/sonymobile/android/media/MediaRecorder;II)V

    return-void
.end method
