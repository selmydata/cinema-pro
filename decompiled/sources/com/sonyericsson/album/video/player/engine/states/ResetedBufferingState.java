package com.sonyericsson.album.video.player.engine.states;

/* JADX INFO: loaded from: classes.dex */
public class ResetedBufferingState extends State {
    private static ResetedBufferingState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 21;
    }

    private ResetedBufferingState() {
    }

    public static final ResetedBufferingState createState() {
        if (mState == null) {
            mState = new ResetedBufferingState();
        }
        return mState;
    }
}
