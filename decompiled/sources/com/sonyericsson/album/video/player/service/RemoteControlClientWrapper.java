package com.sonyericsson.album.video.player.service;

import android.content.Context;
import android.media.AudioManager;
import android.media.RemoteControlClient;
import android.os.RemoteException;
import androidx.core.app.FrameMetricsAggregator;
import com.sonyericsson.album.video.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class RemoteControlClientWrapper extends MediaPlaybackController {
    private final RemoteControlClient mClient;
    private final VideoPlayerControllerHolder mControlHolder;
    private int mCurrentPosition;

    RemoteControlClientWrapper(Context context, VideoPlayerControllerHolder videoPlayerControllerHolder) {
        super(context);
        if (videoPlayerControllerHolder == null) {
            throw new IllegalArgumentException("Null parameter is not allowed");
        }
        this.mControlHolder = videoPlayerControllerHolder;
        RemoteControlClient remoteControlClient = new RemoteControlClient(getMediaButtonReceiverIntent(context));
        this.mClient = remoteControlClient;
        setPlaybackPositionUpdateListener();
        remoteControlClient.setTransportControlFlags(FrameMetricsAggregator.EVERY_DURATION);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void register(AudioManager audioManager) {
        audioManager.registerMediaButtonEventReceiver(this.mReceiverComponentName);
        audioManager.registerRemoteControlClient(this.mClient);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void unregister(AudioManager audioManager) {
        audioManager.unregisterRemoteControlClient(this.mClient);
        audioManager.unregisterMediaButtonEventReceiver(this.mReceiverComponentName);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void release() {
        this.mClient.setPlaybackPositionUpdateListener(null);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void updateCurrentPosition(int i) {
        this.mCurrentPosition = i;
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void setPlaybackState(int i, int i2, float f) {
        int i3;
        switch (i) {
            case 1:
                i3 = 1;
                break;
            case 2:
                i3 = 2;
                break;
            case 3:
                i3 = 3;
                break;
            case 4:
                i3 = 4;
                break;
            case 5:
                i3 = 5;
                break;
            case 6:
                i3 = 8;
                break;
            case 7:
                i3 = 9;
                break;
            default:
                i3 = 0;
                break;
        }
        updatePlayState(i3, i2, f);
        notifyAction(i);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void setCurrentPosition(int i) {
        this.mCurrentPosition = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updatePlayState(int i, int i2, float f) {
        this.mClient.setPlaybackState(i, i2, f);
    }

    private void setPlaybackPositionUpdateListener() {
        this.mClient.setPlaybackPositionUpdateListener(new RemoteControlClient.OnPlaybackPositionUpdateListener() { // from class: com.sonyericsson.album.video.player.service.RemoteControlClientWrapper.1
            @Override // android.media.RemoteControlClient.OnPlaybackPositionUpdateListener
            public void onPlaybackPositionUpdate(long j) {
                RemoteControlClientWrapper.this.seekTo(j);
                RemoteControlClientWrapper.this.updatePlayState(3, (int) j, 1.0f);
                if (RemoteControlClientWrapper.this.mCurrentPosition <= j) {
                    RemoteControlClientWrapper.this.notifyAction(6);
                } else {
                    RemoteControlClientWrapper.this.notifyAction(7);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void seekTo(long j) {
        try {
            VideoPlayerController playerController = this.mControlHolder.getPlayerController();
            if (playerController != null) {
                playerController.seekTo((int) j);
            }
        } catch (RemoteException e) {
            Logger.m66e("failed to execute seekTo. " + e.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void notifyAction(int i) {
        VideoPlayerController playerController = this.mControlHolder.getPlayerController();
        if (playerController != null) {
            try {
                playerController.mediaPlaybackControlAction(i);
            } catch (RemoteException e) {
                Logger.m66e("failed to onAction. " + e.getMessage());
            }
        }
    }
}
