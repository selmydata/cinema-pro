package com.sonyericsson.mediaproxy.player.common;

import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.util.Log;
import com.sonyericsson.mediaproxy.player.IPlayer;

/* JADX INFO: loaded from: classes.dex */
public class PlayerNotifier {
    private static final int EVENT_BUFFERING_UPDATE = 4;
    private static final int EVENT_COMPLETION = 1;
    private static final int EVENT_DURATION_CHANGED = 9;
    private static final int EVENT_ERROR = 0;
    private static final int EVENT_INFO = 5;
    private static final int EVENT_PAUSED = 8;
    private static final int EVENT_PREPARED = 6;
    private static final int EVENT_SEEK_COMPLETE = 3;
    private static final int EVENT_STARTED = 7;
    private static final int EVENT_VIDEO_SIZE_CHANGED = 2;
    private final EventHandler mEventHandler;
    private IPlayer.OnAutoPausedListener mOnAutoPausedListener;
    private IPlayer.OnAutoStartedListener mOnAutoStartedListener;
    private IPlayer.OnBufferingUpdateListener mOnBufferingUpdateListener;
    private IPlayer.OnCompletionListener mOnCompletionListener;
    private IPlayer.OnDurationChangedListener mOnDurationChangedListener;
    private IPlayer.OnErrorListener mOnErrorListener;
    private IPlayer.OnInfoListener mOnInfoListener;
    private IPlayer.OnPreparedListener mOnPreparedListener;
    private IPlayer.OnSeekCompleteListener mOnSeekCompleteListener;
    private IPlayer.OnVideoSizeChangedListener mOnVideoSizeChangedListener;

    public PlayerNotifier(IPlayer iPlayer) {
        if (iPlayer == null) {
            throw new IllegalArgumentException("player parameter cannot be null!");
        }
        Looper looperMyLooper = Looper.myLooper();
        looperMyLooper = looperMyLooper == null ? Looper.getMainLooper() : looperMyLooper;
        if (looperMyLooper != null) {
            this.mEventHandler = new EventHandler(iPlayer, looperMyLooper);
        } else {
            this.mEventHandler = null;
        }
    }

