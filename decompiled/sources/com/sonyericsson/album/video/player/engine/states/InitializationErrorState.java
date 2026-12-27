package com.sonyericsson.album.video.player.engine.states;

/* JADX INFO: loaded from: classes.dex */
public class InitializationErrorState extends State {
    private static InitializationErrorState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getAudioSessionId(IEngineControl iEngineControl) {
        return State.VALUE_UNSET;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 19;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void release(IEngineControl iEngineControl) {
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void reset(IEngineControl iEngineControl) {
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setScreenOnWhilePlaying(IEngineControl iEngineControl, boolean z) {
    }

    protected InitializationErrorState() {
    }

    public static InitializationErrorState createState() {
        if (mState == null) {
            mState = new InitializationErrorState();
        }
        return mState;
    }
}
