package com.sonyericsson.album.video.player.controller;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.text.TextUtils;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.DrmChecker;
import com.sonyericsson.album.video.common.IntentHelper;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.PathUtils;
import com.sonyericsson.album.video.common.UserSetting;
import com.sonyericsson.album.video.common.Utils;
import com.sonyericsson.album.video.metadata.common.StreamMetadata;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.Capability;
import com.sonyericsson.album.video.player.IPlaylist;
import com.sonyericsson.album.video.player.PlaylistOpenException;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.PlaylistSeedParams;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener;
import com.sonyericsson.album.video.player.engine.MediaPlayerEngineImp;
import com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper;
import com.sonyericsson.album.video.player.engine.states.DataSource;
import com.sonyericsson.album.video.player.subtitle.ISubtitleAdapter;
import com.sonyericsson.album.video.player.subtitle.SubtitleHandler;
import com.sonyericsson.album.video.player.subtitle.TimedTextSubtitleAdapter;
import com.sonyericsson.mediaproxy.player.IPlayer;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;

/* JADX INFO: loaded from: classes.dex */
public class MediaPlayerHandler extends Handler implements VideoMetadataMonitor.OnVideoMetadataUpdatedListener {
    public static final String BUNDLE_AUDIO_SESSION_ID = "audio_session_id";
    public static final String BUNDLE_DURATION = "duration";
    public static final String BUNDLE_HAS_CLOSED_CAPTION = "has_closed_caption";
    public static final String BUNDLE_STREAM_META_DATA = "stream_meta_data";
    public static final String BUNDLE_VIDEO_META_DATA = "video_meta_data";
    private static final int INVALID_AUDIO_SESSION_ID = 0;
    public static final String MIMETYPE_VIDEO = "video/";
    public static final int MSG_ACTION_CLOSED_CAPTION_DISPLAY = 18;
    public static final int MSG_ACTION_CLOSED_CAPTION_ENABLE = 17;
    public static final int MSG_ACTION_FASTFORWARD = 7;
    public static final int MSG_ACTION_FLASH_FORWARD = 26;
    public static final int MSG_ACTION_FLASH_REWIND = 27;
    public static final int MSG_ACTION_NEXT_TRACK = 20;
    public static final int MSG_ACTION_PAUSE = 3;
    public static final int MSG_ACTION_PLAY = 2;
    public static final int MSG_ACTION_PREV_TRACK = 21;
    public static final int MSG_ACTION_REWIND = 8;
    public static final int MSG_ACTION_SEEK_TO = 4;
    public static final int MSG_ACTION_SELECT_STREAM_INDEX = 13;
    public static final int MSG_ACTION_SET_MUTE = 22;
    public static final int MSG_ACTION_SET_PLAYLIST_POSITION = 24;
    public static final int MSG_ACTION_SET_SUBTITLE_DISPLAY = 12;
    public static final int MSG_ACTION_SET_SUBTITLE_VISIBILITY = 29;
    public static final int MSG_ACTION_SET_VIDEO_DISPLAY = 19;
    public static final int MSG_ACTION_SET_VIDEO_SCALING_MODE = 23;
    public static final int MSG_ACTION_START_SEEK = 14;
    public static final int MSG_ACTION_STOPWINDING = 9;
    public static final int MSG_ACTION_STOP_AND_SHOW_ERROR = 5;
    public static final int MSG_ACTION_STOP_SEEK = 15;
    public static final int MSG_BUFFERING = 104;
    public static final int MSG_CREATE_MEDIA_PLAYER = 1;
    public static final int MSG_DURATION_CHANGED = 18;
    public static final int MSG_FASTFORWARDING = 119;
    public static final int MSG_FLASH_COMPLETED = 124;
    public static final int MSG_GET_CURRENT_POSITION = 25;
    public static final int MSG_GET_CURRENT_POSITION_COMPLETED = 122;
    public static final int MSG_LOADING_VIDEO = 106;
    public static final int MSG_MEDIA_INFO = 121;
    public static final int MSG_MEDIA_PLAYBACK_CONTROL_ACTION = 28;
    public static final int MSG_METADATA_UPDATE = 118;
    public static final int MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION = 125;
    public static final int MSG_PLAYABLE_RANGE_UPDATED = 111;
    public static final int MSG_PLAYBACK_ERROR = 100;
    public static final int MSG_PLAYBACK_FINISHED = 109;
    public static final int MSG_PLAYBACK_PAUSED = 103;
    public static final int MSG_PLAYBACK_STARTED = 102;
    public static final int MSG_PROGRESS_UPDATED = 105;
    public static final int MSG_READY_TO_PLAY = 101;
    public static final int MSG_RELEASED = 110;
    public static final int MSG_REQUEST_STREAMMETADATA = 16;
    public static final int MSG_REQUEST_STREAMMETADATA_COMPLETED = 112;
    public static final int MSG_REWINDING = 120;
    public static final int MSG_SET_PROGRESS_REFRESH_INTERVAL = 113;
    public static final int MSG_SHUTDOWN_MEDIA_PLAYER_HANDLER = 6;
    public static final int MSG_START_WINDING = 116;
    public static final int MSG_STOP_SEEK = 123;
    public static final int MSG_STOP_WINDING = 117;
    public static final int MSG_TRACK_CHANGED = 115;
    public static final int MSG_TRACK_CHANGE_STARTED = 114;
    public static final int MSG_VIDEO_SIZE_CHANGED = 107;
    private int mAudioSessionId;
    private final Capability mCapability;
    private final Context mContext;
    private int mCurrentState;
    private boolean mHasTimedTextData;
    private final Intent mIntent;
    private final boolean mIsPauseBeforeSeek;
    private final boolean mIsRemotePlayback;
    private boolean mIsTrackChanging;
    private int mLastSeekPos;
    private final IMediaPlayerEngineListener mListener;
    private final MainThreadHandlerWrapper mMainThreadHandlerWrapper;
    private IMediaPlayerEngine mMediaPlayerEngine;
    private Intent mNowPlayingIntent;
    private volatile PlaylistSeed mOneContentPlaylistSeed;
    private final IPlaylist mPlaylist;
    private final PlaylistSeed mPlaylistSeed;
    private final PositionMonitor mPositionMonitor;
    private int mScalingMode;
    private SetDisplaySafeCaller mSetDisplaySafeCaller;
    private boolean mSoundSettingExists;
    private SubtitleHandler mSubtitleHandler;
    private SurfaceHolder mSubtitleSurfaceHolder;
    private final TrackSelectionManager.SubtitleTrackChangeListener mSubtitleTrackChangeListener;
    private boolean mSubtitleVisibility;
    private TrackSelectionManager mTrackSelectionManager;
    private TimedTextSubtitleAdapter mTtsAdapter;
    private final VideoConfig mVideoConfig;
    private VideoMetadataMonitor mVideoMetadataMonitor;

