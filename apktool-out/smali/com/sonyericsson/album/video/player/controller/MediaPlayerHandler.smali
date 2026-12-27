.class public Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;
.super Landroid/os/Handler;
.source "MediaPlayerHandler.java"

# interfaces
.implements Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor$OnVideoMetadataUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;,
        Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$EngineListener;
    }
.end annotation


# static fields
.field public static final BUNDLE_AUDIO_SESSION_ID:Ljava/lang/String; = "audio_session_id"

.field public static final BUNDLE_DURATION:Ljava/lang/String; = "duration"

.field public static final BUNDLE_HAS_CLOSED_CAPTION:Ljava/lang/String; = "has_closed_caption"

.field public static final BUNDLE_STREAM_META_DATA:Ljava/lang/String; = "stream_meta_data"

.field public static final BUNDLE_VIDEO_META_DATA:Ljava/lang/String; = "video_meta_data"

.field private static final INVALID_AUDIO_SESSION_ID:I = 0x0

.field public static final MIMETYPE_VIDEO:Ljava/lang/String; = "video/"

.field public static final MSG_ACTION_CLOSED_CAPTION_DISPLAY:I = 0x12

.field public static final MSG_ACTION_CLOSED_CAPTION_ENABLE:I = 0x11

.field public static final MSG_ACTION_FASTFORWARD:I = 0x7

.field public static final MSG_ACTION_FLASH_FORWARD:I = 0x1a

.field public static final MSG_ACTION_FLASH_REWIND:I = 0x1b

.field public static final MSG_ACTION_NEXT_TRACK:I = 0x14

.field public static final MSG_ACTION_PAUSE:I = 0x3

.field public static final MSG_ACTION_PLAY:I = 0x2

.field public static final MSG_ACTION_PREV_TRACK:I = 0x15

.field public static final MSG_ACTION_REWIND:I = 0x8

.field public static final MSG_ACTION_SEEK_TO:I = 0x4

.field public static final MSG_ACTION_SELECT_STREAM_INDEX:I = 0xd

.field public static final MSG_ACTION_SET_MUTE:I = 0x16

.field public static final MSG_ACTION_SET_PLAYLIST_POSITION:I = 0x18

.field public static final MSG_ACTION_SET_SUBTITLE_DISPLAY:I = 0xc

.field public static final MSG_ACTION_SET_SUBTITLE_VISIBILITY:I = 0x1d

.field public static final MSG_ACTION_SET_VIDEO_DISPLAY:I = 0x13

.field public static final MSG_ACTION_SET_VIDEO_SCALING_MODE:I = 0x17

.field public static final MSG_ACTION_START_SEEK:I = 0xe

.field public static final MSG_ACTION_STOPWINDING:I = 0x9

.field public static final MSG_ACTION_STOP_AND_SHOW_ERROR:I = 0x5

.field public static final MSG_ACTION_STOP_SEEK:I = 0xf

.field public static final MSG_BUFFERING:I = 0x68

.field public static final MSG_CREATE_MEDIA_PLAYER:I = 0x1

.field public static final MSG_DURATION_CHANGED:I = 0x12

.field public static final MSG_FASTFORWARDING:I = 0x77

.field public static final MSG_FLASH_COMPLETED:I = 0x7c

.field public static final MSG_GET_CURRENT_POSITION:I = 0x19

.field public static final MSG_GET_CURRENT_POSITION_COMPLETED:I = 0x7a

.field public static final MSG_LOADING_VIDEO:I = 0x6a

.field public static final MSG_MEDIA_INFO:I = 0x79

.field public static final MSG_MEDIA_PLAYBACK_CONTROL_ACTION:I = 0x1c

.field public static final MSG_METADATA_UPDATE:I = 0x76

.field public static final MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION:I = 0x7d

.field public static final MSG_PLAYABLE_RANGE_UPDATED:I = 0x6f

.field public static final MSG_PLAYBACK_ERROR:I = 0x64

.field public static final MSG_PLAYBACK_FINISHED:I = 0x6d

.field public static final MSG_PLAYBACK_PAUSED:I = 0x67

.field public static final MSG_PLAYBACK_STARTED:I = 0x66

.field public static final MSG_PROGRESS_UPDATED:I = 0x69

.field public static final MSG_READY_TO_PLAY:I = 0x65

.field public static final MSG_RELEASED:I = 0x6e

.field public static final MSG_REQUEST_STREAMMETADATA:I = 0x10

.field public static final MSG_REQUEST_STREAMMETADATA_COMPLETED:I = 0x70

.field public static final MSG_REWINDING:I = 0x78

.field public static final MSG_SET_PROGRESS_REFRESH_INTERVAL:I = 0x71

.field public static final MSG_SHUTDOWN_MEDIA_PLAYER_HANDLER:I = 0x6

.field public static final MSG_START_WINDING:I = 0x74

.field public static final MSG_STOP_SEEK:I = 0x7b

.field public static final MSG_STOP_WINDING:I = 0x75

.field public static final MSG_TRACK_CHANGED:I = 0x73

.field public static final MSG_TRACK_CHANGE_STARTED:I = 0x72

.field public static final MSG_VIDEO_SIZE_CHANGED:I = 0x6b


# instance fields
.field private mAudioSessionId:I

