package com.sonyericsson.album.video.player.service;

import android.os.Bundle;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerServiceListenerNotifier {
    private final VideoPlayerServiceListenerHolder mListenerHolder = new VideoPlayerServiceListenerHolder();

    VideoPlayerServiceListenerNotifier() {
    }

    void addListener(VideoPlayerServiceListener videoPlayerServiceListener) {
        this.mListenerHolder.add(videoPlayerServiceListener);
    }

    void removeListener(VideoPlayerServiceListener videoPlayerServiceListener) {
        this.mListenerHolder.remove(videoPlayerServiceListener);
    }

    boolean isListenerEmpty() {
        return this.mListenerHolder.isEmpty();
    }

    void clearListeners() {
        this.mListenerHolder.clear();
    }

    void notifyOnCreated(VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerController videoPlayerController, VideoPlayerControllerListener videoPlayerControllerListener) {
        if (videoPlayerServiceListener == null || videoPlayerController == null || isDetached(videoPlayerServiceListener)) {
            return;
        }
        if (videoPlayerControllerListener != null) {
            try {
                videoPlayerController.notifyOnCreated(videoPlayerControllerListener);
            } catch (RemoteException unused) {
                return;
            }
        }
        videoPlayerServiceListener.onCreated(videoPlayerController);
    }

    void notifyOnCreateError(VideoPlayerServiceListener videoPlayerServiceListener, Bundle bundle) {
        if (videoPlayerServiceListener == null || isDetached(videoPlayerServiceListener)) {
            return;
        }
        try {
            videoPlayerServiceListener.onCreateError(bundle);
        } catch (RemoteException unused) {
        }
    }

    void notifyOnAttached(VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerController videoPlayerController) {
        if (videoPlayerServiceListener == null || videoPlayerController == null || isDetached(videoPlayerServiceListener)) {
            return;
        }
        try {
            videoPlayerServiceListener.onAttached(videoPlayerController);
        } catch (RemoteException unused) {
        }
    }

    void notifyOnAttachError(VideoPlayerServiceListener videoPlayerServiceListener) {
        if (videoPlayerServiceListener == null || isDetached(videoPlayerServiceListener)) {
            return;
        }
        try {
            videoPlayerServiceListener.onAttachError();
        } catch (RemoteException unused) {
        }
    }

    void notifyOnChanged(VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerController videoPlayerController) {
        if (videoPlayerServiceListener == null || videoPlayerController == null) {
            return;
        }
        for (VideoPlayerServiceListener videoPlayerServiceListener2 : this.mListenerHolder.getAll()) {
            if (videoPlayerServiceListener2 != videoPlayerServiceListener) {
                try {
                    videoPlayerServiceListener2.onChanged(videoPlayerController);
                } catch (RemoteException unused) {
                }
            }
        }
    }

    private boolean isDetached(VideoPlayerServiceListener videoPlayerServiceListener) {
        return !this.mListenerHolder.getAll().contains(videoPlayerServiceListener);
    }
}
