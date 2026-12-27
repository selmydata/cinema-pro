package com.sonyericsson.album.video.player.engine.states;

import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.mediaproxy.player.TrackInfo;

/* JADX INFO: loaded from: classes.dex */
public class PlayingState extends State {
    private static PlayingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 3;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void play(IEngineControl iEngineControl) {
    }

    private PlayingState() {
    }

    public static final PlayingState createState() {
        if (mState == null) {
            mState = new PlayingState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void seekTo(IEngineControl iEngineControl, int i) {
        try {
            iEngineControl.getMediaPlayer().seekTo(i);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stop(IEngineControl iEngineControl) {
        try {
            iEngineControl.getMediaPlayer().stop();
            iEngineControl.createState(6);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void pause(IEngineControl iEngineControl) {
        try {
            iEngineControl.getMediaPlayer().pause();
            iEngineControl.createState(4);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getCurrentPosition(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getCurrentPosition();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getDuration(IEngineControl iEngineControl) {
        try {
            return iEngineControl.getMediaPlayer().getDuration();
        } catch (IllegalStateException e) {
            Logger.m67e("getDuration() receives illegal state exception", e);
            iEngineControl.createState(7, 1, -1083);
            return State.VALUE_UNSET;
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void selectTrack(IEngineControl iEngineControl, int i) {
        iEngineControl.getMediaPlayer().selectTrack(i);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void deselectTrack(IEngineControl iEngineControl, int i) {
        iEngineControl.getMediaPlayer().deselectTrack(i);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public TrackInfo[] getTrackInfo(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getTrackInfo();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getVideoHeight(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getVideoHeight();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setSubtitleDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setSubtitleSurfaceHolder(surfaceHolder);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getVideoWidth(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getVideoWidth();
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setMute(IEngineControl iEngineControl, boolean z) {
        iEngineControl.getMediaPlayer().setMute(z);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setAudioStreamType(IEngineControl iEngineControl, int i) {
        iEngineControl.getMediaPlayer().setAudioStreamType(i);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void fastforward(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f > 0.0f) {
            iEngineControl.getMediaPlayer().setMute(z);
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
            iEngineControl.createState(12);
            return;
        }
        Logger.m66e("fastforward() speed must be positive. speed=" + f);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void rewind(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f < 0.0f) {
            iEngineControl.getMediaPlayer().setMute(z);
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
            iEngineControl.createState(13);
            return;
        }
        Logger.m66e("rewind() speed must be negative. speed=" + f);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void startSeek(IEngineControl iEngineControl) {
        if (iEngineControl.isPauseBeforeSeek()) {
            iEngineControl.getMediaPlayer().pause();
        }
        iEngineControl.createState(17);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void startBuffering(IEngineControl iEngineControl) {
        iEngineControl.createState(9);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setDisplay(surfaceHolder);
        } catch (IllegalArgumentException unused) {
            Logger.m66e("The surface has been released");
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setVideoScalingMode(IEngineControl iEngineControl, int i) {
        try {
            iEngineControl.getMediaPlayer().setVideoScalingMode(i);
        } catch (IllegalArgumentException unused) {
            Logger.m66e("setVideoScalingMode() parameter would be wrong. mode = " + i);
        } catch (IllegalStateException unused2) {
            Logger.m66e("setVideoScalingMode() in unsupported state.");
        }
    }
}