    public void clear() {
        this.mOnErrorListener = null;
        this.mOnCompletionListener = null;
        this.mOnVideoSizeChangedListener = null;
        this.mOnSeekCompleteListener = null;
        this.mOnBufferingUpdateListener = null;
        this.mOnInfoListener = null;
        this.mOnPreparedListener = null;
        this.mOnAutoStartedListener = null;
        this.mOnAutoPausedListener = null;
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            eventHandler.removeCallbacksAndMessages(null);
        }
    }

    public void setOnErrorListener(IPlayer.OnErrorListener onErrorListener) {
        this.mOnErrorListener = onErrorListener;
    }

    public void setOnCompletionListener(IPlayer.OnCompletionListener onCompletionListener) {
        this.mOnCompletionListener = onCompletionListener;
    }

    public void setOnVideoSizeChangedListener(IPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener) {
        this.mOnVideoSizeChangedListener = onVideoSizeChangedListener;
    }

    public void setOnSeekCompleteListener(IPlayer.OnSeekCompleteListener onSeekCompleteListener) {
        this.mOnSeekCompleteListener = onSeekCompleteListener;
    }

    public void setOnBufferingUpdateListener(IPlayer.OnBufferingUpdateListener onBufferingUpdateListener) {
        this.mOnBufferingUpdateListener = onBufferingUpdateListener;
    }

    public void setOnInfoListener(IPlayer.OnInfoListener onInfoListener) {
        this.mOnInfoListener = onInfoListener;
    }

    public void setOnPreparedListener(IPlayer.OnPreparedListener onPreparedListener) {
        this.mOnPreparedListener = onPreparedListener;
    }

    public void setOnAutoStartedListener(IPlayer.OnAutoStartedListener onAutoStartedListener) {
        this.mOnAutoStartedListener = onAutoStartedListener;
    }

    public void setOnAutoPausedListener(IPlayer.OnAutoPausedListener onAutoPausedListener) {
        this.mOnAutoPausedListener = onAutoPausedListener;
    }

    public void setOnDurationChangedListener(IPlayer.OnDurationChangedListener onDurationChangedListener) {
        this.mOnDurationChangedListener = onDurationChangedListener;
    }

    public void notifyInfo(int i, int i2) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(5, i, i2));
        }
    }

    public void notifyBufferingUpdate(int i) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(4, i, 0));
        }
    }

    public void notifySeekComplete() {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(3));
        }
    }

    public void notifyVideoSizeChanged(int i, int i2) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(2, i, i2));
        }
    }

    public void notifyCompletion() {
        notifyCompletion(null);
    }

    public void notifyCompletion(Bundle bundle) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            Message messageObtainMessage = eventHandler.obtainMessage(1);
            if (bundle != null) {
                messageObtainMessage.setData(bundle);
            }
            this.mEventHandler.sendMessage(messageObtainMessage);
        }
    }

    public void notifyError(int i, int i2) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(0, i, i2));
        }
    }

    public void notifyPrepared() {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(6));
        }
    }

    public void notifyStarted() {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            eventHandler.sendEmptyMessage(7);
        }
    }

    public void notifyPaused() {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            eventHandler.sendEmptyMessage(8);
        }
    }

    public void postRunnable(Runnable runnable) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            eventHandler.post(runnable);
        }
    }

    public void notifyDurationChanged(int i) {
        EventHandler eventHandler = this.mEventHandler;
        if (eventHandler != null) {
            this.mEventHandler.sendMessage(eventHandler.obtainMessage(9, Integer.valueOf(i)));
        }
    }

    private class EventHandler extends Handler {
        private final IPlayer mIp;

        private EventHandler(IPlayer iPlayer, Looper looper) {
            super(looper);
            this.mIp = iPlayer;
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            switch (message.what) {
                case 0:
                    IPlayer.OnErrorListener onErrorListener = PlayerNotifier.this.mOnErrorListener;
                    if (onErrorListener != null) {
                        onErrorListener.onError(this.mIp, message.arg1, message.arg2);
                    }
                    break;
                case 1:
                    IPlayer.OnCompletionListener onCompletionListener = PlayerNotifier.this.mOnCompletionListener;
                    if (onCompletionListener != null) {
                        onCompletionListener.onCompletion(this.mIp, message.getData());
                    }
                    break;
                case 2:
                    IPlayer.OnVideoSizeChangedListener onVideoSizeChangedListener = PlayerNotifier.this.mOnVideoSizeChangedListener;
                    if (onVideoSizeChangedListener != null) {
                        onVideoSizeChangedListener.onVideoSizeChanged(this.mIp, message.arg1, message.arg2);
                    }
                    break;
                case 3:
                    IPlayer.OnSeekCompleteListener onSeekCompleteListener = PlayerNotifier.this.mOnSeekCompleteListener;
                    if (onSeekCompleteListener != null) {
                        onSeekCompleteListener.onSeekComplete(this.mIp);
                    }
                    break;
                case 4:
                    IPlayer.OnBufferingUpdateListener onBufferingUpdateListener = PlayerNotifier.this.mOnBufferingUpdateListener;
                    if (onBufferingUpdateListener != null) {
                        onBufferingUpdateListener.onBufferingUpdate(this.mIp, message.arg1);
                    }
                    break;
                case 5:
                    IPlayer.OnInfoListener onInfoListener = PlayerNotifier.this.mOnInfoListener;
                    if (onInfoListener != null) {
                        onInfoListener.onInfo(this.mIp, message.arg1, message.arg2);
                    }
                    break;
                case 6:
                    IPlayer.OnPreparedListener onPreparedListener = PlayerNotifier.this.mOnPreparedListener;
                    if (onPreparedListener != null) {
                        onPreparedListener.onPrepared(this.mIp, null);
                    }
                    break;
                case 7:
                    IPlayer.OnAutoStartedListener onAutoStartedListener = PlayerNotifier.this.mOnAutoStartedListener;
                    if (onAutoStartedListener != null) {
                        onAutoStartedListener.onAutoStarted(this.mIp);
                    }
                    break;
                case 8:
                    IPlayer.OnAutoPausedListener onAutoPausedListener = PlayerNotifier.this.mOnAutoPausedListener;
                    if (onAutoPausedListener != null) {
                        onAutoPausedListener.onAutoPaused(this.mIp);
                    }
                    break;
                case 9:
                    IPlayer.OnDurationChangedListener onDurationChangedListener = PlayerNotifier.this.mOnDurationChangedListener;
                    if (onDurationChangedListener != null) {
                        onDurationChangedListener.onDurationChanged(this.mIp, ((Integer) message.obj).intValue());
                    }
                    break;
                default:
                    Log.e(Constants.LOG_TAG, "PlayerNotifier Unknown message type " + message.what);
                    break;
            }
            super.handleMessage(message);
        }
    }
}