    private static boolean isValidAudioSessionId(int i) {
        return i != 0;
    }

    public static class Builder {
        private final Capability mCapability;
        private final Context mContext;
        private final Intent mIntent;
        private boolean mIsPauseBeforeSeek = true;
        private boolean mIsRemotePlayback;
        private final Looper mLooper;
        private final Handler mMainThreadHandler;
        private final PlaylistSeed mSeed;
        private final SetDisplaySafeCaller mSetDisplaySafeCaller;
        private final VideoConfig mVideoConfig;

        public Builder(Context context, SetDisplaySafeCaller setDisplaySafeCaller, VideoConfig videoConfig, Looper looper, Handler handler, PlaylistSeed playlistSeed, Capability capability, Intent intent) {
            if (context == null || videoConfig == null || looper == null || handler == null || capability == null || intent == null) {
                throw new IllegalArgumentException("No values can be null.");
            }
            this.mContext = context;
            this.mSetDisplaySafeCaller = setDisplaySafeCaller;
            this.mVideoConfig = videoConfig;
            this.mLooper = looper;
            this.mMainThreadHandler = handler;
            this.mSeed = playlistSeed;
            this.mCapability = capability;
            this.mIntent = intent;
        }

        public Builder setIsRemotePlayback(boolean z) {
            this.mIsRemotePlayback = z;
            return this;
        }

        public Builder setIsPauseBeforeSeek(boolean z) {
            this.mIsPauseBeforeSeek = z;
            return this;
        }

        public MediaPlayerHandler build() {
            return new MediaPlayerHandler(this);
        }
    }

