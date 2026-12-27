package com.sonyericsson.album.video.player.service;

import android.content.Context;
import android.content.Intent;
import android.media.AudioManager;
import android.os.RemoteException;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import android.view.KeyEvent;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.player.controller.MediaButtonEventReceiver;

/* JADX INFO: loaded from: classes.dex */
public class MediaSessionWrapper extends MediaPlaybackController {
    private final MediaSessionCompat.Callback mCallback;
    private final Context mContext;
    private final VideoPlayerControllerHolder mControlHolder;
    private int mCurrentPosition;
    private final MediaSessionCompat mMediaSession;
    private PlaybackStateCompat mPlaybackState;

    MediaSessionWrapper(Context context, VideoPlayerControllerHolder videoPlayerControllerHolder) {
        super(context);
        MediaSessionCompat.Callback callback = new MediaSessionCompat.Callback() { // from class: com.sonyericsson.album.video.player.service.MediaSessionWrapper.1
            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public boolean onMediaButtonEvent(Intent intent) {
                KeyEvent keyEvent;
                if (intent == null || !"android.intent.action.MEDIA_BUTTON".equals(intent.getAction()) || (keyEvent = (KeyEvent) intent.getParcelableExtra("android.intent.extra.KEY_EVENT", KeyEvent.class)) == null) {
                    return false;
                }
                Intent intent2 = new Intent(MediaButtonEventReceiver.ACTION_MEDIA_BUTTON);
                intent2.putExtra(MediaButtonEventReceiver.EXTRA_KEY_ACTION, keyEvent.getAction());
                intent2.putExtra(MediaButtonEventReceiver.EXTRA_KEY_CODE, keyEvent.getKeyCode());
                LocalBroadcastManager.getInstance(MediaSessionWrapper.this.mContext).sendBroadcast(intent2);
                return true;
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPlay() {
                Intent intent = new Intent(MediaButtonEventReceiver.ACTION_MEDIA_BUTTON);
                intent.putExtra(MediaButtonEventReceiver.EXTRA_KEY_ACTION, 0);
                intent.putExtra(MediaButtonEventReceiver.EXTRA_KEY_CODE, 126);
                LocalBroadcastManager.getInstance(MediaSessionWrapper.this.mContext).sendBroadcast(intent);
            }

            @Override // android.support.v4.media.session.MediaSessionCompat.Callback
            public void onPause() {
                Intent intent = new Intent(MediaButtonEventReceiver.ACTION_MEDIA_BUTTON);
                intent.putExtra(MediaButtonEventReceiver.EXTRA_KEY_ACTION, 0);
                intent.putExtra(MediaButtonEventReceiver.EXTRA_KEY_CODE, 127);
                LocalBroadcastManager.getInstance(MediaSessionWrapper.this.mContext).sendBroadcast(intent);
            }
        };
        this.mCallback = callback;
        if (videoPlayerControllerHolder == null) {
            throw new IllegalArgumentException("Null parameter is not allowed");
        }
        this.mContext = context;
        this.mControlHolder = videoPlayerControllerHolder;
        MediaSessionCompat mediaSessionCompat = new MediaSessionCompat(context, context.getPackageName(), null, getMediaButtonReceiverIntent(context));
        this.mMediaSession = mediaSessionCompat;
        PlaybackStateCompat playbackStateCompatBuild = new PlaybackStateCompat.Builder().setActions(638L).build();
        this.mPlaybackState = playbackStateCompatBuild;
        mediaSessionCompat.setPlaybackState(playbackStateCompatBuild);
        mediaSessionCompat.setFlags(3);
        mediaSessionCompat.setCallback(callback);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void register(AudioManager audioManager) {
        this.mMediaSession.setActive(true);
        updatePlayState(3, this.mCurrentPosition, 1.0f);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void unregister(AudioManager audioManager) {
        if (this.mMediaSession.isActive()) {
            this.mMediaSession.setActive(false);
        }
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
                i3 = 6;
                break;
            case 7:
                i3 = 7;
                break;
            case 8:
            default:
                i3 = 0;
                break;
            case 9:
                i3 = 9;
                break;
            case 10:
                i3 = 10;
                break;
        }
        updatePlayState(i3, i2, f);
        notifyAction(i);
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void setCurrentPosition(int i) {
        this.mCurrentPosition = i;
    }

    @Override // com.sonyericsson.album.video.player.service.MediaPlaybackController
    public void release() {
        this.mMediaSession.release();
    }

    private void updatePlayState(int i, int i2, float f) {
        if (this.mMediaSession.isActive()) {
            synchronized (this) {
                PlaybackStateCompat playbackStateCompatBuild = new PlaybackStateCompat.Builder(this.mPlaybackState).setState(i, i2, f).build();
                this.mPlaybackState = playbackStateCompatBuild;
                this.mMediaSession.setPlaybackState(playbackStateCompatBuild);
            }
        }
    }

    private void notifyAction(int i) {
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
