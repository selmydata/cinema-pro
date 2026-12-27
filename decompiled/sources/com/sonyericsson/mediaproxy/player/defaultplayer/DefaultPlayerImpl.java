package com.sonyericsson.mediaproxy.player.defaultplayer;

import android.content.Context;
import android.media.MediaPlayer;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Log;
import android.view.SurfaceHolder;
import com.sonyericsson.mediaproxy.player.ErrorDetail;
import com.sonyericsson.mediaproxy.player.IMediaPlayer;
import com.sonyericsson.mediaproxy.player.IPlayer;
import com.sonyericsson.mediaproxy.player.SelectedTrack;
import com.sonyericsson.mediaproxy.player.SubtitleData;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonyericsson.mediaproxy.player.common.Constants;
import com.sonyericsson.mediaproxy.player.common.Method;
import com.sonyericsson.mediaproxy.player.common.PlayerNotifier;
import com.sonyericsson.mediaproxy.player.common.TrackSelectionUtil;
import java.io.IOException;
import java.util.Locale;
import java.util.MissingResourceException;

/* JADX INFO: loaded from: classes.dex */
public class DefaultPlayerImpl implements IPlayer, IMediaPlayer.OnBufferingUpdateListener, IMediaPlayer.OnInfoListener, IMediaPlayer.OnPreparedListener, IMediaPlayer.OnErrorListener, IMediaPlayer.OnSubtitleDataListener, IPlayer.OnBufferingUpdateListener, IPlayer.OnInfoListener {
    private static final long SEEK_UPDATE_PERIOD = 200;
    private SelectedTrack mAudioTrack;
    private int mBufferedPercent;
    private int mCurrentPositionWhileSeeking;
    private boolean mIsSeeking;
    private final PlayerNotifier mNotifier;
    private IPlayer.OnBufferingUpdateListener mOnBufferingUpdateListener;
    private IPlayer.OnErrorListener mOnErrorListener;
    private IPlayer.OnInfoListener mOnInfoListener;
    private IPlayer.OnPreparedListener mOnPreparedListener;
    private IPlayer.OnSeekCompleteListener mOnSeekCompleteListener;
    private MediaPlayer.OnTimedTextListener mOnTimedTextListener;
    private IPlayer.OnVideoSizeChangedListener mOnVideoSizeChangedListener;
    private final IMediaPlayer mPlayer;
    private SeekWindingUtil mSeekUtil;
    private final SeekWindingUtilAdapter mSeekUtilAdapter;
    private SelectedTrack mSubtitleTrack;
    private String mTimedTextPath;