.field private final mCapability:Lcom/sonyericsson/album/video/player/Capability;

.field private final mContext:Landroid/content/Context;

.field private mCurrentState:I

.field private mHasTimedTextData:Z

.field private final mIntent:Landroid/content/Intent;

.field private final mIsPauseBeforeSeek:Z

.field private final mIsRemotePlayback:Z

.field private mIsTrackChanging:Z

.field private mLastSeekPos:I

.field private final mListener:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngineListener;

.field private final mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

.field private mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

.field private mNowPlayingIntent:Landroid/content/Intent;

.field private volatile mOneContentPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

.field private final mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

.field private final mPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

.field private final mPositionMonitor:Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

.field private mScalingMode:I

.field private mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

.field private mSoundSettingExists:Z

.field private mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

.field private mSubtitleSurfaceHolder:Landroid/view/SurfaceHolder;

.field private final mSubtitleTrackChangeListener:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager$SubtitleTrackChangeListener;

.field private mSubtitleVisibility:Z

.field private mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

.field private mTtsAdapter:Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;

.field private final mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

.field private mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;


# direct methods
.method static bridge synthetic -$$Nest$fgetmIsTrackChanging(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsTrackChanging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMainThreadHandlerWrapper(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMediaPlayerEngine(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPlaylist(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/IPlaylist;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSetDisplaySafeCaller(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubtitleHandler(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSubtitleVisibility(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleVisibility:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTrackSelectionManager(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoConfig(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/controller/VideoConfig;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVideoMetadataMonitor(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;
    .locals 0

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCurrentState(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;I)V
    .locals 0

    iput p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCurrentState:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHasTimedTextData(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mHasTimedTextData:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcreateStreamMetadata(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->createStreamMetadata()Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhasTimedTextTrack(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Landroid/net/Uri;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->hasTimedTextTrack(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misDrmContent(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)Z
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isDrmContent()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$monPlaybackCompleted(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->onPlaybackCompleted(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprepare(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->prepare()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadyToPlay(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->readyToPlay(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendErrorMessage(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendErrorMessage(Landroid/os/Bundle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDataSource(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)V
    .locals 0

    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setDataSource()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDisplay(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setDisplay(Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetSubtitleEnable(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setSubtitleEnable(Z)V

    return-void
.end method

.method protected constructor <init>(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)V
    .locals 3

    .line 330
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmLooper(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x0

    .line 240
    iput v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    const/4 v0, -0x1

    .line 242
    iput v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mScalingMode:I

    .line 244
    new-instance v1, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$EngineListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$EngineListener;-><init>(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$EngineListener-IA;)V

    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mListener:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngineListener;

    .line 246
    iput v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mLastSeekPos:I

    const/4 v0, 0x1

    .line 248
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleVisibility:Z

    .line 254
    new-instance v0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$1;

    invoke-direct {v0, p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$1;-><init>(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleTrackChangeListener:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager$SubtitleTrackChangeListener;

    .line 331
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmContext(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    .line 332
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmSetDisplaySafeCaller(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    .line 333
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmSeed(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object v1

    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

    .line 334
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmSeed(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/sonyericsson/album/video/player/PlaylistSeed;->createPlaylist(Landroid/content/Context;)Lcom/sonyericsson/album/video/player/IPlaylist;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    .line 335
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmCapability(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Lcom/sonyericsson/album/video/player/Capability;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    .line 336
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmIntent(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIntent:Landroid/content/Intent;

    .line 338
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmVideoConfig(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    .line 339
    new-instance v1, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmMainThreadHandler(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Landroid/os/Handler;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    .line 340
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmIsRemotePlayback(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsRemotePlayback:Z

    .line 341
    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;->-$$Nest$fgetmIsPauseBeforeSeek(Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsPauseBeforeSeek:Z

    .line 343
    new-instance p1, Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

    invoke-direct {p1, v0}, Lcom/sonyericsson/album/video/player/controller/PositionMonitor;-><init>(Lcom/sonyericsson/album/video/player/controller/VideoConfig;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPositionMonitor:Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

    return-void
.end method

.method private changeTrackToNext(Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;Z)V
    .locals 1

    .line 867
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getPosition()I

    move-result v0

    .line 868
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->moveNextTrack(Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 869
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {p1}, Lcom/sonyericsson/album/video/player/IPlaylist;->getPosition()I

    move-result p1

    if-eq v0, p1, :cond_0

    .line 870
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->doTrackChange()V

    :cond_0
    const/4 p1, 0x0

    .line 872
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->seekAndSetPlayStatus(IZ)V

    goto :goto_0

    .line 874
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 p1, 0x6d

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendEmptyMessage(I)V

    :goto_0
    return-void
.end method

.method private createMediaPlayerEngine(Landroid/net/Uri;)V
    .locals 4

    .line 973
    new-instance v0, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-direct {v0, v1, v2}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;-><init>(Landroid/content/Context;Lcom/sonyericsson/album/video/player/IPlaylist;)V

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    .line 974
    invoke-virtual {v0, p0}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->setOnVideoMetadataUpdatedListener(Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor$OnVideoMetadataUpdatedListener;)V

    .line 976
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    const-string v1, ".srt"

    invoke-static {v0, p1, v1}, Lcom/sonyericsson/album/video/common/PathUtils;->hasExtraFile(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mHasTimedTextData:Z

    .line 977
    new-instance v0, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    invoke-direct {v0, v1, p1, v2}, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;-><init>(Landroid/content/Context;Landroid/net/Uri;Lcom/sonyericsson/album/video/player/controller/VideoConfig;)V

    .line 979
    iget-boolean v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsRemotePlayback:Z

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;->setIsRemotePlayback(Z)Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;

    .line 980
    iget-boolean v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsPauseBeforeSeek:Z

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;->setIsPauseBeforeSeek(Z)Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;

    .line 982
    new-instance v1, Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTtsAdapter:Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;

    .line 984
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    const-string v2, ".srt"

    invoke-static {v1, p1, v2}, Lcom/sonyericsson/album/video/common/PathUtils;->hasExtraFile(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 985
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    const-string v2, ".srt"

    .line 986
    invoke-static {v1, p1, v2}, Lcom/sonyericsson/album/video/common/PathUtils;->changeUriExtension(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 988
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/sonyericsson/album/video/player/controller/SrtCacheManager;->getSrtPath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 991
    :goto_0
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTtsAdapter:Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;

    invoke-virtual {v0, v1, v2}, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;->setTimedTextParam(Ljava/lang/String;Landroid/media/MediaPlayer$OnTimedTextListener;)Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;

    .line 993
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/engine/MediaPlayerEngineImp$Builder;->build()Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    move-result-object v0

    .line 998
    monitor-enter p0

    .line 999
    :try_start_0
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    .line 1000
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1002
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPositionMonitor:Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

    iget-object v3, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleTrackChangeListener:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager$SubtitleTrackChangeListener;

    .line 1003
    invoke-static {v1, v0, p1, v2, v3}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->create(Landroid/content/Context;Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;Landroid/net/Uri;Lcom/sonyericsson/album/video/player/controller/PositionMonitor;Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager$SubtitleTrackChangeListener;)Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    move-result-object p1

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    .line 1006
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoConfig;->shouldFinishOnCompletion()Z

    move-result v0

    invoke-interface {p1, v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setFinishOnCompletion(Z)V

    .line 1008
    new-instance p1, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-direct {p1, v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    .line 1011
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPositionMonitor:Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-virtual {p1, v0}, Lcom/sonyericsson/album/video/player/controller/PositionMonitor;->startMonitoring(Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;)V

    .line 1012
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mListener:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngineListener;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->addListener(Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngineListener;Z)V

    .line 1013
    sget-object p1, Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;->AUDIO_EFFECT_CONTROL_PANEL:Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/sonyericsson/album/video/common/IntentHelper$ExternalApp;->isAvailable(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSoundSettingExists:Z

    .line 1014
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getAudioSessionId()I

    move-result p1

    iput p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    .line 1015
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/controller/VideoConfig;->isEnableSoundEnhance()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSoundSettingExists:Z

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    invoke-static {p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isValidAudioSessionId(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1017
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    invoke-static {p1, v0, v1}, Lcom/sonyericsson/album/video/common/Utils;->enableSoundEnhancement(Landroid/content/Context;IZ)V

    .line 1019
    :cond_1
    iget p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mScalingMode:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    .line 1020
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setVideoScalingMode(I)V

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    .line 1000
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private createStreamMetadata()Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;
    .locals 3

    .line 947
    new-instance v0, Lcom/sonyericsson/album/video/metadata/common/StreamMetadata$Builder;

    const/4 v1, 0x0

    iget-boolean v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mHasTimedTextData:Z

    invoke-direct {v0, v1, v1, v2}, Lcom/sonyericsson/album/video/metadata/common/StreamMetadata$Builder;-><init>(ZZZ)V

    .line 950
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {p0, v0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->getSelectedTrack(Lcom/sonyericsson/album/video/metadata/common/StreamMetadata$Builder;)V

    .line 952
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/StreamMetadata$Builder;->build()Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;

    move-result-object p0

    return-object p0
.end method

.method private doTrackChange()V
    .locals 3

    const/4 v0, 0x1

    .line 1054
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsTrackChanging:Z

    .line 1055
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v1, 0x72

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendEmptyMessage(I)V

    .line 1058
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->releaseMediaPlayerEngine()V

    .line 1061
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->createMediaPlayerEngine(Landroid/net/Uri;)V

    .line 1063
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1064
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v1

    const-string v2, "video_meta_data"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1065
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v2, 0x73

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithBundle(ILandroid/os/Bundle;)V

    const/4 v0, 0x0

    .line 1066
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsTrackChanging:Z

    return-void
.end method

.method private fastforward(FZZ)V
    .locals 3

    .line 1193
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 1194
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v2, 0x74

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithObject(ILjava/lang/Object;)V

    .line 1195
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, p1, p2, p3}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->fastforward(FZZ)V

    return-void
.end method

.method private flashForward(I)I
    .locals 3

    .line 1234
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 1235
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getCurrentPosition()I

    move-result v0

    .line 1236
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v2}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getDuration()I

    move-result v2

    if-lt v0, v2, :cond_0

    return v1

    :cond_0
    add-int/2addr v0, p1

    if-le v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    .line 1244
    :goto_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, v2}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->flash(I)V

    return p1

    :cond_2
    return v1
.end method

.method private flashRewind(I)I
    .locals 2

    .line 1252
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 1253
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getCurrentPosition()I

    move-result v0

    if-gtz v0, :cond_0

    return v1

    :cond_0
    sub-int/2addr v0, p1

    if-gez v0, :cond_1

    const/4 v0, 0x0

    .line 1261
    :cond_1
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->flash(I)V

    return p1

    :cond_2
    return v1
.end method

.method private forceChangeTrackToNext()V
    .locals 2

    .line 862
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isPlaying()Z

    move-result v0

    .line 863
    sget-object v1, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_SEQUENTIAL_REPEAT:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    invoke-direct {p0, v1, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->changeTrackToNext(Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;Z)V

    return-void
.end method

.method private forceChangeTrackToPrev()V
    .locals 2

    .line 879
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isPlaying()Z

    move-result v0

    .line 881
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->movePrevTrackTrack()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 882
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->doTrackChange()V

    :cond_0
    const/4 v1, 0x0

    .line 885
    invoke-direct {p0, v1, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->seekAndSetPlayStatus(IZ)V

    return-void
.end method

.method private getPlayMode()Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;
    .locals 2

    .line 833
    sget-object v0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler$2;->$SwitchMap$com$sonyericsson$album$video$player$Capability$ForcePlayMode:[I

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/Capability;->getForcePlayMode()Lcom/sonyericsson/album/video/player/Capability$ForcePlayMode;

    move-result-object v1

    invoke-virtual {v1}, Lcom/sonyericsson/album/video/player/Capability$ForcePlayMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 840
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-static {p0}, Lcom/sonyericsson/album/video/common/UserSetting;->getInstance(Landroid/content/Context;)Lcom/sonyericsson/album/video/common/UserSetting;

    move-result-object p0

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/common/UserSetting;->getPlayMode()Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    move-result-object p0

    return-object p0

    .line 837
    :cond_0
    sget-object p0, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_ONE_REPEAT:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    return-object p0

    .line 835
    :cond_1
    sget-object p0, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_ONE:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    return-object p0
.end method

.method private getSelectedSubtitleTrackInfo()Lcom/sonyericsson/mediaproxy/player/TrackInfo;
    .locals 4

    .line 1112
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    sget-object v1, Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;->Subtitle:Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->getSelectedTrackIndex(Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    return-object v1

    .line 1116
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->getTrackInfo()[Lcom/sonyericsson/mediaproxy/player/TrackInfo;

    move-result-object p0

    .line 1117
    sget-object v3, Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;->Subtitle:Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;

    .line 1118
    invoke-static {p0, v3, v0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->getTrackInfoIndex([Lcom/sonyericsson/mediaproxy/player/TrackInfo;Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;I)I

    move-result v0

    if-ne v0, v2, :cond_1

    return-object v1

    .line 1122
    :cond_1
    aget-object p0, p0, v0

    return-object p0
.end method

.method private getSubtitleAdapter(Landroid/net/Uri;)Lcom/sonyericsson/album/video/player/subtitle/ISubtitleAdapter;
    .locals 2

    .line 1126
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->getSelectedSubtitleTrackInfo()Lcom/sonyericsson/mediaproxy/player/TrackInfo;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1131
    :cond_0
    invoke-virtual {p1}, Lcom/sonyericsson/mediaproxy/player/TrackInfo;->getTrackType()I

    move-result p1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_1

    .line 1139
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTtsAdapter:Lcom/sonyericsson/album/video/player/subtitle/TimedTextSubtitleAdapter;

    :cond_1
    return-object v0
.end method

.method private hasTimedTextTrack(Landroid/net/Uri;)Z
    .locals 4

    .line 956
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    const-string v1, ".srt"

    invoke-static {v0, p1, v1}, Lcom/sonyericsson/album/video/common/PathUtils;->hasExtraFile(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 960
    :cond_0
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 961
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->getTrackInfo()[Lcom/sonyericsson/mediaproxy/player/TrackInfo;

    move-result-object p0

    move p1, v1

    .line 962
    :goto_0
    array-length v2, p0

    if-ge p1, v2, :cond_2

    .line 963
    aget-object v2, p0, p1

    invoke-virtual {v2}, Lcom/sonyericsson/mediaproxy/player/TrackInfo;->getTrackType()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private isDrmContent()Z
    .locals 2

    .line 1180
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/sonyericsson/album/video/common/DrmChecker;->isDrmContent(Landroid/content/Context;Landroid/net/Uri;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 1182
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Utils.isDrmContent() is failed by IllegalArgumentException! "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1183
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1182
    invoke-static {p0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private isPlaying()Z
    .locals 1

    .line 910
    iget p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCurrentState:I

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isValidAudioSessionId(I)Z
    .locals 0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private moveNextTrack(Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;)Z
    .locals 5

    .line 1307
    sget-object v0, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_ONE:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1310
    :cond_0
    sget-object v0, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_ONE_REPEAT:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    invoke-virtual {v0, p1}, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    return v2

    .line 1313
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getCount()I

    move-result v0

    .line 1314
    iget-object v3, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v3}, Lcom/sonyericsson/album/video/player/IPlaylist;->getPosition()I

    move-result v3

    .line 1315
    sget-object v4, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_SEQUENTIAL:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    invoke-virtual {v4, p1}, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    add-int/2addr v3, v2

    if-ge v3, v0, :cond_2

    .line 1317
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {p0, v3}, Lcom/sonyericsson/album/video/player/IPlaylist;->setPosition(I)V

    return v2

    :cond_2
    return v1

    .line 1321
    :cond_3
    sget-object v4, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_SEQUENTIAL_REPEAT:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    invoke-virtual {v4, p1}, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    add-int/2addr v3, v2

    .line 1322
    rem-int/2addr v3, v0

    .line 1323
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {p0, v3}, Lcom/sonyericsson/album/video/player/IPlaylist;->setPosition(I)V

    return v2

    :cond_4
    return v1
.end method

.method private movePrevTrackTrack()Z
    .locals 1

    .line 1299
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->prev()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 1302
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->setPosition(I)V

    return v0
.end method

.method private onPlaybackCompleted(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 845
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->getPlayMode()Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;->PLAY_MODE_ONE:Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;

    :goto_0
    const/4 v0, 0x1

    .line 846
    invoke-direct {p0, p1, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->changeTrackToNext(Lcom/sonyericsson/album/video/common/UserSetting$PlayMode;Z)V

    return-void
.end method

.method private pause()V
    .locals 0

    .line 1210
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->pause()V

    return-void
.end method

.method private play()V
    .locals 0

    .line 1189
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->play()V

    return-void
.end method

.method private prepare()V
    .locals 0

    .line 1168
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->prepareMediaPlayerEngine()V

    return-void
.end method

.method private prepareSubtitleHandler()V
    .locals 4

    .line 1145
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    if-nez v0, :cond_0

    return-void

    .line 1149
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->isSubtitleEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1150
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->getSubtitleAdapter(Landroid/net/Uri;)Lcom/sonyericsson/album/video/player/subtitle/ISubtitleAdapter;

    move-result-object v0

    .line 1151
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleSurfaceHolder:Landroid/view/SurfaceHolder;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 1152
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    iget-boolean v3, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleVisibility:Z

    invoke-virtual {v2, v1, v3, v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->prepare(Landroid/view/SurfaceHolder;ZLcom/sonyericsson/album/video/player/subtitle/ISubtitleAdapter;)V

    const/16 v0, 0x64

    .line 1158
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setProgressRefreshInterval(I)V

    return-void

    .line 1163
    :cond_1
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->clear()V

    .line 1164
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->release()V

    return-void
.end method

.method private readyToPlay(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;)V
    .locals 1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 918
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setNowPlayingIntent(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    .line 919
    iget-object p2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {p2}, Lcom/sonyericsson/album/video/player/IPlaylist;->getOneContentPlaylistSeed()Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object p2

    iput-object p2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mOneContentPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

    .line 921
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 922
    const-string v0, "video_meta_data"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 923
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getAudioSessionId()I

    move-result p1

    const-string v0, "audio_session_id"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 924
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPositionMonitor:Lcom/sonyericsson/album/video/player/controller/PositionMonitor;

    invoke-virtual {p1}, Lcom/sonyericsson/album/video/player/controller/PositionMonitor;->getDuration()I

    move-result p1

    const-string v0, "duration"

    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 925
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 p1, 0x65

    invoke-virtual {p0, p1, p2}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithBundle(ILandroid/os/Bundle;)V

    return-void

    .line 915
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Input should not be null!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private release()V
    .locals 2

    const/4 v0, 0x0

    .line 1172
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setDisplay(Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V

    .line 1173
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->release()V

    .line 1174
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    return-void
.end method

.method private releaseMediaPlayerEngine()V
    .locals 3

    .line 1025
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoConfig:Lcom/sonyericsson/album/video/player/controller/VideoConfig;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoConfig;->isEnableSoundEnhance()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSoundSettingExists:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    invoke-static {v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isValidAudioSessionId(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1027
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/sonyericsson/album/video/common/Utils;->enableSoundEnhancement(Landroid/content/Context;IZ)V

    .line 1028
    iput v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mAudioSessionId:I

    .line 1034
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_1

    .line 1035
    monitor-enter p0

    .line 1036
    :try_start_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->release()V

    .line 1037
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 1040
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1041
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->release()V

    .line 1042
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    .line 1045
    :cond_2
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    if-eqz v0, :cond_3

    .line 1046
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->shutdown()V

    .line 1047
    iput-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    :cond_3
    const/4 v0, 0x1

    .line 1050
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleVisibility:Z

    return-void
.end method

.method private reset()V
    .locals 0

    .line 1214
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->reset()V

    return-void
.end method

.method private rewind(FZZ)V
    .locals 3

    .line 1199
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 1200
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v2, 0x74

    invoke-virtual {v1, v2, v0}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithObject(ILjava/lang/Object;)V

    .line 1201
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, p1, p2, p3}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->rewind(FZZ)V

    return-void
.end method

.method private seekAndSetPlayStatus(IZ)V
    .locals 0

    .line 889
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->seekTo(I)V

    if-eqz p2, :cond_0

    .line 891
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->play()V

    goto :goto_0

    .line 893
    :cond_0
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->pause()V

    :goto_0
    return-void
.end method

.method private seekTo(I)V
    .locals 1

    .line 1222
    iput p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mLastSeekPos:I

    .line 1223
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->seekTo(I)V

    .line 1224
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->clear(I)V

    return-void
.end method

.method private sendErrorMessage(Landroid/os/Bundle;)V
    .locals 2

    if-nez p1, :cond_0

    .line 1104
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 1105
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    sget v1, Lcom/sonyericsson/album/video/R$string;->video_playback_error_generic_failure_txt:I

    .line 1106
    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1105
    const-string v1, "error_message"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1108
    :cond_0
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v0, 0x64

    invoke-virtual {p0, v0, p1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendErrorMessage(ILandroid/os/Bundle;)V

    return-void
.end method

.method private sendUpdatedMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 2

    .line 1269
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1270
    const-string v1, "video_meta_data"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1271
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 p1, 0x76

    .line 1272
    invoke-virtual {p0, p1, v0}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithBundle(ILandroid/os/Bundle;)V

    return-void
.end method

.method private setDataSource()V
    .locals 4

    .line 929
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    .line 930
    iget-boolean v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIsRemotePlayback:Z

    if-eqz v1, :cond_0

    .line 931
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v1}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 932
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    .line 935
    :cond_0
    new-instance v1, Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2, v0}, Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    .line 936
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getDuration()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;->setDuration(J)Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v1}, Lcom/sonyericsson/album/video/player/IPlaylist;->getMimeType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;->setMimeType(Ljava/lang/String;)Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;

    move-result-object v0

    .line 937
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/engine/states/DataSource$Builder;->build()Lcom/sonyericsson/album/video/player/engine/states/DataSource;

    move-result-object v0

    .line 938
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0, v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setDataSource(Lcom/sonyericsson/album/video/player/engine/states/DataSource;)V

    return-void
.end method

.method private setDisplay(Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V
    .locals 1

    .line 1276
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 1281
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setSurfaceFrameRate()V

    .line 1282
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-virtual {p1, p0}, Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;->setDisplay(Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 1284
    invoke-interface {v0, p0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setDisplay(Landroid/view/SurfaceHolder;)V

    :goto_0
    return-void
.end method

.method private setNowPlayingIntent(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 9

    .line 1071
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getCount()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "capability_prefs"

    const-string v3, "playlist_seed"

    if-gt v0, v1, :cond_0

    .line 1073
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIntent:Landroid/content/Intent;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 1074
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

    invoke-virtual {p1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1075
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    invoke-virtual {p1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1076
    iput-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mNowPlayingIntent:Landroid/content/Intent;

    return-void

    .line 1079
    :cond_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylistSeed:Lcom/sonyericsson/album/video/player/PlaylistSeed;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlaylistSeed;->copy()Lcom/sonyericsson/album/video/player/PlaylistSeed;

    move-result-object v0

    .line 1080
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v1}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    .line 1081
    iget-object v4, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v4}, Lcom/sonyericsson/album/video/player/IPlaylist;->getDisplayName()Ljava/lang/String;

    move-result-object v4

    .line 1082
    iget-object v5, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v5}, Lcom/sonyericsson/album/video/player/IPlaylist;->getPosition()I

    move-result v5

    .line 1083
    iget-object v6, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v6}, Lcom/sonyericsson/album/video/player/IPlaylist;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 1086
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlaylistSeed;->getParams()Lcom/sonyericsson/album/video/player/PlaylistSeedParams;

    move-result-object v7

    .line 1087
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getDatabaseId()I

    move-result v8

    invoke-virtual {v7, v5, v8, v4}, Lcom/sonyericsson/album/video/player/PlaylistSeedParams;->updateStartPosition(IILjava/lang/String;)V

    .line 1089
    invoke-virtual {p1}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getMimeType()Ljava/lang/String;

    move-result-object p1

    .line 1090
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 1091
    invoke-virtual {v7}, Lcom/sonyericsson/album/video/player/PlaylistSeedParams;->getMimeType()Ljava/lang/String;

    move-result-object p1

    .line 1094
    :cond_1
    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mIntent:Landroid/content/Intent;

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 1095
    invoke-virtual {v4, v1, p1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1096
    invoke-virtual {v4, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1097
    iget-object p1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCapability:Lcom/sonyericsson/album/video/player/Capability;

    invoke-virtual {v4, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1098
    const-string p1, "android.intent.extra.TITLE"

    invoke-virtual {v4, p1, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1099
    iput-object v4, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mNowPlayingIntent:Landroid/content/Intent;

    return-void
.end method

.method private setPlaylistPosition(ILcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V
    .locals 1

    .line 850
    iput-object p2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    .line 851
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->isPlaying()Z

    move-result p2

    .line 853
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getPosition()I

    move-result v0

    if-eq v0, p1, :cond_0

    .line 854
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0, p1}, Lcom/sonyericsson/album/video/player/IPlaylist;->setPosition(I)V

    .line 855
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->doTrackChange()V

    :cond_0
    const/4 p1, 0x0

    .line 858
    invoke-direct {p0, p1, p2}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->seekAndSetPlayStatus(IZ)V

    return-void
.end method

.method private setProgressRefreshInterval(I)V
    .locals 0

    .line 1228
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz p0, :cond_0

    .line 1229
    invoke-interface {p0, p1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setProgressRefreshInterval(I)V

    :cond_0
    return-void
.end method

.method private setSubtitleEnable(Z)V
    .locals 1

    .line 1293
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->isPrepared()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1294
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {p0, p1}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->enable(Z)V

    :cond_0
    return-void
.end method

.method private setSurfaceFrameRate()V
    .locals 3

    .line 1330
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1331
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    .line 1332
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;->getContentRecordSettingsItem()Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;

    move-result-object v0

    .line 1333
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    .line 1334
    invoke-interface {v2}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v2

    .line 1333
    invoke-static {v1, v0, v2}, Lcom/sonymobile/cinemapro/common/util/media/MediaUtils;->calculatePlayRefreshRate(Landroid/content/Context;Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;Landroid/net/Uri;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1336
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;->setFrameRate(FI)V

    :cond_0
    return-void
.end method

.method private stop()V
    .locals 0

    .line 1218
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {p0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->stop()V

    return-void
.end method

.method private stopSeek()V
    .locals 1

    .line 1205
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->stopSeek()V

    .line 1206
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {p0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->onSeekStopped()V

    return-void
.end method


# virtual methods
.method public getCurrentState()I
    .locals 0

    .line 898
    iget p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mCurrentState:I

    return p0
.end method

.method public getNowPlayingIntent()Landroid/content/Intent;
    .locals 1

    .line 902
    iget-object p0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mNowPlayingIntent:Landroid/content/Intent;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 906
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p0}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    return-object v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 5

    .line 349
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x71

    if-eq v0, v1, :cond_6

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    const/4 v1, -0x1

    packed-switch v0, :pswitch_data_1

    const/16 v4, 0x7c

    packed-switch v0, :pswitch_data_2

    goto/16 :goto_0

    .line 574
    :pswitch_0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 575
    iput-boolean v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleVisibility:Z

    if-eqz v0, :cond_0

    .line 576
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->isSubtitleEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    move v2, v3

    :cond_0
    invoke-direct {p0, v2}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setSubtitleEnable(Z)V

    goto/16 :goto_0

    .line 567
    :pswitch_1
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 568
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v3, 0x7d

    .line 569
    invoke-virtual {v2, v3, v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithArgs(III)V

    goto/16 :goto_0

    .line 561
    :pswitch_2
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 562
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->flashRewind(I)I

    move-result v0

    .line 563
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    invoke-virtual {v2, v4, v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithArgs(III)V

    goto/16 :goto_0

    .line 555
    :pswitch_3
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 556
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->flashForward(I)I

    move-result v0

    .line 557
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    invoke-virtual {v1, v4, v0, v3}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithArgs(III)V

    goto/16 :goto_0

    .line 482
    :pswitch_4
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 483
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->getCurrentPosition()I

    move-result v0

    .line 484
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v3, 0x7a

    .line 485
    invoke-virtual {v2, v3, v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithArgs(III)V

    goto/16 :goto_0

    .line 535
    :pswitch_5
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 536
    iget v0, p1, Landroid/os/Message;->arg1:I

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    invoke-direct {p0, v0, v1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setPlaylistPosition(ILcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V

    goto/16 :goto_0

    .line 548
    :pswitch_6
    iget v0, p1, Landroid/os/Message;->arg1:I

    iput v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mScalingMode:I

    .line 549
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 550
    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-interface {v0, v1}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setVideoScalingMode(I)V

    goto/16 :goto_0

    .line 541
    :pswitch_7
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 542
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v1, :cond_7

    .line 543
    invoke-interface {v1, v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setMute(Z)V

    goto/16 :goto_0

    .line 526
    :pswitch_8
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 527
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->forceChangeTrackToPrev()V

    goto/16 :goto_0

    .line 517
    :pswitch_9
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 518
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->forceChangeTrackToNext()V

    goto/16 :goto_0

    .line 509
    :pswitch_a
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    .line 510
    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setDisplay(Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;)V

    goto/16 :goto_0

    .line 452
    :pswitch_b
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->prepareSubtitleHandler()V

    goto/16 :goto_0

    .line 473
    :pswitch_c
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 474
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->createStreamMetadata()Lcom/sonyericsson/album/video/metadata/common/StreamMetadata;

    move-result-object v0

    .line 475
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 476
    const-string v2, "stream_meta_data"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 477
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v2, 0x70

    .line 478
    invoke-virtual {v0, v2, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithBundle(ILandroid/os/Bundle;)V

    goto/16 :goto_0

    .line 462
    :pswitch_d
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 463
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->stopSeek()V

    .line 464
    iget v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mLastSeekPos:I

    if-le v0, v1, :cond_1

    .line 465
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v3, 0x7b

    .line 466
    invoke-virtual {v1, v3, v0, v2}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendMessageWithArgs(III)V

    goto/16 :goto_0

    .line 468
    :cond_1
    const-string v0, "The last seeked position is invalid."

    invoke-static {v0}, Lcom/sonyericsson/album/video/common/Logger;->w(Ljava/lang/String;)V

    goto/16 :goto_0

    .line 455
    :pswitch_e
    iput v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mLastSeekPos:I

    .line 456
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 457
    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->startSeek()V

    .line 458
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->onSeekStarted()V

    goto/16 :goto_0

    .line 425
    :pswitch_f
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 426
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;

    .line 427
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 430
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {v2, v0, v1}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->storeTrack(Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;I)V

    .line 431
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    invoke-virtual {v2, v0, v1}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->selectTrack(Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;I)V

    .line 432
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->prepareSubtitleHandler()V

    goto/16 :goto_0

    .line 439
    :pswitch_10
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mTrackSelectionManager:Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;

    if-eqz v0, :cond_7

    sget-object v1, Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;->Subtitle:Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;

    .line 440
    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/controller/TrackSelectionManager;->isTrackExist(Lcom/sonyericsson/mediaproxy/player/IPlayer$StreamType;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 441
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/view/SurfaceHolder;

    .line 442
    iput-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleSurfaceHolder:Landroid/view/SurfaceHolder;

    .line 443
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v1}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->getSubtitleAdapter(Landroid/net/Uri;)Lcom/sonyericsson/album/video/player/subtitle/ISubtitleAdapter;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 445
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->prepareSubtitleHandler()V

    goto/16 :goto_0

    .line 447
    :cond_2
    iget-object v1, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v1, v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setSubtitleDisplay(Landroid/view/SurfaceHolder;)V

    goto/16 :goto_0

    .line 416
    :pswitch_11
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 417
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v1, 0x75

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->sendEmptyMessage(I)V

    .line 418
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->stopwinding()V

    goto/16 :goto_0

    .line 410
    :pswitch_12
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 411
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 412
    aget-object v2, v0, v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aget-object v3, v0, v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v2, v3, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->rewind(FZZ)V

    goto/16 :goto_0

    .line 404
    :pswitch_13
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 405
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 406
    aget-object v2, v0, v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    aget-object v3, v0, v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    aget-object v0, v0, v1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-direct {p0, v2, v3, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->fastforward(FZZ)V

    goto/16 :goto_0

    .line 493
    :pswitch_14
    invoke-virtual {p0, v4}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 494
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->releaseMediaPlayerEngine()V

    .line 495
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->close()V

    .line 496
    iput-object v4, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSetDisplaySafeCaller:Lcom/sonyericsson/album/video/player/controller/SetDisplaySafeCaller;

    .line 497
    iput-object v4, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleSurfaceHolder:Landroid/view/SurfaceHolder;

    goto/16 :goto_0

    .line 397
    :pswitch_15
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_3

    .line 398
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->stop()V

    .line 399
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v3

    invoke-interface {v0, v1, v2, v3}, Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;->setError(IILandroid/os/Bundle;)V

    .line 401
    :cond_3
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendErrorMessage(Landroid/os/Bundle;)V

    goto/16 :goto_0

    .line 388
    :pswitch_16
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mVideoMetadataMonitor:Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;

    if-eqz v0, :cond_7

    .line 389
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/controller/VideoMetadataMonitor;->getVideoMetadata()Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 391
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMainThreadHandlerWrapper:Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;

    const/16 v1, 0x69

    invoke-virtual {v0, v1}, Lcom/sonyericsson/album/video/player/controller/MainThreadHandlerWrapper;->removeMessages(I)V

    .line 392
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->seekTo(I)V

    goto :goto_0

    .line 383
    :pswitch_17
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 384
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->pause()V

    goto :goto_0

    .line 378
    :pswitch_18
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mMediaPlayerEngine:Lcom/sonyericsson/album/video/player/engine/IMediaPlayerEngine;

    if-eqz v0, :cond_7

    .line 379
    invoke-direct {p0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->play()V

    goto :goto_0

    .line 353
    :pswitch_19
    :try_start_0
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->open()V

    .line 355
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 356
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mPlaylist:Lcom/sonyericsson/album/video/player/IPlaylist;

    invoke-interface {v0}, Lcom/sonyericsson/album/video/player/IPlaylist;->getContentUri()Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->createMediaPlayerEngine(Landroid/net/Uri;)V

    goto :goto_0

    .line 358
    :cond_4
    invoke-direct {p0, v4}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendErrorMessage(Landroid/os/Bundle;)V
    :try_end_0
    .catch Lcom/sonyericsson/album/video/player/PlaylistOpenException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 364
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlaylistOpenException;->getErrorMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 365
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 366
    iget-object v2, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mContext:Landroid/content/Context;

    sget v3, Lcom/sonyericsson/album/video/R$string;->album_dialog_title_error_play_video_txt:I

    .line 367
    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 366
    const-string v3, "error_title"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    const-string v2, "error_message"

    .line 370
    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/PlaylistOpenException;->getErrorMessage()Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    invoke-direct {p0, v1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendErrorMessage(Landroid/os/Bundle;)V

    goto :goto_0

    .line 373
    :cond_5
    invoke-direct {p0, v4}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendErrorMessage(Landroid/os/Bundle;)V

    goto :goto_0

    .line 503
    :cond_6
    iget-object v0, p0, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->mSubtitleHandler:Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/sonyericsson/album/video/player/subtitle/SubtitleHandler;->isPrepared()Z

    move-result v0

    if-nez v0, :cond_7

    .line 504
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-direct {p0, v0}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->setProgressRefreshInterval(I)V

    .line 582
    :cond_7
    :goto_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xc
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x12
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onVideoMetadataUpdated(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V
    .locals 0

    .line 943
    invoke-direct {p0, p1}, Lcom/sonyericsson/album/video/player/controller/MediaPlayerHandler;->sendUpdatedMetadata(Lcom/sonyericsson/album/video/metadata/common/VideoMetadata;)V

    return-void
.end method
