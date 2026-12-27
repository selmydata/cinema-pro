package com.sonyericsson.album.video.player.engine.states;

import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class FastForwardingState extends WindingStateBase {
    private static FastForwardingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 12;
    }

    private FastForwardingState() {
    }

    public static final FastForwardingState createState() {
        if (mState == null) {
            mState = new FastForwardingState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void fastforward(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f > 0.0f) {
            iEngineControl.getMediaPlayer().setMute(z);
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
        } else {
            Logger.m66e("fastforward() speed must be positive. speed=" + f);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void rewind(IEngineControl iEngineControl, float f, boolean z, boolean z2) {
        if (f < 0.0f) {
            iEngineControl.getMediaPlayer().setPlaySpeed(f);
            iEngineControl.createState(13);
        } else {
            Logger.m66e("rewind() speed must be negative. speed=" + f);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stopwinding(IEngineControl iEngineControl) {
        iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
        iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
        iEngineControl.createState(3);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.WindingStateBase, com.sonyericsson.album.video.player.engine.states.State
    public void startBuffering(IEngineControl iEngineControl) {
        iEngineControl.getMediaPlayer().setMute(iEngineControl.isMute());
        iEngineControl.createState(10);
    }
}