    protected MediaPlayerHandler(Builder builder) {
        super(builder.mLooper);
        this.mAudioSessionId = 0;
        this.mScalingMode = -1;
        this.mListener = new EngineListener();
        this.mLastSeekPos = -1;
        this.mSubtitleVisibility = true;
        this.mSubtitleTrackChangeListener = new TrackSelectionManager.SubtitleTrackChangeListener() { // from class: com.sonyericsson.album.video.player.controller.MediaPlayerHandler.1
            @Override // com.sonyericsson.album.video.player.controller.TrackSelectionManager.SubtitleTrackChangeListener
            public void onSubtitleChange() {
                if (MediaPlayerHandler.this.mSubtitleHandler != null) {
                    MediaPlayerHandler.this.mSubtitleHandler.clear();
                }
            }

            @Override // com.sonyericsson.album.video.player.controller.TrackSelectionManager.SubtitleTrackChangeListener
            public void onSubtitleForceDisplayChange() {
                if (MediaPlayerHandler.this.mSubtitleHandler != null) {
                    MediaPlayerHandler.this.mSubtitleHandler.clearCurrentData();
                }
            }
        };
        Context context = builder.mContext;
        this.mContext = context;
        this.mSetDisplaySafeCaller = builder.mSetDisplaySafeCaller;
        this.mPlaylistSeed = builder.mSeed;
        this.mPlaylist = builder.mSeed.createPlaylist(context);
        this.mCapability = builder.mCapability;
        this.mIntent = builder.mIntent;
        VideoConfig videoConfig = builder.mVideoConfig;
        this.mVideoConfig = videoConfig;
        this.mMainThreadHandlerWrapper = new MainThreadHandlerWrapper(builder.mMainThreadHandler);
        this.mIsRemotePlayback = builder.mIsRemotePlayback;
        this.mIsPauseBeforeSeek = builder.mIsPauseBeforeSeek;
        this.mPositionMonitor = new PositionMonitor(videoConfig);
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) {
        VideoMetadataMonitor videoMetadataMonitor;
        TrackSelectionManager trackSelectionManager;
        int i = message.what;
        if (i != 113) {
            boolean z = false;
            switch (i) {
                case 1:
                    try {
                        this.mPlaylist.open();
                        if (this.mPlaylist.isOpened()) {
                            createMediaPlayerEngine(this.mPlaylist.getContentUri());
                        } else {
                            sendErrorMessage(null);
                        }
                    } catch (PlaylistOpenException e) {
                        if (e.getErrorMessage() != null) {
                            Bundle bundle = new Bundle();
                            bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_TITLE, this.mContext.getString(C0686R.string.album_dialog_title_error_play_video_txt));
                            bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, e.getErrorMessage());
                            sendErrorMessage(bundle);
                        } else {
                            sendErrorMessage(null);
                        }
                    }
                    break;
                case 2:
                    if (this.mMediaPlayerEngine != null) {
                        play();
                    }
                    break;
                case 3:
                    if (this.mMediaPlayerEngine != null) {
                        pause();
                    }
                    break;
                case 4:
                    if (this.mMediaPlayerEngine != null && (videoMetadataMonitor = this.mVideoMetadataMonitor) != null && videoMetadataMonitor.getVideoMetadata() != null) {
                        this.mMainThreadHandlerWrapper.removeMessages(105);
                        seekTo(message.arg1);
                    }
                    break;
                case 5:
                    if (this.mMediaPlayerEngine != null) {
                        stop();
                        this.mMediaPlayerEngine.setError(message.arg1, message.arg2, message.getData());
                    }
                    sendErrorMessage(message.getData());
                    break;
                case 6:
                    removeCallbacksAndMessages(null);
                    releaseMediaPlayerEngine();
                    this.mPlaylist.close();
                    this.mSetDisplaySafeCaller = null;
                    this.mSubtitleSurfaceHolder = null;
                    break;
                case 7:
                    if (this.mMediaPlayerEngine != null) {
                        Object[] objArr = (Object[]) message.obj;
                        fastforward(((Float) objArr[0]).floatValue(), ((Boolean) objArr[1]).booleanValue(), ((Boolean) objArr[2]).booleanValue());
                    }
                    break;
                case 8:
                    if (this.mMediaPlayerEngine != null) {
                        Object[] objArr2 = (Object[]) message.obj;
                        rewind(((Float) objArr2[0]).floatValue(), ((Boolean) objArr2[1]).booleanValue(), ((Boolean) objArr2[2]).booleanValue());
                    }
                    break;
                case 9:
                    if (this.mMediaPlayerEngine != null) {
                        this.mMainThreadHandlerWrapper.sendEmptyMessage(117);
                        this.mMediaPlayerEngine.stopwinding();
                    }
                    break;
                default:
                    switch (i) {
                        case 12:
                            if (this.mMediaPlayerEngine != null && (trackSelectionManager = this.mTrackSelectionManager) != null && trackSelectionManager.isTrackExist(IPlayer.StreamType.Subtitle)) {
                                SurfaceHolder surfaceHolder = (SurfaceHolder) message.obj;
                                this.mSubtitleSurfaceHolder = surfaceHolder;
                                if (getSubtitleAdapter(this.mPlaylist.getContentUri()) != null) {
                                    prepareSubtitleHandler();
                                } else {
                                    this.mMediaPlayerEngine.setSubtitleDisplay(surfaceHolder);
                                }
                            }
                            break;
                        case 13:
                            if (this.mMediaPlayerEngine != null) {
                                IPlayer.StreamType streamType = (IPlayer.StreamType) message.obj;
                                int i2 = message.arg1;
                                this.mTrackSelectionManager.storeTrack(streamType, i2);
                                this.mTrackSelectionManager.selectTrack(streamType, i2);
                                prepareSubtitleHandler();
                            }
                            break;
                        case 14:
                            this.mLastSeekPos = -1;
                            IMediaPlayerEngine iMediaPlayerEngine = this.mMediaPlayerEngine;
                            if (iMediaPlayerEngine != null) {
                                iMediaPlayerEngine.startSeek();
                                this.mSubtitleHandler.onSeekStarted();
                            }
                            break;
                        case 15:
                            if (this.mMediaPlayerEngine != null) {
                                stopSeek();
                                int i3 = this.mLastSeekPos;
                                if (i3 > -1) {
                                    this.mMainThreadHandlerWrapper.sendMessageWithArgs(MSG_STOP_SEEK, i3, 0);
                                } else {
                                    Logger.m70w("The last seeked position is invalid.");
                                }
                            }
                            break;
                        case 16:
                            if (this.mMediaPlayerEngine != null) {
                                StreamMetadata streamMetadataCreateStreamMetadata = createStreamMetadata();
                                Bundle bundle2 = new Bundle();
                                bundle2.putParcelable(BUNDLE_STREAM_META_DATA, streamMetadataCreateStreamMetadata);
                                this.mMainThreadHandlerWrapper.sendMessageWithBundle(112, bundle2);
                            }
                            break;
                        default:
                            switch (i) {
                                case 18:
                                    prepareSubtitleHandler();
                                    break;
                                case 19:
                                    SetDisplaySafeCaller setDisplaySafeCaller = (SetDisplaySafeCaller) message.obj;
                                    this.mSetDisplaySafeCaller = setDisplaySafeCaller;
                                    setDisplay(setDisplaySafeCaller);
                                    break;
                                case 20:
                                    if (this.mMediaPlayerEngine != null) {
                                        forceChangeTrackToNext();
                                    }
                                    break;
                                case 21:
                                    if (this.mMediaPlayerEngine != null) {
                                        forceChangeTrackToPrev();
                                    }
                                    break;
                                case 22:
                                    boolean zBooleanValue = ((Boolean) message.obj).booleanValue();
                                    IMediaPlayerEngine iMediaPlayerEngine2 = this.mMediaPlayerEngine;
                                    if (iMediaPlayerEngine2 != null) {
                                        iMediaPlayerEngine2.setMute(zBooleanValue);
                                    }
                                    break;
                                case 23:
                                    this.mScalingMode = message.arg1;
                                    IMediaPlayerEngine iMediaPlayerEngine3 = this.mMediaPlayerEngine;
                                    if (iMediaPlayerEngine3 != null) {
                                        iMediaPlayerEngine3.setVideoScalingMode(message.arg1);
                                    }
                                    break;
                                case 24:
                                    if (this.mMediaPlayerEngine != null) {
                                        setPlaylistPosition(message.arg1, (SetDisplaySafeCaller) message.obj);
                                    }
                                    break;
                                case 25:
                                    IMediaPlayerEngine iMediaPlayerEngine4 = this.mMediaPlayerEngine;
                                    if (iMediaPlayerEngine4 != null) {
                                        this.mMainThreadHandlerWrapper.sendMessageWithArgs(MSG_GET_CURRENT_POSITION_COMPLETED, iMediaPlayerEngine4.getCurrentPosition(), -1);
                                    }
                                    break;
                                case 26:
                                    this.mMainThreadHandlerWrapper.sendMessageWithArgs(MSG_FLASH_COMPLETED, flashForward(message.arg1), 1);
                                    break;
                                case 27:
                                    this.mMainThreadHandlerWrapper.sendMessageWithArgs(MSG_FLASH_COMPLETED, flashRewind(message.arg1), -1);
                                    break;
                                case 28:
                                    this.mMainThreadHandlerWrapper.sendMessageWithArgs(MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION, message.arg1, -1);
                                    break;
                                case 29:
                                    boolean zBooleanValue2 = ((Boolean) message.obj).booleanValue();
                                    this.mSubtitleVisibility = zBooleanValue2;
                                    if (zBooleanValue2 && this.mTrackSelectionManager.isSubtitleEnabled()) {
                                        z = true;
                                    }
                                    setSubtitleEnable(z);
                                    break;
                            }
                            break;
                    }
                    break;
            }
        } else {
            SubtitleHandler subtitleHandler = this.mSubtitleHandler;
            if (subtitleHandler != null && !subtitleHandler.isPrepared()) {
                setProgressRefreshInterval(message.arg1);
            }
        }
        super.handleMessage(message);
    }

    private class EngineListener extends MediaPlayerEngineListenerWrapper {
        private EngineListener() {
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onStateChanged(int i, Bundle bundle) {
            MediaPlayerHandler.this.mCurrentState = i;
            switch (i) {
                case 0:
                    MediaPlayerHandler.this.mVideoMetadataMonitor.getVideoMetadataAsync();
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(106);
                    MediaPlayerHandler.this.setDataSource();
                    break;
                case 1:
                    MediaPlayerHandler mediaPlayerHandler = MediaPlayerHandler.this;
                    mediaPlayerHandler.setDisplay(mediaPlayerHandler.mSetDisplaySafeCaller);
                    MediaPlayerHandler.this.mMediaPlayerEngine.setScreenOnWhilePlaying(MediaPlayerHandler.this.mVideoConfig.keepScreenOn());
                    MediaPlayerHandler.this.mMediaPlayerEngine.setAudioStreamType(3);
                    MediaPlayerHandler.this.mMediaPlayerEngine.setMute(MediaPlayerHandler.this.mVideoConfig.isMute());
                    MediaPlayerHandler.this.prepare();
                    break;
                case 2:
                    MediaPlayerHandler mediaPlayerHandler2 = MediaPlayerHandler.this;
                    mediaPlayerHandler2.mHasTimedTextData = mediaPlayerHandler2.hasTimedTextTrack(mediaPlayerHandler2.mPlaylist.getContentUri());
                    MediaPlayerHandler mediaPlayerHandler3 = MediaPlayerHandler.this;
                    mediaPlayerHandler3.setSubtitleEnable(mediaPlayerHandler3.mSubtitleVisibility && MediaPlayerHandler.this.mTrackSelectionManager.isSubtitleEnabled());
                    VideoMetadata videoMetadata = MediaPlayerHandler.this.mVideoMetadataMonitor.getVideoMetadata(true);
                    if (videoMetadata != null) {
                        videoMetadata.setIsDrmContent(MediaPlayerHandler.this.isDrmContent());
                        if (videoMetadata.getWidth() != MediaPlayerHandler.this.mMediaPlayerEngine.getVideoWidth() || videoMetadata.getHeight() != MediaPlayerHandler.this.mMediaPlayerEngine.getVideoHeight()) {
                            videoMetadata.setWidth(MediaPlayerHandler.this.mMediaPlayerEngine.getVideoWidth());
                            videoMetadata.setHeight(MediaPlayerHandler.this.mMediaPlayerEngine.getVideoHeight());
                        }
                        videoMetadata.setTrackNumber(MediaPlayerHandler.this.mPlaylist.getPosition());
                        videoMetadata.setNumOfAllTracks(MediaPlayerHandler.this.mPlaylist.getCount());
                        if (TextUtils.isEmpty(videoMetadata.getTitle()) && !TextUtils.isEmpty(MediaPlayerHandler.this.mPlaylist.getTitle())) {
                            videoMetadata.setTitle(MediaPlayerHandler.this.mPlaylist.getTitle());
                        }
                    }
                    MediaPlayerHandler.this.readyToPlay(videoMetadata, MediaPlayerHandler.this.createStreamMetadata());
                    break;
                case 3:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(102);
                    break;
                case 4:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(103);
                    break;
                case 5:
                    MediaPlayerHandler.this.onPlaybackCompleted(bundle != null ? bundle.getBoolean(IMediaPlayerEngine.KEY_BUNDLE_REPEAT_PLAYABLE, true) : true);
                    break;
                case 7:
                    MediaPlayerHandler mediaPlayerHandler4 = MediaPlayerHandler.this;
                    mediaPlayerHandler4.sendErrorMessage(mediaPlayerHandler4.mMediaPlayerEngine.getStateBundle());
                    break;
                case 8:
                    if (!MediaPlayerHandler.this.mIsTrackChanging) {
                        MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(110);
                    }
                    break;
                case 9:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(104);
                    break;
                case 10:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(104);
                    break;
                case 11:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(104);
                    break;
                case 12:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(119);
                    break;
                case 13:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(120);
                    break;
                case 19:
                    MediaPlayerHandler.this.sendErrorMessage(null);
                    break;
                case 20:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(103);
                    break;
                case 21:
                    MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendEmptyMessage(104);
                    break;
            }
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onVideoSizeChanged(int i, int i2) {
            MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendMessageWithArgs(107, i, i2);
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onDurationChanged(int i) {
            MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendMessageWithArgs(18, i, -1);
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onPositionChanged(int i) {
            MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendMessageWithArgs(105, i, -1);
            if (MediaPlayerHandler.this.mSubtitleHandler == null || !MediaPlayerHandler.this.mSubtitleHandler.isPrepared()) {
                return;
            }
            if (i < 0) {
                Logger.m66e("position is negative. state = " + MediaPlayerHandler.this.getCurrentState());
            } else {
                MediaPlayerHandler.this.mSubtitleHandler.render(i);
            }
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onPlayableRangeUpdated(int i) {
            MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendMessageWithArgs(111, i, -1);
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onInfo(int i, int i2) {
            MediaPlayerHandler.this.mMainThreadHandlerWrapper.sendMessageWithArgs(MediaPlayerHandler.MSG_MEDIA_INFO, i, i2);
        }
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.player.controller.MediaPlayerHandler$2 */
    static /* synthetic */ class C07762 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$player$Capability$ForcePlayMode */
        static final /* synthetic */ int[] f117xc549fe27;

        static {
            int[] iArr = new int[Capability.ForcePlayMode.values().length];
            f117xc549fe27 = iArr;
            try {
                iArr[Capability.ForcePlayMode.PLAY_MODE_ONE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f117xc549fe27[Capability.ForcePlayMode.PLAY_MODE_ONE_REPEAT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f117xc549fe27[Capability.ForcePlayMode.USER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    private UserSetting.PlayMode getPlayMode() {
        int i = C07762.f117xc549fe27[this.mCapability.getForcePlayMode().ordinal()];
        if (i == 1) {
            return UserSetting.PlayMode.PLAY_MODE_ONE;
        }
        if (i == 2) {
            return UserSetting.PlayMode.PLAY_MODE_ONE_REPEAT;
        }
        return UserSetting.getInstance(this.mContext).getPlayMode();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void onPlaybackCompleted(boolean z) {
        changeTrackToNext(z ? getPlayMode() : UserSetting.PlayMode.PLAY_MODE_ONE, true);
    }

    private void setPlaylistPosition(int i, SetDisplaySafeCaller setDisplaySafeCaller) {
        this.mSetDisplaySafeCaller = setDisplaySafeCaller;
        boolean zIsPlaying = isPlaying();
        if (this.mPlaylist.getPosition() != i) {
            this.mPlaylist.setPosition(i);
            doTrackChange();
        }
        seekAndSetPlayStatus(0, zIsPlaying);
    }

    private void forceChangeTrackToNext() {
        changeTrackToNext(UserSetting.PlayMode.PLAY_MODE_SEQUENTIAL_REPEAT, isPlaying());
    }

    private void changeTrackToNext(UserSetting.PlayMode playMode, boolean z) {
        int position = this.mPlaylist.getPosition();
        if (moveNextTrack(playMode)) {
            if (position != this.mPlaylist.getPosition()) {
                doTrackChange();
            }
            seekAndSetPlayStatus(0, z);
            return;
        }
        this.mMainThreadHandlerWrapper.sendEmptyMessage(109);
    }

    private void forceChangeTrackToPrev() {
        boolean zIsPlaying = isPlaying();
        if (movePrevTrackTrack()) {
            doTrackChange();
        }
        seekAndSetPlayStatus(0, zIsPlaying);
    }

    private void seekAndSetPlayStatus(int i, boolean z) {
        seekTo(i);
        if (z) {
            play();
        } else {
            pause();
        }
    }

    public int getCurrentState() {
        return this.mCurrentState;
    }

    public Intent getNowPlayingIntent() {
        Intent intent = this.mNowPlayingIntent;
        if (intent == null) {
            return null;
        }
        return new Intent(intent);
    }

    private boolean isPlaying() {
        return this.mCurrentState == 3;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void readyToPlay(VideoMetadata videoMetadata, StreamMetadata streamMetadata) {
        if (videoMetadata == null || streamMetadata == null) {
            throw new IllegalArgumentException("Input should not be null!");
        }
        setNowPlayingIntent(videoMetadata);
        this.mOneContentPlaylistSeed = this.mPlaylist.getOneContentPlaylistSeed();
        Bundle bundle = new Bundle();
        bundle.putParcelable(BUNDLE_VIDEO_META_DATA, videoMetadata);
        bundle.putInt(BUNDLE_AUDIO_SESSION_ID, this.mMediaPlayerEngine.getAudioSessionId());
        bundle.putInt(BUNDLE_DURATION, this.mPositionMonitor.getDuration());
        this.mMainThreadHandlerWrapper.sendMessageWithBundle(101, bundle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setDataSource() {
        Uri contentUri = this.mPlaylist.getContentUri();
        if (this.mIsRemotePlayback && this.mPlaylist.getContentUri() != null) {
            contentUri = this.mPlaylist.getContentUri();
        }
        this.mMediaPlayerEngine.setDataSource(new DataSource.Builder(this.mContext, contentUri).setDuration(this.mPlaylist.getDuration()).setMimeType(this.mPlaylist.getMimeType()).build());
    }

    @Override // com.sonyericsson.album.video.player.controller.VideoMetadataMonitor.OnVideoMetadataUpdatedListener
    public void onVideoMetadataUpdated(VideoMetadata videoMetadata) {
        sendUpdatedMetadata(videoMetadata);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StreamMetadata createStreamMetadata() {
        StreamMetadata.Builder builder = new StreamMetadata.Builder(false, false, this.mHasTimedTextData);
        this.mTrackSelectionManager.getSelectedTrack(builder);
        return builder.build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean hasTimedTextTrack(Uri uri) {
        if (PathUtils.hasExtraFile(this.mContext, uri, Constants.EXTENSION_SRT)) {
            return true;
        }
        if (this.mMediaPlayerEngine != null) {
            for (TrackInfo trackInfo : this.mTrackSelectionManager.getTrackInfo()) {
                if (trackInfo.getTrackType() == 3) {
                    return true;
                }
            }
        }
        return false;
    }

    private void createMediaPlayerEngine(Uri uri) {
        Uri uriChangeUriExtension;
        VideoMetadataMonitor videoMetadataMonitor = new VideoMetadataMonitor(this.mContext, this.mPlaylist);
        this.mVideoMetadataMonitor = videoMetadataMonitor;
        videoMetadataMonitor.setOnVideoMetadataUpdatedListener(this);
        this.mHasTimedTextData = PathUtils.hasExtraFile(this.mContext, uri, Constants.EXTENSION_SRT);
        MediaPlayerEngineImp.Builder builder = new MediaPlayerEngineImp.Builder(this.mContext, uri, this.mVideoConfig);
        builder.setIsRemotePlayback(this.mIsRemotePlayback);
        builder.setIsPauseBeforeSeek(this.mIsPauseBeforeSeek);
        this.mTtsAdapter = new TimedTextSubtitleAdapter(this.mContext);
        builder.setTimedTextParam((!PathUtils.hasExtraFile(this.mContext, uri, Constants.EXTENSION_SRT) || (uriChangeUriExtension = PathUtils.changeUriExtension(this.mContext, uri, Constants.EXTENSION_SRT)) == null) ? null : SrtCacheManager.getSrtPath(this.mContext, uriChangeUriExtension), this.mTtsAdapter);
        IMediaPlayerEngine iMediaPlayerEngineBuild = builder.build();
        synchronized (this) {
            this.mMediaPlayerEngine = iMediaPlayerEngineBuild;
        }
        this.mTrackSelectionManager = TrackSelectionManager.create(this.mContext, iMediaPlayerEngineBuild, uri, this.mPositionMonitor, this.mSubtitleTrackChangeListener);
        this.mMediaPlayerEngine.setFinishOnCompletion(this.mVideoConfig.shouldFinishOnCompletion());
        this.mSubtitleHandler = new SubtitleHandler(this.mContext);
        this.mPositionMonitor.startMonitoring(this.mMediaPlayerEngine);
        this.mMediaPlayerEngine.addListener(this.mListener, true);
        this.mSoundSettingExists = IntentHelper.ExternalApp.AUDIO_EFFECT_CONTROL_PANEL.isAvailable(this.mContext);
        this.mAudioSessionId = this.mMediaPlayerEngine.getAudioSessionId();
        if (this.mVideoConfig.isEnableSoundEnhance() && this.mSoundSettingExists && isValidAudioSessionId(this.mAudioSessionId)) {
            Utils.enableSoundEnhancement(this.mContext, this.mAudioSessionId, true);
        }
        int i = this.mScalingMode;
        if (i != -1) {
            this.mMediaPlayerEngine.setVideoScalingMode(i);
        }
    }

    private void releaseMediaPlayerEngine() {
        if (this.mVideoConfig.isEnableSoundEnhance() && this.mSoundSettingExists && isValidAudioSessionId(this.mAudioSessionId)) {
            Utils.enableSoundEnhancement(this.mContext, this.mAudioSessionId, false);
            this.mAudioSessionId = 0;
        }
        if (this.mMediaPlayerEngine != null) {
            synchronized (this) {
                release();
            }
        }
        SubtitleHandler subtitleHandler = this.mSubtitleHandler;
        if (subtitleHandler != null) {
            subtitleHandler.release();
            this.mSubtitleHandler = null;
        }
        VideoMetadataMonitor videoMetadataMonitor = this.mVideoMetadataMonitor;
        if (videoMetadataMonitor != null) {
            videoMetadataMonitor.shutdown();
            this.mVideoMetadataMonitor = null;
        }
        this.mSubtitleVisibility = true;
    }

    private void doTrackChange() {
        this.mIsTrackChanging = true;
        this.mMainThreadHandlerWrapper.sendEmptyMessage(114);
        releaseMediaPlayerEngine();
        createMediaPlayerEngine(this.mPlaylist.getContentUri());
        Bundle bundle = new Bundle();
        bundle.putParcelable(BUNDLE_VIDEO_META_DATA, this.mVideoMetadataMonitor.getVideoMetadata());
        this.mMainThreadHandlerWrapper.sendMessageWithBundle(115, bundle);
        this.mIsTrackChanging = false;
    }

    private void setNowPlayingIntent(VideoMetadata videoMetadata) {
        if (this.mPlaylist.getCount() <= 1) {
            Intent intent = new Intent(this.mIntent);
            intent.putExtra(Constants.PLAYLIST_SEED, this.mPlaylistSeed);
            intent.putExtra(Constants.CAPABILITY_PREFS, this.mCapability);
            this.mNowPlayingIntent = intent;
            return;
        }
        PlaylistSeed playlistSeedCopy = this.mPlaylistSeed.copy();
        Uri contentUri = this.mPlaylist.getContentUri();
        String displayName = this.mPlaylist.getDisplayName();
        int position = this.mPlaylist.getPosition();
        String title = this.mPlaylist.getTitle();
        PlaylistSeedParams params = playlistSeedCopy.getParams();
        params.updateStartPosition(position, videoMetadata.getDatabaseId(), displayName);
        String mimeType = videoMetadata.getMimeType();
        if (TextUtils.isEmpty(mimeType)) {
            mimeType = params.getMimeType();
        }
        Intent intent2 = new Intent(this.mIntent);
        intent2.setDataAndType(contentUri, mimeType);
        intent2.putExtra(Constants.PLAYLIST_SEED, playlistSeedCopy);
        intent2.putExtra(Constants.CAPABILITY_PREFS, this.mCapability);
        intent2.putExtra(Constants.Intent.KEY_TITLE, title);
        this.mNowPlayingIntent = intent2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendErrorMessage(Bundle bundle) {
        if (bundle == null) {
            bundle = new Bundle();
            bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, this.mContext.getString(C0686R.string.video_playback_error_generic_failure_txt));
        }
        this.mMainThreadHandlerWrapper.sendErrorMessage(100, bundle);
    }

    private TrackInfo getSelectedSubtitleTrackInfo() {
        TrackInfo[] trackInfo;
        int trackInfoIndex;
        int selectedTrackIndex = this.mTrackSelectionManager.getSelectedTrackIndex(IPlayer.StreamType.Subtitle);
        if (selectedTrackIndex == -1 || (trackInfoIndex = TrackSelectionManager.getTrackInfoIndex((trackInfo = this.mTrackSelectionManager.getTrackInfo()), IPlayer.StreamType.Subtitle, selectedTrackIndex)) == -1) {
            return null;
        }
        return trackInfo[trackInfoIndex];
    }

    private ISubtitleAdapter getSubtitleAdapter(Uri uri) {
        TrackInfo selectedSubtitleTrackInfo = getSelectedSubtitleTrackInfo();
        if (selectedSubtitleTrackInfo != null && selectedSubtitleTrackInfo.getTrackType() == 3) {
            return this.mTtsAdapter;
        }
        return null;
    }

    private void prepareSubtitleHandler() {
        if (this.mSubtitleHandler == null) {
            return;
        }
        if (this.mTrackSelectionManager.isSubtitleEnabled()) {
            ISubtitleAdapter subtitleAdapter = getSubtitleAdapter(this.mPlaylist.getContentUri());
            SurfaceHolder surfaceHolder = this.mSubtitleSurfaceHolder;
            if (surfaceHolder != null && subtitleAdapter != null) {
                this.mSubtitleHandler.prepare(surfaceHolder, this.mSubtitleVisibility, subtitleAdapter);
                setProgressRefreshInterval(100);
                return;
            }
        }
        this.mSubtitleHandler.clear();
        this.mSubtitleHandler.release();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void prepare() {
        this.mTrackSelectionManager.prepareMediaPlayerEngine();
    }

    private void release() {
        setDisplay(null);
        this.mMediaPlayerEngine.release();
        this.mMediaPlayerEngine = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isDrmContent() {
        try {
            return DrmChecker.isDrmContent(this.mContext, this.mPlaylist.getContentUri());
        } catch (IllegalArgumentException e) {
            Logger.m70w("Utils.isDrmContent() is failed by IllegalArgumentException! " + e.getMessage());
            return false;
        }
    }

    private void play() {
        this.mMediaPlayerEngine.play();
    }

    private void fastforward(float f, boolean z, boolean z2) {
        this.mMainThreadHandlerWrapper.sendMessageWithObject(116, new Object[]{Float.valueOf(f), true});
        this.mMediaPlayerEngine.fastforward(f, z, z2);
    }

    private void rewind(float f, boolean z, boolean z2) {
        this.mMainThreadHandlerWrapper.sendMessageWithObject(116, new Object[]{Float.valueOf(f), false});
        this.mMediaPlayerEngine.rewind(f, z, z2);
    }

    private void stopSeek() {
        this.mMediaPlayerEngine.stopSeek();
        this.mSubtitleHandler.onSeekStopped();
    }

    private void pause() {
        this.mMediaPlayerEngine.pause();
    }

    private void reset() {
        this.mMediaPlayerEngine.reset();
    }

    private void stop() {
        this.mMediaPlayerEngine.stop();
    }

    private void seekTo(int i) {
        this.mLastSeekPos = i;
        this.mMediaPlayerEngine.seekTo(i);
        this.mSubtitleHandler.clear(i);
    }

    private void setProgressRefreshInterval(int i) {
        IMediaPlayerEngine iMediaPlayerEngine = this.mMediaPlayerEngine;
        if (iMediaPlayerEngine != null) {
            iMediaPlayerEngine.setProgressRefreshInterval(i);
        }
    }

    private int flashForward(int i) {
        int currentPosition;
        int duration;
        IMediaPlayerEngine iMediaPlayerEngine = this.mMediaPlayerEngine;
        if (iMediaPlayerEngine == null || (currentPosition = iMediaPlayerEngine.getCurrentPosition()) >= (duration = this.mMediaPlayerEngine.getDuration())) {
            return -1;
        }
        int i2 = currentPosition + i;
        if (i2 <= duration) {
            duration = i2;
        }
        this.mMediaPlayerEngine.flash(duration);
        return i;
    }

    private int flashRewind(int i) {
        int currentPosition;
        IMediaPlayerEngine iMediaPlayerEngine = this.mMediaPlayerEngine;
        if (iMediaPlayerEngine == null || (currentPosition = iMediaPlayerEngine.getCurrentPosition()) <= 0) {
            return -1;
        }
        int i2 = currentPosition - i;
        if (i2 < 0) {
            i2 = 0;
        }
        this.mMediaPlayerEngine.flash(i2);
        return i;
    }

    private void sendUpdatedMetadata(VideoMetadata videoMetadata) {
        Bundle bundle = new Bundle();
        bundle.putParcelable(BUNDLE_VIDEO_META_DATA, videoMetadata);
        this.mMainThreadHandlerWrapper.sendMessageWithBundle(118, bundle);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setDisplay(SetDisplaySafeCaller setDisplaySafeCaller) {
        IMediaPlayerEngine iMediaPlayerEngine = this.mMediaPlayerEngine;
        if (iMediaPlayerEngine == null) {
            return;
        }
        if (setDisplaySafeCaller != null) {
            setSurfaceFrameRate();
            setDisplaySafeCaller.setDisplay(this.mMediaPlayerEngine);
        } else {
            iMediaPlayerEngine.setDisplay(null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setSubtitleEnable(boolean z) {
        SubtitleHandler subtitleHandler = this.mSubtitleHandler;
        if (subtitleHandler == null || !subtitleHandler.isPrepared()) {
            return;
        }
        this.mSubtitleHandler.enable(z);
    }

    private boolean movePrevTrackTrack() {
        if (this.mPlaylist.prev()) {
            return true;
        }
        this.mPlaylist.setPosition(0);
        return false;
    }

    private boolean moveNextTrack(UserSetting.PlayMode playMode) {
        if (UserSetting.PlayMode.PLAY_MODE_ONE.equals(playMode)) {
            return false;
        }
        if (UserSetting.PlayMode.PLAY_MODE_ONE_REPEAT.equals(playMode)) {
            return true;
        }
        int count = this.mPlaylist.getCount();
        int position = this.mPlaylist.getPosition();
        if (UserSetting.PlayMode.PLAY_MODE_SEQUENTIAL.equals(playMode)) {
            int i = position + 1;
            if (i >= count) {
                return false;
            }
            this.mPlaylist.setPosition(i);
            return true;
        }
        if (!UserSetting.PlayMode.PLAY_MODE_SEQUENTIAL_REPEAT.equals(playMode)) {
            return false;
        }
        this.mPlaylist.setPosition((position + 1) % count);
        return true;
    }

    private void setSurfaceFrameRate() {
        VideoMetadataMonitor videoMetadataMonitor = this.mVideoMetadataMonitor;
        if (videoMetadataMonitor == null || videoMetadataMonitor.getVideoMetadata() == null) {
            return;
        }
        Float fCalculatePlayRefreshRate = MediaUtils.calculatePlayRefreshRate(this.mContext, this.mVideoMetadataMonitor.getVideoMetadata().getContentRecordSettingsItem(), this.mPlaylist.getContentUri());
        if (fCalculatePlayRefreshRate != null) {
            this.mSetDisplaySafeCaller.setFrameRate(fCalculatePlayRefreshRate.floatValue(), 1);
        }
    }
}
