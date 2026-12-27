package com.sonyericsson.album.video.player.engine.states;

/* JADX INFO: loaded from: classes.dex */
public class PausedSeekingState extends SeekingStateBase {
    private static PausedSeekingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 16;
    }

    private PausedSeekingState() {
    }

    public static final PausedSeekingState createState() {
        if (mState == null) {
            mState = new PausedSeekingState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stopSeek(IEngineControl iEngineControl) {
        iEngineControl.createState(4);
    }
}
