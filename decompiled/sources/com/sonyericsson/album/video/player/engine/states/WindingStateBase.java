package com.sonyericsson.album.video.player.engine.states;

import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.mediaproxy.player.TrackInfo;

/* JADX INFO: loaded from: classes.dex */
public abstract class WindingStateBase extends State {
    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void seekTo(IEngineControl iEngineControl, int i) {
        try {
            iEngineControl.getMediaPlayer().seekTo(i);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void play(IEngineControl iEngineControl) {
        iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
        iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
        iEngineControl.createState(3);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stop(IEngineControl iEngineControl) {
        try {
            iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
            iEngineControl.getMediaPlayer().stop();
            iEngineControl.createState(6);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void pause(IEngineControl iEngineControl) {
        try {
            iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
            iEngineControl.getMediaPlayer().pause();
            iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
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
    public TrackInfo[] getTrackInfo(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getTrackInfo();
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
    public int getVideoHeight(IEngineControl iEngineControl) {
        return iEngineControl.getMediaPlayer().getVideoHeight();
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
    public void setSubtitleDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setSubtitleSurfaceHolder(surfaceHolder);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void startBuffering(IEngineControl iEngineControl) {
        iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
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
