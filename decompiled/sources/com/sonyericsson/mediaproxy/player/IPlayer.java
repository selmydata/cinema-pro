package com.sonyericsson.mediaproxy.player;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.view.SurfaceHolder;
import com.sonyericsson.mediaproxy.player.common.Method;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface IPlayer {
    public static final int MEDIA_ERROR_AUDIO_NOT_PLAYING = 804;
    public static final int MEDIA_ERROR_NOT_VALID_FOR_PROGRESSIVE_PLAYBACK = 200;
    public static final int MEDIA_ERROR_SERVER_DIED = 100;
    public static final int MEDIA_ERROR_UNKNOWN = 1;
    public static final int MEDIA_ERROR_VIDEO_NOT_PLAYING = 805;
    public static final int MEDIA_INFO_BAD_INTERLEAVING = 800;
    public static final int MEDIA_INFO_BUFFERING_END = 702;
    public static final int MEDIA_INFO_BUFFERING_START = 701;
    public static final int MEDIA_INFO_VIDEO_RENDERING_START = 3;
    public static final int MEDIA_INFO_VIDEO_TRACK_LAGGING = 700;
    public static final float NORMAL_PLAY_SPEED = 1.0f;

    public interface OnAutoPausedListener {
        void onAutoPaused(IPlayer iPlayer);
    }

    public interface OnAutoStartedListener {
        void onAutoStarted(IPlayer iPlayer);
    }

    public interface OnBufferingUpdateListener {
        void onBufferingUpdate(IPlayer iPlayer, int i);
    }

    public interface OnCompletionListener {
        void onCompletion(IPlayer iPlayer, Bundle bundle);
    }

    public interface OnDurationChangedListener {
        void onDurationChanged(IPlayer iPlayer, int i);
    }

    public interface OnErrorListener {
        boolean onError(IPlayer iPlayer, int i, int i2);
    }

    public interface OnInfoListener {
        boolean onInfo(IPlayer iPlayer, int i, int i2);
    }

    public interface OnPreparedListener {
        void onPrepared(IPlayer iPlayer, SelectedTrack[] selectedTrackArr);
    }

    public interface OnSeekCompleteListener {
        void onSeekComplete(IPlayer iPlayer);
    }

    public interface OnSubtitleDataListener {
        void onSubtitleData(IPlayer iPlayer, SubtitleData subtitleData);
    }

    public interface OnVideoSizeChangedListener {
        void onVideoSizeChanged(IPlayer iPlayer, int i, int i2);
    }

    public enum StreamType {
        Audio,
        Subtitle,
        Unknown
    }

    void deselectTrack(int i) throws IllegalStateException;

    int getAudioSessionId();

    int getCurrentPosition();

    int getDuration();

    ErrorDetail getErrorDetail();

    TrackInfo[] getTrackInfo() throws IllegalStateException;

    int getVideoHeight();

    int getVideoWidth();

    boolean isMethodSupported(Method method);

    boolean isPlaying();

    void pause() throws IllegalStateException;

    void prepare() throws IllegalStateException, IOException;

    SelectedTrack[] prepare(SelectedTrack selectedTrack, SelectedTrack selectedTrack2) throws IllegalStateException, IOException;

    SelectedTrack[] prepareAndSeek(SelectedTrack selectedTrack, SelectedTrack selectedTrack2, int i) throws IllegalStateException, IOException;

    void prepareAsync() throws IllegalStateException, IOException;

    void prepareAsync(SelectedTrack selectedTrack, SelectedTrack selectedTrack2) throws IllegalStateException, IOException;

    void release();

    void reset();

    void seekTo(int i) throws IllegalStateException;

    void selectTrack(int i) throws IllegalStateException;

    void setAudioStreamType(int i);

    void setDataSource(Context context, Uri uri) throws IllegalStateException, IOException, SecurityException, IllegalArgumentException;

    void setDisplay(SurfaceHolder surfaceHolder);

    void setMute(boolean z);

    void setOnAutoPausedListener(OnAutoPausedListener onAutoPausedListener);

    void setOnAutoStartedListener(OnAutoStartedListener onAutoStartedListener);

    void setOnBufferingUpdateListener(OnBufferingUpdateListener onBufferingUpdateListener);

    void setOnCompletionListener(OnCompletionListener onCompletionListener);

    void setOnDurationChangedListener(OnDurationChangedListener onDurationChangedListener);

    void setOnErrorListener(OnErrorListener onErrorListener);

    void setOnInfoListener(OnInfoListener onInfoListener);

    void setOnPreparedListener(OnPreparedListener onPreparedListener);

    void setOnSeekCompleteListener(OnSeekCompleteListener onSeekCompleteListener);

    void setOnVideoSizeChangedListener(OnVideoSizeChangedListener onVideoSizeChangedListener);

    void setPlaySpeed(float f) throws IllegalStateException;

    void setScreenOnWhilePlaying(boolean z);

    void setSubtitleSurfaceHolder(SurfaceHolder surfaceHolder);

    void setVideoScalingMode(int i) throws IllegalStateException, IllegalArgumentException;

    void start();

    void stop() throws IllegalStateException;
}
