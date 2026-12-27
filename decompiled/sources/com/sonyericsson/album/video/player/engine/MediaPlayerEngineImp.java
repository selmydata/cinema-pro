package com.sonyericsson.album.video.player.engine;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.VideoPerformanceReporter;
import com.sonyericsson.album.video.player.controller.VideoConfig;
import com.sonyericsson.album.video.player.engine.states.BufferingState;
import com.sonyericsson.album.video.player.engine.states.DataSource;
import com.sonyericsson.album.video.player.engine.states.ErrorState;
import com.sonyericsson.album.video.player.engine.states.FastForwardBufferingState;
import com.sonyericsson.album.video.player.engine.states.FastForwardingState;
import com.sonyericsson.album.video.player.engine.states.IEngineControl;
import com.sonyericsson.album.video.player.engine.states.IdleState;
import com.sonyericsson.album.video.player.engine.states.InitializationErrorState;
import com.sonyericsson.album.video.player.engine.states.InitializedState;
import com.sonyericsson.album.video.player.engine.states.PausedFastForwardingState;
import com.sonyericsson.album.video.player.engine.states.PausedRewindingState;
import com.sonyericsson.album.video.player.engine.states.PausedSeekingState;
import com.sonyericsson.album.video.player.engine.states.PausedState;
import com.sonyericsson.album.video.player.engine.states.PlaybackCompletedState;
import com.sonyericsson.album.video.player.engine.states.PlayingSeekingState;
import com.sonyericsson.album.video.player.engine.states.PlayingState;
import com.sonyericsson.album.video.player.engine.states.PreparedState;
import com.sonyericsson.album.video.player.engine.states.PreparingState;
import com.sonyericsson.album.video.player.engine.states.ReleasedState;
import com.sonyericsson.album.video.player.engine.states.ResetedBufferingState;
import com.sonyericsson.album.video.player.engine.states.ResetedPausedState;
import com.sonyericsson.album.video.player.engine.states.ResetedState;
import com.sonyericsson.album.video.player.engine.states.RewindBufferingState;
import com.sonyericsson.album.video.player.engine.states.RewindingState;
import com.sonyericsson.album.video.player.engine.states.State;
import com.sonyericsson.album.video.player.engine.states.StoppedState;
import com.sonyericsson.mediaproxy.player.IPlayer;
import com.sonyericsson.mediaproxy.player.SelectedTrack;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonyericsson.mediaproxy.player.common.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MediaPlayerEngineImp implements IMediaPlayerEngine, IEngineControl, IPlayer.OnErrorListener, IPlayer.OnCompletionListener, IPlayer.OnVideoSizeChangedListener, IPlayer.OnSeekCompleteListener, IPlayer.OnInfoListener, IPlayer.OnAutoStartedListener, IPlayer.OnAutoPausedListener, IPlayer.OnBufferingUpdateListener, IPlayer.OnDurationChangedListener {
    private static final int DEFAULT_PROGRESS_REFRESH_INTERVAL = 16;
    private static final int MSG_NOTIFY_POSITION_REPEAT = 0;
    private static final MediaPlayerMonitor sMediaPlayerMonitor = new MediaPlayerMonitor();
    private Context mContext;
    private int mDelayedSeekPos;
    private int mDuration;
    private boolean mIsAfterPrepareAsync;
    private boolean mIsBufferingStarted;
    private final boolean mIsPauseBeforeSeek;
    private final boolean mIsRemotePlayback;
    private boolean mIsSeeking;
    private DataSource mLastDataSource;
    private final List<IMediaPlayerEngineListener> mListeners;
    private long mLockId;
    private IPlayer mMediaPlayer;
    private final IPlayer.OnPreparedListener mOnPreparedListener;
    private final PerformanceLog mPerformanceLog;
    private int mProgressRefreshInterval;
    private final RefreshHandler mRefreshHandler;
    private int mSeekPos;
    private boolean mShouldFinishOnCompletion;
    private State mState;
    private TrackSelectionCallback mTrackSelectionCallback;
    private final VideoConfig mVideoConfig;
    private final Uri mVideoUri;

    public static class Builder {
        private final Context mContext;
        private boolean mIsPauseBeforeSeek;
        private boolean mIsRemotePlayback;
        private MediaPlayer.OnTimedTextListener mTimedTextListener;
        private String mTimedTextPath;
        private final VideoConfig mVideoConfig;
        private final Uri mVideoUri;

        public Builder(Context context, Uri uri, VideoConfig videoConfig) {
            if (context == null || uri == null || videoConfig == null) {
                throw new IllegalArgumentException("No values can be null.");
            }
            this.mContext = context;
            this.mVideoUri = uri;
            this.mVideoConfig = videoConfig;
        }

        public Builder setIsRemotePlayback(boolean z) {
            this.mIsRemotePlayback = z;
            return this;
        }

        public IMediaPlayerEngine build() {
            return new MediaPlayerEngineImp(this);
        }

        public Builder setTimedTextParam(String str, MediaPlayer.OnTimedTextListener onTimedTextListener) {
            this.mTimedTextPath = str;
            this.mTimedTextListener = onTimedTextListener;
            return this;
        }

        public Builder setIsPauseBeforeSeek(boolean z) {
            this.mIsPauseBeforeSeek = z;
            return this;
        }
    }

    private MediaPlayerEngineImp(Builder builder) {
        this.mDuration = State.VALUE_UNSET;
        this.mListeners = new ArrayList();
        this.mRefreshHandler = new RefreshHandler();
        this.mShouldFinishOnCompletion = true;
        this.mSeekPos = -1;
        this.mDelayedSeekPos = -1;
        this.mIsBufferingStarted = false;
        this.mProgressRefreshInterval = 16;
        this.mOnPreparedListener = new IPlayer.OnPreparedListener() { // from class: com.sonyericsson.album.video.player.engine.MediaPlayerEngineImp.1
            @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnPreparedListener
            public void onPrepared(IPlayer iPlayer, SelectedTrack[] selectedTrackArr) {
                State state = MediaPlayerEngineImp.this.mState;
                MediaPlayerEngineImp mediaPlayerEngineImp = MediaPlayerEngineImp.this;
                state.onPrepared(mediaPlayerEngineImp, selectedTrackArr, mediaPlayerEngineImp.mTrackSelectionCallback);
                MediaPlayerEngineImp.this.mTrackSelectionCallback = null;
            }
        };
        this.mLockId = sMediaPlayerMonitor.getLockId();
        this.mVideoConfig = builder.mVideoConfig;
        this.mPerformanceLog = new PerformanceLog();
        this.mIsPauseBeforeSeek = builder.mIsPauseBeforeSeek;
        Uri uri = builder.mVideoUri;
        this.mVideoUri = uri;
        this.mIsRemotePlayback = builder.mIsRemotePlayback;
        if (waitForMediaPlayerEngineAvailable()) {
            this.mContext = builder.mContext;
            MediaPlayerFactory.Builder builder2 = new MediaPlayerFactory.Builder(this.mContext, uri);
            builder2.setRemotePlaybackParam(builder.mIsRemotePlayback).setTimedTextParam(builder.mTimedTextPath, builder.mTimedTextListener);
            this.mMediaPlayer = builder2.build().getMediaPlayer();
            Logger.m68i("Creating MediaPlayer: " + System.identityHashCode(this.mMediaPlayer));
            this.mMediaPlayer.setOnErrorListener(this);
            this.mMediaPlayer.setOnCompletionListener(this);
            this.mMediaPlayer.setOnInfoListener(this);
            this.mMediaPlayer.setOnSeekCompleteListener(this);
            this.mMediaPlayer.setOnVideoSizeChangedListener(this);
            this.mMediaPlayer.setOnAutoStartedListener(this);
            this.mMediaPlayer.setOnAutoPausedListener(this);
            this.mMediaPlayer.setOnBufferingUpdateListener(this);
            this.mMediaPlayer.setOnDurationChangedListener(this);
            this.mState = IdleState.createState();
            return;
        }
        this.mState = InitializationErrorState.createState();
    }

    private boolean waitForMediaPlayerEngineAvailable() {
        MediaPlayerMonitor mediaPlayerMonitor = sMediaPlayerMonitor;
        if (mediaPlayerMonitor.acquireLock(this.mLockId)) {
            return true;
        }
        Logger.m66e("Failed to acquire lock.");
        this.mLockId = mediaPlayerMonitor.invalidateAndAcquireLock();
        return true;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void addListener(IMediaPlayerEngineListener iMediaPlayerEngineListener) {
        addListener(iMediaPlayerEngineListener, true);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void addListener(IMediaPlayerEngineListener iMediaPlayerEngineListener, boolean z) {
        this.mListeners.add(iMediaPlayerEngineListener);
        if (z) {
            setState(this.mState);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void removeListener(IMediaPlayerEngineListener iMediaPlayerEngineListener) {
        this.mListeners.remove(iMediaPlayerEngineListener);
    }

    private boolean isPlaying() {
        return this.mState.getStateType() == 3;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setFinishOnCompletion(boolean z) {
        this.mShouldFinishOnCompletion = z;
    }

    private boolean isPlayingOrWinding() {
        return isPlaying() || isWinding();
    }

    private boolean isWinding() {
        switch (this.mState.getStateType()) {
            case 12:
            case 13:
            case 14:
            case 15:
                return true;
            default:
                return false;
        }
    }

    public void setState(State state) {
        setState(state, null);
    }

    private synchronized void setState(State state, Bundle bundle) {
        doStateChange(state, bundle);
    }

    private void doStateChange(State state, Bundle bundle) {
        int duration;
        this.mState = state;
        if (shouldGetDuration() && (duration = this.mState.getDuration(this)) != -9999 && duration != this.mDuration) {
            this.mDuration = duration;
            notifyDurationChanged(duration);
        }
        notifyStateChanged(this.mState.getStateType(), bundle);
        if (!this.mIsSeeking && isPlayingOrWinding()) {
            if (this.mRefreshHandler.hasMessages(0)) {
                return;
            }
            this.mRefreshHandler.sendEmptyMessage(0);
            return;
        }
        this.mRefreshHandler.removeMessages(0);
    }

    private boolean shouldGetDuration() {
        return !this.mIsRemotePlayback || this.mDuration <= 0;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnCompletionListener
    public void onCompletion(IPlayer iPlayer, Bundle bundle) {
        switch (getCurrentState()) {
            case 12:
            case 14:
                seekTo(getDuration());
                setState(PausedState.createState());
                this.mState.setMute(this, this.mVideoConfig.isMute());
                break;
            case 13:
            case 15:
                seekTo(0);
                setState(PausedState.createState());
                this.mState.setMute(this, this.mVideoConfig.isMute());
                break;
            default:
                if (this.mShouldFinishOnCompletion) {
                    setState(PlaybackCompletedState.createState(), bundle);
                } else {
                    seekTo(0);
                    setState(PausedState.createState());
                }
                break;
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnErrorListener
    public boolean onError(IPlayer iPlayer, int i, int i2) {
        Logger.m66e("onError : what --> " + i + "  extra --> " + i2);
        notifyError(i, i2);
        DataSource dataSource = this.mLastDataSource;
        setState(ErrorState.createState(dataSource == null ? null : dataSource.getContentUri(), i, i2, this));
        return true;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnVideoSizeChangedListener
    public void onVideoSizeChanged(IPlayer iPlayer, int i, int i2) {
        if (i == 0 || i2 == 0) {
            return;
        }
        notifyVideoSizeChanged(i, i2);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnSeekCompleteListener
    public void onSeekComplete(IPlayer iPlayer) {
        VideoPerformanceReporter.printElapsedTime(VideoPerformanceReporter.Trace.SEEK_COMPLETE);
        this.mIsSeeking = false;
        this.mSeekPos = -1;
        int i = this.mDelayedSeekPos;
        if (i >= 0) {
            seekTo(i);
            return;
        }
        notifyPositionChanged(getCurrentPosition());
        if (!isPlayingOrWinding() || this.mRefreshHandler.hasMessages(0)) {
            return;
        }
        this.mRefreshHandler.sendEmptyMessage(0);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnInfoListener
    public boolean onInfo(IPlayer iPlayer, int i, int i2) {
        if (i == 3) {
            this.mState.startVideoRendering(this);
        } else if (i == 701) {
            synchronized (this) {
                this.mIsBufferingStarted = true;
            }
            this.mState.startBuffering(this);
        } else if (i == 702) {
            synchronized (this) {
                this.mIsBufferingStarted = false;
            }
            this.mState.stopBuffering(this);
        }
        return true;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnAutoStartedListener
    public void onAutoStarted(IPlayer iPlayer) {
        setState(PlayingState.createState());
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnAutoPausedListener
    public void onAutoPaused(IPlayer iPlayer) {
        setState(PausedState.createState());
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnDurationChangedListener
    public void onDurationChanged(IPlayer iPlayer, int i) {
        if (i == -9999 || i == this.mDuration) {
            return;
        }
        this.mDuration = i;
        notifyDurationChanged(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnBufferingUpdateListener
    public void onBufferingUpdate(IPlayer iPlayer, int i) {
        notifyPlayableRangeUpdated(i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getAudioSessionId() {
        return this.mState.getAudioSessionId(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setScreenOnWhilePlaying(boolean z) {
        this.mState.setScreenOnWhilePlaying(this, z);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setWakeMode(Context context, int i) {
        this.mState.setWakeMode(this, context, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setAuxEffectSendLevel(float f) {
        this.mState.setAuxEffectSendLevel(this, f);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void prepare() {
        this.mState.prepare(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void prepare(SelectedTrack selectedTrack, SelectedTrack selectedTrack2, TrackSelectionCallback trackSelectionCallback) {
        this.mState.prepare(this, selectedTrack, selectedTrack2, trackSelectionCallback);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void prepareAsync() {
        this.mState.prepareAsync(this, this.mOnPreparedListener);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void prepareAsync(SelectedTrack selectedTrack, SelectedTrack selectedTrack2, TrackSelectionCallback trackSelectionCallback) {
        this.mTrackSelectionCallback = trackSelectionCallback;
        this.mState.prepareAsync(this, selectedTrack, selectedTrack2, this.mOnPreparedListener);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void seekTo(int i) {
        if (this.mIsSeeking) {
            this.mDelayedSeekPos = i;
            return;
        }
        boolean z = this.mIsAfterPrepareAsync;
        this.mIsAfterPrepareAsync = false;
        if (z && this.mState.getStateType() == 2 && i <= 0) {
            return;
        }
        this.mDelayedSeekPos = -1;
        this.mSeekPos = i;
        this.mIsSeeking = true;
        this.mRefreshHandler.removeMessages(0);
        this.mState.seekTo(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void play() {
        this.mState.play(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void stop() {
        this.mState.stop(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void pause() {
        this.mState.pause(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void release() {
        this.mState.release(this);
        this.mListeners.clear();
        this.mContext = null;
        this.mIsSeeking = false;
        this.mDelayedSeekPos = -1;
        this.mDuration = State.VALUE_UNSET;
        this.mTrackSelectionCallback = null;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void reset() {
        this.mState.reset(this);
        this.mIsSeeking = false;
        this.mDelayedSeekPos = -1;
        this.mDuration = State.VALUE_UNSET;
        this.mTrackSelectionCallback = null;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setDataSource(DataSource dataSource) {
        this.mLastDataSource = dataSource;
        this.mState.setDataSource(this, dataSource);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void attachAuxEffect(int i) {
        this.mState.attachAuxEffect(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getCurrentPosition() {
        if (this.mIsSeeking) {
            int i = this.mDelayedSeekPos;
            return i == -1 ? this.mSeekPos : i;
        }
        return this.mState.getCurrentPosition(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getDuration() {
        return shouldGetDuration() ? this.mState.getDuration(this) : this.mDuration;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public TrackInfo[] getTrackInfo() {
        return this.mState.getTrackInfo(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void selectTrack(int i) {
        this.mState.selectTrack(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void deselectTrack(int i) {
        this.mState.deselectTrack(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getVideoHeight() {
        return this.mState.getVideoHeight(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getVideoWidth() {
        return this.mState.getVideoWidth(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setAudioSessionId(int i) {
        this.mState.setAudioSessionId(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setAudioStreamType(int i) {
        this.mState.setAudioStreamType(this, i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setMute(boolean z) {
        this.mState.setMute(this, z);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public int getCurrentState() {
        return this.mState.getStateType();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public void releaseMediaPlayer() {
        Logger.m68i("Releasing MediaPlayer: " + System.identityHashCode(this.mMediaPlayer));
        this.mMediaPlayer = null;
        sMediaPlayerMonitor.releaseLock(this.mLockId);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setDisplay(SurfaceHolder surfaceHolder) {
        this.mState.setDisplay(this, surfaceHolder);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void fastforward(float f, boolean z, boolean z2) {
        this.mState.fastforward(this, f, z, z2);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void rewind(float f, boolean z, boolean z2) {
        this.mState.rewind(this, f, z, z2);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void stopwinding() {
        this.mState.stopwinding(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public Bundle getStateBundle() {
        return this.mState.getBundle();
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setSubtitleDisplay(SurfaceHolder surfaceHolder) {
        this.mState.setSubtitleDisplay(this, surfaceHolder);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void startSeek() {
        this.mState.startSeek(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void stopSeek() {
        this.mState.stopSeek(this);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setVideoScalingMode(int i) {
        try {
            this.mState.setVideoScalingMode(this, i);
        } catch (RuntimeException e) {
            Logger.m66e("setVideoScalingMode failed " + e.getMessage());
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public void createState(int i, int i2, int i3) {
        switch (i) {
            case 0:
                setState(IdleState.createState());
                return;
            case 1:
                setState(InitializedState.createState());
                return;
            case 2:
                this.mIsAfterPrepareAsync = this.mState.getStateType() == 22;
                setState(PreparedState.createState());
                return;
            case 3:
                setState(PlayingState.createState());
                return;
            case 4:
                setState(PausedState.createState());
                return;
            case 5:
                setState(PlaybackCompletedState.createState());
                return;
            case 6:
                setState(StoppedState.createState());
                return;
            case 7:
                DataSource dataSource = this.mLastDataSource;
                setState(ErrorState.createState(dataSource == null ? null : dataSource.getContentUri(), i2, i3, this));
                return;
            case 8:
                setState(ReleasedState.createState());
                return;
            case 9:
                setState(BufferingState.createState());
                return;
            case 10:
                setState(FastForwardBufferingState.createState());
                return;
            case 11:
                setState(RewindBufferingState.createState());
                return;
            case 12:
                setState(FastForwardingState.createState());
                return;
            case 13:
                setState(RewindingState.createState());
                return;
            case 14:
                setState(PausedFastForwardingState.createState());
                return;
            case 15:
                setState(PausedRewindingState.createState());
                return;
            case 16:
                setState(PausedSeekingState.createState());
                return;
            case 17:
                setState(PlayingSeekingState.createState());
                return;
            case 18:
                setState(ResetedState.createState());
                return;
            case 19:
            default:
                throw new IllegalArgumentException("No corresponding state for [" + i + "]");
            case 20:
                setState(ResetedPausedState.createState());
                return;
            case 21:
                setState(ResetedBufferingState.createState());
                return;
            case 22:
                setState(PreparingState.createState());
                return;
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public void createState(int i) {
        createState(i, State.VALUE_UNSET, State.VALUE_UNSET);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public IPlayer getMediaPlayer() {
        return this.mMediaPlayer;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public Context getContext() {
        return this.mContext;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public synchronized boolean isBufferingStarted() {
        return this.mIsBufferingStarted;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public boolean isMute() {
        return this.mVideoConfig.isMute();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public DataSource getLastDataSource() {
        return this.mLastDataSource;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setProgressRefreshInterval(int i) {
        this.mProgressRefreshInterval = i;
        if (this.mRefreshHandler.hasMessages(0)) {
            this.mRefreshHandler.removeMessages(0);
            this.mRefreshHandler.sendEmptyMessage(0);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.IEngineControl
    public boolean isPauseBeforeSeek() {
        return this.mIsPauseBeforeSeek;
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void setError(int i, int i2, Bundle bundle) {
        if (bundle != null) {
            DataSource dataSource = this.mLastDataSource;
            bundle.putParcelable(IMediaPlayerEngine.KEY_BUNDLE_CONTENT_URI, dataSource == null ? null : dataSource.getContentUri());
        }
        setState(ErrorState.createState(i, i2, bundle, this));
    }

    private class RefreshHandler extends Handler {
        private RefreshHandler() {
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            super.handleMessage(message);
            if (MediaPlayerEngineImp.this.mListeners.size() == 0) {
                return;
            }
            if (message.what == 0) {
                sendMessageDelayed(obtainMessage(0), MediaPlayerEngineImp.this.mProgressRefreshInterval);
            }
            MediaPlayerEngineImp mediaPlayerEngineImp = MediaPlayerEngineImp.this;
            mediaPlayerEngineImp.notifyPositionChanged(mediaPlayerEngineImp.getCurrentPosition());
        }
    }

    private void notifyStateChanged(int i, Bundle bundle) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onStateChanged(i, bundle);
        }
    }

    private void notifyVideoSizeChanged(int i, int i2) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onVideoSizeChanged(i, i2);
        }
    }

    private void notifyDurationChanged(int i) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onDurationChanged(i);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyPositionChanged(int i) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onPositionChanged(i);
        }
    }

    private void notifyPlayableRangeUpdated(int i) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onPlayableRangeUpdated(i);
        }
    }

    private void notifyInfo(int i, int i2) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onInfo(i, i2);
        }
    }

    private void notifyError(int i, int i2) {
        Iterator<IMediaPlayerEngineListener> it = this.mListeners.iterator();
        while (it.hasNext()) {
            it.next().onError(i, i2);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public void flash(int i) {
        seekTo(i);
        notifyPositionChanged(i);
    }

    @Override // com.sonyericsson.album.video.player.engine.IMediaPlayerEngine
    public boolean isMethodSupported(Method method) {
        return getMediaPlayer().isMethodSupported(method);
    }
}
