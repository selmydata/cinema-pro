package com.sonyericsson.mediaproxy.player.defaultplayer;

import android.content.Context;
import android.media.MediaFormat;
import android.media.MediaPlayer;
import android.net.Uri;
import android.text.TextUtils;
import android.view.SurfaceHolder;
import com.sonyericsson.mediaproxy.player.IMediaPlayer;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonymobile.album.cinema.service.VideoCombineFormat;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class AndroidMediaPlayer implements IMediaPlayer {
    private static final String UNDEFINED_LANGUAGE_CODE = "und";
    private final MediaPlayer mPlayer = new MediaPlayer();

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void play() throws IllegalStateException {
        this.mPlayer.start();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void pause() throws IllegalStateException {
        this.mPlayer.pause();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void stop() throws IllegalStateException {
        this.mPlayer.stop();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void release() {
        this.mPlayer.release();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void reset() {
        this.mPlayer.reset();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void prepare() throws IllegalStateException, IOException {
        this.mPlayer.prepare();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void prepareAsync() throws IllegalStateException, IOException {
        this.mPlayer.prepareAsync();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void seekTo(int i) throws IllegalStateException {
        this.mPlayer.seekTo(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setDataSource(Context context, Uri uri) throws IllegalStateException, IOException, SecurityException, IllegalArgumentException {
        this.mPlayer.setDataSource(context, uri);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setDisplay(SurfaceHolder surfaceHolder) {
        this.mPlayer.setDisplay(surfaceHolder);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setVolume(float f, float f2) throws IllegalStateException {
        this.mPlayer.setVolume(f, f2);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setVideoScalingMode(int i) throws IllegalStateException, IllegalArgumentException {
        this.mPlayer.setVideoScalingMode(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setScreenOnWhilePlaying(boolean z) {
        this.mPlayer.setScreenOnWhilePlaying(z);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setAudioStreamType(int i) {
        this.mPlayer.setAudioStreamType(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnPreparedListener(final IMediaPlayer.OnPreparedListener onPreparedListener) {
        this.mPlayer.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.1
            @Override // android.media.MediaPlayer.OnPreparedListener
            public void onPrepared(MediaPlayer mediaPlayer) {
                IMediaPlayer.OnPreparedListener onPreparedListener2 = onPreparedListener;
                if (onPreparedListener2 != null) {
                    onPreparedListener2.onPrepared(AndroidMediaPlayer.this);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnInfoListener(final IMediaPlayer.OnInfoListener onInfoListener) {
        this.mPlayer.setOnInfoListener(new MediaPlayer.OnInfoListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.2
            @Override // android.media.MediaPlayer.OnInfoListener
            public boolean onInfo(MediaPlayer mediaPlayer, int i, int i2) {
                IMediaPlayer.OnInfoListener onInfoListener2 = onInfoListener;
                if (onInfoListener2 != null) {
                    return onInfoListener2.onInfo(AndroidMediaPlayer.this, i, i2);
                }
                return false;
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnCompletionListener(final IMediaPlayer.OnCompletionListener onCompletionListener) {
        this.mPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.3
            @Override // android.media.MediaPlayer.OnCompletionListener
            public void onCompletion(MediaPlayer mediaPlayer) {
                IMediaPlayer.OnCompletionListener onCompletionListener2 = onCompletionListener;
                if (onCompletionListener2 != null) {
                    onCompletionListener2.onCompletion(AndroidMediaPlayer.this);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnErrorListener(final IMediaPlayer.OnErrorListener onErrorListener) {
        this.mPlayer.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.4
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                IMediaPlayer.OnErrorListener onErrorListener2 = onErrorListener;
                if (onErrorListener2 != null) {
                    return onErrorListener2.onError(AndroidMediaPlayer.this, i, i2);
                }
                return false;
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnBufferingUpdatedListener(final IMediaPlayer.OnBufferingUpdateListener onBufferingUpdateListener) {
        this.mPlayer.setOnBufferingUpdateListener(new MediaPlayer.OnBufferingUpdateListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.5
            @Override // android.media.MediaPlayer.OnBufferingUpdateListener
            public void onBufferingUpdate(MediaPlayer mediaPlayer, int i) {
                IMediaPlayer.OnBufferingUpdateListener onBufferingUpdateListener2 = onBufferingUpdateListener;
                if (onBufferingUpdateListener2 != null) {
                    onBufferingUpdateListener2.onBufferingUpdate(AndroidMediaPlayer.this, i);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnSeekCompletedListener(final IMediaPlayer.OnSeekCompleteListener onSeekCompleteListener) {
        this.mPlayer.setOnSeekCompleteListener(new MediaPlayer.OnSeekCompleteListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.6
            @Override // android.media.MediaPlayer.OnSeekCompleteListener
            public void onSeekComplete(MediaPlayer mediaPlayer) {
                IMediaPlayer.OnSeekCompleteListener onSeekCompleteListener2 = onSeekCompleteListener;
                if (onSeekCompleteListener2 != null) {
                    onSeekCompleteListener2.onSeekComplete(AndroidMediaPlayer.this);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnVideoSizeChangedListener(final IMediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        this.mPlayer.setOnVideoSizeChangedListener(new MediaPlayer.OnVideoSizeChangedListener() { // from class: com.sonyericsson.mediaproxy.player.defaultplayer.AndroidMediaPlayer.7
            @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
            public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i, int i2) {
                IMediaPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener2 = onVideoSizeChangedListener;
                if (onVideoSizeChangedListener2 != null) {
                    onVideoSizeChangedListener2.onVideoSizeChanged(AndroidMediaPlayer.this, i, i2);
                }
            }
        });
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void selectTrack(int i) throws IllegalStateException {
        this.mPlayer.selectTrack(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void deselectTrack(int i) throws IllegalStateException {
        this.mPlayer.deselectTrack(i);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public TrackInfo[] getTrackInfo() throws IllegalStateException {
        return convertTrackInfos(this.mPlayer.getTrackInfo());
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public int getCurrentPosition() {
        return this.mPlayer.getCurrentPosition();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public int getDuration() {
        return this.mPlayer.getDuration();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public int getVideoWidth() {
        return this.mPlayer.getVideoWidth();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public int getVideoHeight() {
        return this.mPlayer.getVideoHeight();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public int getAudioSessionId() {
        return this.mPlayer.getAudioSessionId();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public boolean isPlaying() {
        return this.mPlayer.isPlaying();
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void setOnTimedTextListener(MediaPlayer.OnTimedTextListener onTimedTextListener) {
        this.mPlayer.setOnTimedTextListener(onTimedTextListener);
    }

    @Override // com.sonyericsson.mediaproxy.player.IMediaPlayer
    public void addTimedTextSource(String str, String str2) {
        try {
            this.mPlayer.addTimedTextSource(str, str2);
        } catch (IOException | RuntimeException unused) {
        }
    }

    private TrackInfo[] convertTrackInfos(MediaPlayer.TrackInfo[] trackInfoArr) {
        String language;
        int trackType;
        if (trackInfoArr == null) {
            return TrackInfo.EMPTY_ARRAY;
        }
        TrackInfo[] trackInfoArr2 = new TrackInfo[trackInfoArr.length];
        for (int i = 0; i < trackInfoArr.length; i++) {
            MediaPlayer.TrackInfo trackInfo = trackInfoArr[i];
            String string = "unknown";
            if (trackInfo != null) {
                trackType = trackInfo.getTrackType();
                language = trackInfoArr[i].getLanguage();
                if (TextUtils.isEmpty(language)) {
                    language = "und";
                }
                MediaFormat format = trackInfoArr[i].getFormat();
                if (format != null && format.containsKey(VideoCombineFormat.KEY_MIME)) {
                    string = format.getString(VideoCombineFormat.KEY_MIME);
                }
            } else {
                language = null;
                trackType = 0;
            }
            trackInfoArr2[i] = new TrackInfo(trackType, language, string);
        }
        return trackInfoArr2;
    }
}
