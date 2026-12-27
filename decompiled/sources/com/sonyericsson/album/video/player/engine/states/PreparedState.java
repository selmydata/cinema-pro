package com.sonyericsson.album.video.player.engine.states;

import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.VideoPerformanceReporter;
import com.sonyericsson.mediaproxy.player.TrackInfo;
import com.sonyericsson.mediaproxy.player.common.Method;

/* JADX INFO: loaded from: classes.dex */
public class PreparedState extends State {
    private static PreparedState mState;

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public int getStateType() {
        return 2;
    }

    private PreparedState() {
    }

    public static final PreparedState createState() {
        if (mState == null) {
            mState = new PreparedState();
        }
        return mState;
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void seekTo(IEngineControl iEngineControl, int i) {
        try {
            VideoPerformanceReporter.printElapsedTime(VideoPerformanceReporter.Trace.CALL_SEEK_TO);
            iEngineControl.getMediaPlayer().seekTo(i);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
    }

    @Override // com.sonyericsson.album.video.player.engine.states.State
    public void pause(IEngineControl iEngineControl) {
        if (DeviceProperty.isLollipopOrLater() && iEngineControl.getMediaPlayer().isMethodSupported(Method.SetMute)) {
            boolean zIsMute = iEngineControl.isMute();
            iEngineControl.getMediaPlayer().setMute(true);
            iEngineControl.getMediaPlayer().start();
            iEngineControl.getMediaPlayer().pause();
            if (!zIsMute) {
                iEngineControl.getMediaPlayer().setMute(false);
            }
        }
        iEngineControl.createState(4);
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
    public void play(IEngineControl iEngineControl) {
        try {
            VideoPerformanceReporter.printElapsedTime(VideoPerformanceReporter.Trace.CALL_PLAY);
            iEngineControl.getMediaPlayer().start();
            if (iEngineControl.isBufferingStarted()) {
                iEngineControl.createState(3);
                iEngineControl.createState(9);
            } else {
                iEngineControl.createState(3);
            }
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
    public void setSubtitleDisplay(IEngineControl iEngineControl, SurfaceHolder surfaceHolder) {
        try {
            iEngineControl.getMediaPlayer().setSubtitleSurfaceHolder(surfaceHolder);
        } catch (IllegalStateException unused) {
            iEngineControl.createState(7, 1, -1083);
        }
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
