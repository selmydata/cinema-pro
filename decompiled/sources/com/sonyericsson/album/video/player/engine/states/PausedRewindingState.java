package com.sonyericsson.album.video.player.engine.states;

import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class PausedRewindingState extends WindingStateBase {
    private static PausedRewindingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 15;
    }

    private PausedRewindingState() {
    }

    public static final PausedRewindingState createState() {
        if (mState == null) {
            mState = new PausedRewindingState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void fastforward(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f > 0.0f) {
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
            iEngineControl.createState(14);
        } else {
            Logger.m66e("fastforward() speed must be positive. speed=" + f);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void rewind(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f < 0.0f) {
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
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
}
