package com.sonyericsson.album.video.player.engine.states;

import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.mediaproxy.player.TrackInfo;

/* JADX INFO: loaded from: classes.dex */
public class PausedState extends State {
    private static PausedState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 4;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void pause(IEngineControl iEngineControl) {
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void startBuffering(IEngineControl iEngineControl) {
    }

    private PausedState() {
    }

    public static final PausedState createState() {
        if (mState == null) {
            mState = new PausedState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void play(IEngineControl iEngineControl) {
        try {
            iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
            iEngineControl.getMediaPlayer().start();
            if (iEngineControl.isBufferingStarted()) {
                iEngineControl.createState(9);
            } else {
                iEngineControl.createState(3);
            }
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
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
            try {
                iEngineControl.getMediaPlayer().setMute(z);
                iEngineControl.getMediaPlayer().setPlaySpeed(f);
                iEngineControl.getMediaPlayer().start();
                if (z2) {
                    iEngineControl.createState(12);
                } else {
                    iEngineControl.createState(14);
                }
                return;
            } catch (IllegalStateException unused) {
                iEngineControl.createState(7, 1, -1083);
                return;
            }
        }
        Logger.m66e("fastforward() speed must be positive. speed=" + f);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void rewind(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f < 0.0f) {
            try {
                iEngineControl.getMediaPlayer().setMute(z);
                iEngineControl.getMediaPlayer().setPlaySpeed(f);
                iEngineControl.getMediaPlayer().start();
                if (z2) {
                    iEngineControl.createState(13);
                } else {
                    iEngineControl.createState(15);
                }
                return;
            } catch (IllegalStateException unused) {
                iEngineControl.createState(7, 1, -1083);
                return;
            }
        }
        Logger.m66e("rewind() speed must be negative. speed=" + f);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void startSeek(IEngineControl iEngineControl) {
        iEngineControl.createState(16);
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

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setSubtitleDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setSubtitleSurfaceHolder(surfaceHolder);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }
}