    private boolean hasErrorInfo(int i, int i2) {
        return (i == 804 || i == 805) && i2 == -1004;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public ErrorDetail getErrorDetail() {
        return null;
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnSubtitleDataListener
    public void onSubtitleData(IMediaPlayer iMediaPlayer, SubtitleData subtitleData) {
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnAutoPausedListener(IPlayer.OnAutoPausedListener onAutoPausedListener) {
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnAutoStartedListener(IPlayer.OnAutoStartedListener onAutoStartedListener) {
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnDurationChangedListener(IPlayer.OnDurationChangedListener onDurationChangedListener) {
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setSubtitleSurfaceHolder(SurfaceHolder surfaceHolder) {
    }

    public DefaultPlayerImpl() {
        this(new AndroidMediaPlayer());
    }

    public DefaultPlayerImpl(IMediaPlayer iMediaPlayer) {
        this.mPlayer = iMediaPlayer;
        iMediaPlayer.setOnBufferingUpdatedListener(this);
        this.mCurrentPositionWhileSeeking = -1;
        this.mBufferedPercent = -1;
        this.mSeekUtilAdapter = new SeekWindingUtilAdapter();
        setupSeekUtil();
        this.mNotifier = new PlayerNotifier(this);
    }

    public DefaultPlayerImpl(String str, MediaPlayer.OnTimedTextListener onTimedTextListener) {
        this(getMediaPlayer());
        this.mTimedTextPath = str;
        this.mOnTimedTextListener = onTimedTextListener;
        if (onTimedTextListener != null) {
            this.mPlayer.setOnTimedTextListener(onTimedTextListener);
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void start() {
        this.mPlayer.play();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void seekTo(int i) throws IllegalStateException {
        this.mCurrentPositionWhileSeeking = getCurrentPosition();
        this.mIsSeeking = true;
        this.mPlayer.seekTo(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void stop() throws IllegalStateException {
        this.mPlayer.stop();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void pause() throws IllegalStateException {
        pauseImpl();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void release() {
        this.mNotifier.clear();
        this.mPlayer.release();
        this.mSeekUtil.close();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void reset() {
        this.mSeekUtil.resetPlaySpeed();
        this.mPlayer.reset();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void prepare() throws IllegalStateException, IOException {
        this.mPlayer.prepare();
        if (isTimedTextEnabled()) {
            addTimedTextSource();
        }
        this.mSeekUtil.onPlayerPrepared();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public SelectedTrack[] prepare(SelectedTrack selectedTrack, SelectedTrack selectedTrack2) throws IllegalStateException, IOException {
        if (selectedTrack == null || selectedTrack2 == null) {
            throw new IllegalArgumentException("parameters cannot be null.");
        }
        this.mPlayer.prepare();
        if (isTimedTextEnabled()) {
            addTimedTextSource();
        }
        SelectedTrack[] selectedTrackArrSelectTrack = selectTrack(selectedTrack, selectedTrack2);
        this.mSeekUtil.onPlayerPrepared();
        return selectedTrackArrSelectTrack;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public SelectedTrack[] prepareAndSeek(SelectedTrack selectedTrack, SelectedTrack selectedTrack2, int i) throws IllegalStateException, IOException {
        SelectedTrack[] selectedTrackArrPrepare = prepare(selectedTrack, selectedTrack2);
        this.mPlayer.seekTo(i);
        return selectedTrackArrPrepare;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void prepareAsync() throws IllegalStateException, IOException {
        if (this.mOnPreparedListener == null) {
            throw new IllegalStateException("OnPreparedListener is not registered");
        }
        this.mPlayer.prepareAsync();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void prepareAsync(SelectedTrack selectedTrack, SelectedTrack selectedTrack2) throws IllegalStateException, IOException {
        if (this.mOnPreparedListener == null) {
            throw new IllegalStateException("OnPreparedListener is not registered");
        }
        if (selectedTrack == null || selectedTrack2 == null) {
            throw new IllegalArgumentException("parameters cannot be null.");
        }
        this.mAudioTrack = selectedTrack;
        this.mSubtitleTrack = selectedTrack2;
        this.mPlayer.prepareAsync();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnInfoListener
    public boolean onInfo(IPlayer iPlayer, int i, int i2) {
        return onInfo(this.mPlayer, i, i2);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer.OnBufferingUpdateListener
    public void onBufferingUpdate(IPlayer iPlayer, int i) {
        onBufferingUpdate(this.mPlayer, i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setDisplay(SurfaceHolder surfaceHolder) {
        this.mPlayer.setDisplay(surfaceHolder);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setDataSource(Context context, Uri uri) throws IllegalStateException, IOException, SecurityException, IllegalArgumentException {
        this.mPlayer.setDataSource(context, uri);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setAudioStreamType(int i) {
        this.mPlayer.setAudioStreamType(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setMute(boolean z) {
        if (z) {
            this.mPlayer.setVolume(0.0f, 0.0f);
        } else {
            this.mPlayer.setVolume(1.0f, 1.0f);
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public int getDuration() {
        return getDurationFromMediaPlayer();
    }

    int getDurationFromMediaPlayer() {
        return this.mPlayer.getDuration();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public int getCurrentPosition() {
        return this.mIsSeeking ? this.mCurrentPositionWhileSeeking : this.mPlayer.getCurrentPosition();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public int getVideoWidth() {
        return this.mPlayer.getVideoWidth();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public int getVideoHeight() {
        return this.mPlayer.getVideoHeight();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public int getAudioSessionId() {
        return this.mPlayer.getAudioSessionId();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public boolean isPlaying() {
        return this.mPlayer.isPlaying();
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setScreenOnWhilePlaying(boolean z) {
        this.mPlayer.setScreenOnWhilePlaying(z);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setVideoScalingMode(int i) throws IllegalStateException, IllegalArgumentException {
        this.mPlayer.setVideoScalingMode(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setPlaySpeed(float f) throws IllegalStateException {
        this.mSeekUtil.setPlaySpeed(f);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnBufferingUpdateListener
    public void onBufferingUpdate(IMediaPlayer iMediaPlayer, int i) {
        this.mBufferedPercent = i;
        IPlayer.OnBufferingUpdateListener onBufferingUpdateListener = this.mOnBufferingUpdateListener;
        if (onBufferingUpdateListener != null) {
            onBufferingUpdateListener.onBufferingUpdate(this, i);
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnInfoListener
    public boolean onInfo(IMediaPlayer iMediaPlayer, int i, int i2) {
        IPlayer.OnInfoListener onInfoListener = this.mOnInfoListener;
        if (onInfoListener == null) {
            return false;
        }
        if (this.mOnErrorListener != null && hasErrorInfo(i, i2)) {
            return onError(iMediaPlayer, i, i2);
        }
        return onInfoListener.onInfo(this, i, i2);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnPreparedListener
    public void onPrepared(IMediaPlayer iMediaPlayer) {
        SelectedTrack selectedTrack;
        if (isTimedTextEnabled()) {
            addTimedTextSource();
        }
        SelectedTrack selectedTrack2 = this.mAudioTrack;
        SelectedTrack[] selectedTrackArr = null;
        if (selectedTrack2 != null && (selectedTrack = this.mSubtitleTrack) != null) {
            SelectedTrack[] selectedTrackArrSelectTrack = selectTrack(selectedTrack2, selectedTrack);
            this.mAudioTrack = null;
            this.mSubtitleTrack = null;
            selectedTrackArr = selectedTrackArrSelectTrack;
        }
        this.mSeekUtil.onPlayerPrepared();
        IPlayer.OnPreparedListener onPreparedListener = this.mOnPreparedListener;
        if (onPreparedListener != null) {
            onPreparedListener.onPrepared(this, selectedTrackArr);
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnErrorListener
    public boolean onError(IMediaPlayer iMediaPlayer, int i, int i2) {
        IPlayer.OnErrorListener onErrorListener = this.mOnErrorListener;
        if (onErrorListener != null) {
            return onErrorListener.onError(this, i, i2);
        }
        return false;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnCompletionListener(IPlayer.OnCompletionListener onCompletionListener) {
        this.mNotifier.setOnCompletionListener(onCompletionListener);
        if (onCompletionListener == null) {
            return;
        }
        this.mPlayer.setOnCompletionListener(new IMediaPlayer.OnCompletionListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.DefaultPlayerImpl.1
            @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnCompletionListener
            public void onCompletion(IMediaPlayer iMediaPlayer) {
                DefaultPlayerImpl.this.mNotifier.notifyCompletion();
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnBufferingUpdateListener(IPlayer.OnBufferingUpdateListener onBufferingUpdateListener) {
        this.mOnBufferingUpdateListener = onBufferingUpdateListener;
        if (onBufferingUpdateListener == null) {
            return;
        }
        this.mPlayer.setOnBufferingUpdatedListener(this);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnInfoListener(IPlayer.OnInfoListener onInfoListener) {
        this.mOnInfoListener = onInfoListener;
        if (onInfoListener == null) {
            return;
        }
        this.mPlayer.setOnInfoListener(this);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnSeekCompleteListener(IPlayer.OnSeekCompleteListener onSeekCompleteListener) {
        this.mOnSeekCompleteListener = onSeekCompleteListener;
        if (onSeekCompleteListener == null) {
            return;
        }
        this.mPlayer.setOnSeekCompletedListener(new IMediaPlayer.OnSeekCompleteListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.DefaultPlayerImpl.2
            @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnSeekCompleteListener
            public void onSeekComplete(IMediaPlayer iMediaPlayer) {
                DefaultPlayerImpl.this.mIsSeeking = false;
                IPlayer.OnSeekCompleteListener onSeekCompleteListener2 = DefaultPlayerImpl.this.mOnSeekCompleteListener;
                if (onSeekCompleteListener2 != null) {
                    onSeekCompleteListener2.onSeekComplete(DefaultPlayerImpl.this);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnVideoSizeChangedListener(IPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        this.mOnVideoSizeChangedListener = onVideoSizeChangedListener;
        if (onVideoSizeChangedListener == null) {
            return;
        }
        this.mPlayer.setOnVideoSizeChangedListener(new IMediaPlayer.OnVideoSizeChangedListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.DefaultPlayerImpl.3
            @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer.OnVideoSizeChangedListener
            public void onVideoSizeChanged(IMediaPlayer iMediaPlayer, int i, int i2) {
                IPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener2 = DefaultPlayerImpl.this.mOnVideoSizeChangedListener;
                if (onVideoSizeChangedListener2 != null) {
                    onVideoSizeChangedListener2.onVideoSizeChanged(DefaultPlayerImpl.this, i, i2);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnErrorListener(IPlayer.OnErrorListener onErrorListener) {
        this.mOnErrorListener = onErrorListener;
        if (onErrorListener == null) {
            return;
        }
        this.mPlayer.setOnErrorListener(this);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void setOnPreparedListener(IPlayer.OnPreparedListener onPreparedListener) {
        this.mOnPreparedListener = onPreparedListener;
        if (onPreparedListener == null) {
            return;
        }
        this.mPlayer.setOnPreparedListener(this);
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public boolean isMethodSupported(Method method) {
        switch (C08724.$SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[method.ordinal()]) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
            case 16:
            case 17:
            case 18:
            case 19:
            case 20:
            case 21:
            case 22:
            case 23:
            case 24:
            case 25:
            case 26:
                return true;
            default:
                return false;
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public TrackInfo[] getTrackInfo() throws IllegalStateException {
        TrackInfo[] trackInfo;
        try {
            trackInfo = this.mPlayer.getTrackInfo();
        } catch (RuntimeException e) {
            Log.w(Constants.LOG_TAG, "DefaultPlayerImpl getTrackInfo() RunTimeException: " + e.getMessage());
            trackInfo = null;
        }
        return (trackInfo == null || trackInfo.length <= 0) ? TrackInfo.EMPTY_ARRAY : trackInfo;
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void selectTrack(int i) throws IllegalStateException {
        try {
            this.mPlayer.selectTrack(i);
        } catch (RuntimeException e) {
            Log.w(Constants.LOG_TAG, "DefaultPlayerImpl selectTrack() RunTimeException: " + e.getMessage());
        }
    }

    @Override // com.sonyericsson.mediaproxy.player.IPlayer
    public void deselectTrack(int i) throws IllegalStateException {
        try {
            this.mPlayer.deselectTrack(i);
        } catch (RuntimeException e) {
            Log.w(Constants.LOG_TAG, "DefaultPlayerImpl deselectTrack() RunTimeException: " + e.getMessage());
        }
    }

    private void setupSeekUtil() {
        if (this.mSeekUtil != null) {
            return;
        }
        SeekWindingUtilAdapter seekWindingUtilAdapter = this.mSeekUtilAdapter;
        SeekWindingUtil seekWindingUtil = new SeekWindingUtil(seekWindingUtilAdapter, seekWindingUtilAdapter);
        this.mSeekUtil = seekWindingUtil;
        seekWindingUtil.setSeekUpdateTime(200L);
    }

    private class SeekWindingUtilAdapter implements SeekWindingUtil.PlayerAdapter, SeekWindingUtil.OnWindingSeekListener {
        private SeekWindingUtilAdapter() {
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public void playPause() {
            if (DefaultPlayerImpl.this.mPlayer.isPlaying()) {
                DefaultPlayerImpl.this.pause();
            }
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public boolean isPlaying() {
            return DefaultPlayerImpl.this.mPlayer.isPlaying();
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public long getSeekableTime(long j) {
            long duration = DefaultPlayerImpl.this.getDuration();
            if (DefaultPlayerImpl.this.mBufferedPercent >= 0) {
                duration = (duration * ((long) DefaultPlayerImpl.this.mBufferedPercent)) / 100;
            }
            if (j > duration) {
                return duration;
            }
            if (j <= 0) {
                return 0L;
            }
            return j;
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public long getElapsedTime() {
            return DefaultPlayerImpl.this.mPlayer.getCurrentPosition();
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public long getDuration() {
            return DefaultPlayerImpl.this.getDuration();
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.PlayerAdapter
        public void changeElapsedTime(long j) {
            if (DefaultPlayerImpl.this.mIsSeeking) {
                return;
            }
            DefaultPlayerImpl.this.seekTo((int) j);
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.OnWindingSeekListener
        public void onSeekToHead() {
            DefaultPlayerImpl.this.setPlaySpeed(1.0f);
            if (DefaultPlayerImpl.this.mPlayer.isPlaying()) {
                DefaultPlayerImpl.this.pause();
            }
            DefaultPlayerImpl.this.seekTo(0);
            DefaultPlayerImpl.this.mNotifier.notifyCompletion();
        }

        @Override // com.sonyericsson.mediaproxy.player.defaultplayer.SeekWindingUtil.OnWindingSeekListener
        public void onSeekToEnd(boolean z) {
            DefaultPlayerImpl.this.setPlaySpeed(1.0f);
            if (z) {
                return;
            }
            if (DefaultPlayerImpl.this.mPlayer.isPlaying()) {
                DefaultPlayerImpl.this.pause();
            }
            DefaultPlayerImpl.this.seekTo((int) getDuration());
            DefaultPlayerImpl.this.mNotifier.notifyCompletion();
        }
    }

    private void addTimedTextSource() {
        if (TextUtils.isEmpty(this.mTimedTextPath)) {
            return;
        }
        this.mPlayer.addTimedTextSource(this.mTimedTextPath, "application/x-subrip");
    }

    private boolean isTimedTextEnabled() {
        return this.mOnTimedTextListener != null;
    }

    void dumpSelectedTrack(SelectedTrack selectedTrack, SelectedTrack selectedTrack2, SelectedTrack[] selectedTrackArr) {
        StringBuilder sb = new StringBuilder();
        sb.append(" selectTrack(" + selectedTrack + "," + selectedTrack2 + ")");
        sb.append(" = (");
        for (int i = 0; i < selectedTrackArr.length; i++) {
            if (i > 0) {
                sb.append(",");
            }
            sb.append(selectedTrackArr[i].toString());
        }
        sb.append(")");
        Log.v(Constants.LOG_TAG, getClass().getSimpleName() + sb.toString());
    }

    private SelectedTrack[] selectTrack(SelectedTrack selectedTrack, SelectedTrack selectedTrack2) {
        TrackInfo[] trackInfo = getTrackInfo();
        if (trackInfo == null || trackInfo.length <= 0) {
            return SelectedTrack.UNSELECTED;
        }
        return new SelectedTrack[]{selectTrack(selectedTrack, IPlayer.StreamType.Audio, trackInfo), selectTrack(selectedTrack2, IPlayer.StreamType.Subtitle, trackInfo)};
    }

    /* JADX INFO: renamed from: com.sonyericsson.mediaproxy.player.defaultplayer.DefaultPlayerImpl$4 */
    static /* synthetic */ class C08724 {
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type;
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method;

        static {
            int[] iArr = new int[SelectedTrack.Type.values().length];
            $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type = iArr;
            try {
                iArr[SelectedTrack.Type.INDEX.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type[SelectedTrack.Type.LANGUAGE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            int[] iArr2 = new int[Method.values().length];
            $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method = iArr2;
            try {
                iArr2[Method.Start.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SeekTo.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.Stop.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.Pause.ordinal()] = 4;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.Release.ordinal()] = 5;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.Reset.ordinal()] = 6;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.Prepare.ordinal()] = 7;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.PrepareAsync.ordinal()] = 8;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetDisplay.ordinal()] = 9;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetDataSource.ordinal()] = 10;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetPlaySpeed.ordinal()] = 11;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetAudioStreamType.ordinal()] = 12;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetMute.ordinal()] = 13;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetDuration.ordinal()] = 14;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetCurrentPosition.ordinal()] = 15;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetVideoWidth.ordinal()] = 16;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetVideoHeight.ordinal()] = 17;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetAudioSessionId.ordinal()] = 18;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.IsPlaying.ordinal()] = 19;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetScreenOnWhilePlaying.ordinal()] = 20;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetMetadata.ordinal()] = 21;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetErrorDetail.ordinal()] = 22;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetVideoScalingMode.ordinal()] = 23;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.GetTrackInfo.ordinal()] = 24;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SelectTrack.ordinal()] = 25;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.DeselectTrack.ordinal()] = 26;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                $SwitchMap$com$sonyericsson$mediaproxy$player$common$Method[Method.SetSubtitleSurfaceHolder.ordinal()] = 27;
            } catch (NoSuchFieldError unused29) {
            }
        }
    }

    private SelectedTrack selectTrack(SelectedTrack selectedTrack, IPlayer.StreamType streamType, TrackInfo[] trackInfoArr) {
        int trackIndex;
        int i = C08724.$SwitchMap$com$sonyericsson$mediaproxy$player$SelectedTrack$Type[selectedTrack.getType().ordinal()];
        if (i == 1) {
            trackIndex = getTrackIndex(selectedTrack.getIndex(), streamType, trackInfoArr);
        } else {
            trackIndex = i != 2 ? -1 : getTrackIndex(selectedTrack.getLanguage(), streamType, trackInfoArr);
        }
        if (trackIndex != -1) {
            selectTrack(trackIndex);
        }
        return new SelectedTrack(trackIndex);
    }

    private int getTrackIndex(int i, IPlayer.StreamType streamType, TrackInfo[] trackInfoArr) {
        if (i >= 0 && i < trackInfoArr.length && streamType == TrackSelectionUtil.getStreamType(trackInfoArr[i].getTrackType())) {
            return i;
        }
        if (streamType == IPlayer.StreamType.Subtitle && i == -1) {
            return i;
        }
        for (int i2 = 0; i2 < trackInfoArr.length; i2++) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfoArr[i2].getTrackType())) {
                return i2;
            }
        }
        return -1;
    }

    private int getTrackIndex(String str, IPlayer.StreamType streamType, TrackInfo[] trackInfoArr) {
        if ("OFF".equals(str)) {
            if (streamType == IPlayer.StreamType.Subtitle) {
                return -1;
            }
            str = null;
        }
        if (TextUtils.isEmpty(str)) {
            try {
                str = Locale.getDefault().getISO3Language();
            } catch (MissingResourceException unused) {
                Log.w(Constants.LOG_TAG, "Cannot get getISO3Language()");
                return -1;
            }
        }
        int i = -1;
        for (int i2 = 0; i2 < trackInfoArr.length; i2++) {
            if (streamType == TrackSelectionUtil.getStreamType(trackInfoArr[i2].getTrackType())) {
                if (trackInfoArr[i2].getLanguage().equals(str)) {
                    return i2;
                }
                if (i == -1) {
                    i = i2;
                }
            }
        }
        return i;
    }

    private void pauseImpl() {
        this.mSeekUtil.stopTimer();
        this.mPlayer.pause();
    }

    private static IMediaPlayer getMediaPlayer() {
        return new AndroidMediaPlayer();
    }
}
