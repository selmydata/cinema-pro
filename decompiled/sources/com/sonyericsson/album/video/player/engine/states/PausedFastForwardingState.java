package com.sonyericsson.album.video.player.engine.states;

import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class PausedFastForwardingState extends WindingStateBase {
    private static PausedFastForwardingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 14;
    }

    private PausedFastForwardingState() {
    }

    public static final PausedFastForwardingState createState() {
        if (mState == null) {
            mState = new PausedFastForwardingState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.WindingStateBase, com.sonyericsson.album.video.player.engine.states.State
    public void seekTo(IEngineControl iEngineControl, int i) {
        try {
            iEngineControl.getMediaPlayer().seekTo(i);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void fastforward(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f > 0.0f) {
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
        } else {
            Logger.m66e("fastforward() speed must be positive. speed=" + f);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void rewind(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f < 0.0f) {
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
            iEngineControl.createState(15);
        } else {
            Logger.m66e("rewind() speed must be negative. speed=" + f);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stopwinding(IEngineControl iEngineControl) {
        iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
        iEngineControl.getMediaPlayer().pause();
        iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
        iEngineControl.createState(4);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.WindingStateBase, com.sonyericsson.album.video.player.engine.states.State
    public void setVideoScalingMode(IEngineControl iEngineControl, int i) {
        iEngineControl.getMediaPlayer().setVideoScalingMode(i);
    }
}
