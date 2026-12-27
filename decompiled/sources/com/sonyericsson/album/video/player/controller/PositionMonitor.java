package com.sonyericsson.album.video.player.controller;

import android.os.Bundle;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;
import com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper;

/* JADX INFO: loaded from: classes.dex */
class PositionMonitor {
    private int mDuration;
    private boolean mIsPlaybackCompleted;
    private final VideoConfig mVideoConfig;
    private int mCurrentPosition = -1;
    private final EngineListener mListener = new EngineListener();

    PositionMonitor(VideoConfig videoConfig) {
        if (videoConfig == null) {
            throw new IllegalArgumentException("videoConfig cannot be null.");
        }
        this.mVideoConfig = videoConfig;
    }

    int getDuration() {
        return this.mDuration;
    }

    void startMonitoring(IMediaPlayerEngine iMediaPlayerEngine) {
        iMediaPlayerEngine.addListener(this.mListener, false);
    }

    void stopMonitoring(IMediaPlayerEngine iMediaPlayerEngine) {
        iMediaPlayerEngine.removeListener(this.mListener);
    }

    private class EngineListener extends MediaPlayerEngineListenerWrapper {
        private EngineListener() {
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onStateChanged(int i, Bundle bundle) {
            if (5 == i) {
                PositionMonitor positionMonitor = PositionMonitor.this;
                positionMonitor.mCurrentPosition = positionMonitor.mDuration;
                PositionMonitor.this.mIsPlaybackCompleted = true;
                return;
            }
            PositionMonitor.this.mIsPlaybackCompleted = false;
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onDurationChanged(int i) {
            PositionMonitor.this.mDuration = i;
        }

        @Override // com.sonyericsson.album.video.player.engine.MediaPlayerEngineListenerWrapper, com.sonyericsson.album.video.player.engine.IMediaPlayerEngineListener
        public void onPositionChanged(int i) {
            PositionMonitor.this.mCurrentPosition = i;
        }
    }
}
