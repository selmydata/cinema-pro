package com.sonyericsson.album.video.player.service;

import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
class VideoPlayerControllerHolder {
    private VideoPlayerControllerListener mPlayerControllerListener;
    private VideoPlayerController mVideoPlayerController;

    VideoPlayerControllerHolder(VideoPlayerControllerListener videoPlayerControllerListener) {
        this.mPlayerControllerListener = videoPlayerControllerListener;
    }

    VideoPlayerController getPlayerController() {
        return this.mVideoPlayerController;
    }

    VideoPlayerControllerListener getPlayerControllerListener() {
        return this.mPlayerControllerListener;
    }

    void setPlayerController(VideoPlayerController videoPlayerController) {
        if (videoPlayerController != null) {
            this.mVideoPlayerController = videoPlayerController;
            try {
                videoPlayerController.addListener(this.mPlayerControllerListener);
            } catch (RemoteException unused) {
            }
        } else {
            try {
                this.mVideoPlayerController.removeListener(this.mPlayerControllerListener);
            } catch (RemoteException unused2) {
            }
            this.mVideoPlayerController = null;
        }
    }
}
