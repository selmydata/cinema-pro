package com.sonyericsson.album.video.player.engine.states;

import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class ResetedPausedState extends State {
    private static ResetedPausedState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 20;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void pause(IEngineControl iEngineControl) {
    }

    private ResetedPausedState() {
    }

    public static final ResetedPausedState createState() {
        if (mState == null) {
            mState = new ResetedPausedState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void play(IEngineControl iEngineControl) {
        DataSource lastDataSource = iEngineControl.getLastDataSource();
        if (lastDataSource == null) {
            iEngineControl.createState(7, 1, -1083);
            return;
        }
        try {
            iEngineControl.getMediaPlayer().setDataSource(lastDataSource.getContext(), lastDataSource.getContentUri());
            iEngineControl.createState(21);
            iEngineControl.getMediaPlayer().prepare();
            iEngineControl.createState(9);
            iEngineControl.getMediaPlayer().setPlaySpeed(1.0f);
            iEngineControl.getMediaPlayer().start();
        } catch (IOException unused) {
            iEngineControl.createState(7, 1, -1004);
        } catch (IllegalArgumentException unused2) {
            iEngineControl.createState(7, 1, -1081);
        } catch (IllegalStateException unused3) {
            iEngineControl.createState(7, 1, -1083);
        } catch (SecurityException unused4) {
            iEngineControl.createState(7, 1, -1082);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void stop(IEngineControl iEngineControl) {
        iEngineControl.createState(18);
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void setDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setDisplay(surfaceHolder);
        } catch (IllegalArgumentException unused) {
            Logger.m66e("The surface has been released");
        }
    }
}
