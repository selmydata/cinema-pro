package com.sonyericsson.album.video.player.service;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.media.AudioManager;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.player.controller.MediaButtonEventReceiver;

/* JADX INFO: loaded from: classes.dex */
public abstract class MediaPlaybackController {
    public static final int STATE_BUFFERING = 6;
    public static final int STATE_ERROR = 7;
    public static final int STATE_FAST_FORWARDING = 4;
    public static final int STATE_NONE = 0;
    public static final int STATE_PAUSED = 2;
    public static final int STATE_PLAYING = 3;
    public static final int STATE_REWINDING = 5;
    public static final int STATE_SKIPPING_TO_NEXT = 10;
    public static final int STATE_SKIPPING_TO_PREVIOUS = 9;
    public static final int STATE_STOPPED = 1;
    protected final ComponentName mReceiverComponentName;

    public abstract void register(AudioManager audioManager);

    public abstract void release();

    public abstract void setCurrentPosition(int i);

    public abstract void setPlaybackState(int i, int i2, float f);

    public abstract void unregister(AudioManager audioManager);

    abstract void updateCurrentPosition(int i);

    MediaPlaybackController(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Context must not be null");
        }
        this.mReceiverComponentName = new ComponentName(context, (Class<?>) MediaButtonEventReceiver.class);
    }

    void updateMetadata(int i) {
        updateCurrentPosition(i);
    }

    protected PendingIntent getMediaButtonReceiverIntent(Context context) {
        Intent intent = new Intent("android.intent.action.MEDIA_BUTTON");
        intent.setComponent(this.mReceiverComponentName);
        return PendingIntent.getBroadcast(context.getApplicationContext(), 0, intent, 184549376);
    }

    public static MediaPlaybackController getController(Context context, VideoPlayerControllerHolder videoPlayerControllerHolder) {
        if (DeviceProperty.isLollipopOrLater()) {
            return new MediaSessionWrapper(context, videoPlayerControllerHolder);
        }
        return new RemoteControlClientWrapper(context, videoPlayerControllerHolder);
    }
}
