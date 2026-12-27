package com.sonyericsson.album.video.player.service;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioManager;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.os.Message;
import android.os.RemoteException;
import android.view.ViewConfiguration;
import android.widget.Toast;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.MAPIWrapper;
import com.sonyericsson.album.video.metadata.common.StreamMetadata;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.Capability;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.PlaylistSeedParams;
import com.sonyericsson.album.video.player.controller.AudioFocusController;
import com.sonyericsson.album.video.player.controller.MediaButtonControl;
import com.sonyericsson.album.video.player.controller.MediaButtonEventReceiver;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonyericsson.album.video.player.controller.SetDisplaySafeCaller;
import com.sonyericsson.album.video.player.controller.VideoConfig;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerController extends IVideoPlayerController.Stub {
    private static final int AUDIO_FOCUS_DELAY_TIMEOUT = 1000;
    private static final String CMDNAME = "command";
    private static final String CMDPAUSE = "pause";
    private static final int KEY_REPEAT_MAX_TIME = ViewConfiguration.getKeyRepeatTimeout();
    private static final String SERVICECMD = "com.android.music.musicservicecommand";
    private static int mSequenceId;
    private AudioFocusController mAudioFocusController;
    private AudioManager mAudioManager;
    private AudioPauseBroadcastReceiver mAudioPauseBroadcastReceiver;
    private int mAudioSessionId;
    private Capability mCapability;
    private Context mContext;
    private int mDuration;
    private boolean mHasClosedCaption;
    private int mHeight;
    private Intent mIntent;
    private volatile boolean mIsOnCreatedNotified;
    private volatile boolean mIsPlaying;
    private volatile boolean mIsStreamMute;
    private MainThreadHandler mMainThreadHandler;
    private MediaButtonControl mMediaButtonControl;
    private MediaButtonEventReceiverHolder mMediaButtonEventReceiverHolder;
    private boolean mPlayOnAudioFocus;
    private float mPlaySpeed;
    private final int mPlayerControllerId;
    private MediaPlayerHandler mPlayerHandler;
    private PlaylistSeed mPlaylistSeed;
    private ServiceCommandBroadcastReceiver mServiceCommandBroadcastReceiver;
    private final VideoPlayerServiceTaskHandler mTaskHandler;
    private Toast mToast;
    private VideoConfig mVideoConfig;
    private VideoMetadata mVideoMetadata;
    private int mWidth;
    private VideoPlayerControllerListenerNotifier mNotifier = new VideoPlayerControllerListenerNotifier();
    private boolean mIsReleased = true;
    private int mPlayableRangePercent = -1;
    private int mClientId = -1;
    private final Handler mAudioFocusDelayTimeoutHandler = new Handler(Looper.getMainLooper());
    private final Runnable mAudioFocusDelayTimeoutRunnable = new Runnable() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerController.1
        @Override // java.lang.Runnable
        public void run() {
            if (VideoPlayerController.this.isReleased()) {
                return;
            }
            VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
            VideoPlayerController.this.showAudioErrorToast();
        }
    };
    private final AudioManager.OnAudioFocusChangeListener mAudioFocusChangeListener = new AudioManager.OnAudioFocusChangeListener() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerController.2
        @Override // android.media.AudioManager.OnAudioFocusChangeListener
        public void onAudioFocusChange(int i) {
            if (i == -2) {
                pause(true);
                return;
            }
            if (i == -1) {
                pause(false);
                return;
            }
            if (i != 1) {
                return;
            }
            VideoPlayerController.this.mAudioFocusDelayTimeoutHandler.removeCallbacks(VideoPlayerController.this.mAudioFocusDelayTimeoutRunnable);
            if (VideoPlayerController.this.mPlayOnAudioFocus) {
                AudioFocusController.SetResult playing = VideoPlayerController.this.mAudioFocusController.setPlaying(true);
                if (playing == AudioFocusController.SetResult.SET_OK) {
                    VideoPlayerController.this.setIsPlaying(true);
                    VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(2);
                    VideoPlayerController.this.mPlayOnAudioFocus = false;
                } else if (playing == AudioFocusController.SetResult.SET_FAILED) {
                    VideoPlayerController.this.showAudioErrorToast();
                } else if (playing == AudioFocusController.SetResult.SET_DELAYED) {
                    VideoPlayerController.this.setPlayOnAudioFocus(true);
                    VideoPlayerController.this.startAudioFocusDelayTimeout();
                }
            }
            if (VideoPlayerController.this.mMediaButtonEventReceiverHolder != null) {
                VideoPlayerController.this.mMediaButtonEventReceiverHolder.registerMediaButtonEventReceiver();
            }
        }

        private void pause(boolean z) {
            boolean zIsPlaying;
            boolean z2 = false;
            try {
                zIsPlaying = VideoPlayerController.this.isPlaying();
            } catch (RemoteException e) {
                Logger.m66e("failed to execute isPlaying()!! " + e.getMessage());
                zIsPlaying = false;
            }
            VideoPlayerController videoPlayerController = VideoPlayerController.this;
            if (zIsPlaying && z) {
                z2 = true;
            }
            videoPlayerController.mPlayOnAudioFocus = z2;
            VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
            if (VideoPlayerController.this.mMediaButtonEventReceiverHolder != null) {
                VideoPlayerController.this.mMediaButtonEventReceiverHolder.unregisterMediaButtonEventReceiver();
            }
        }
    };

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean hasSubtitle() throws RemoteException {
        return false;
    }

    VideoPlayerController(VideoPlayerServiceTaskHandler videoPlayerServiceTaskHandler) {
        if (videoPlayerServiceTaskHandler == null) {
            throw new IllegalArgumentException("Parameters should not be null.");
        }
        this.mTaskHandler = videoPlayerServiceTaskHandler;
        int i = mSequenceId;
        int i2 = i + 1;
        mSequenceId = i2;
        this.mPlayerControllerId = i;
        if (i2 < 0) {
            mSequenceId = 0;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    void init(Context context, PlaylistSeed playlistSeed, VideoConfig videoConfig, VideoPlayerControllerListener videoPlayerControllerListener, boolean z, boolean z2, MediaButtonControl mediaButtonControl, SetDisplaySafeCaller setDisplaySafeCaller, Capability capability, MediaPlaybackController mediaPlaybackController, Intent intent) {
        if (context == null || playlistSeed == null || videoConfig == null || mediaButtonControl == null || capability == null || mediaPlaybackController == null || intent == null) {
            throw new IllegalArgumentException("All of parameters not allowed to be null.");
        }
        this.mContext = context;
        this.mNotifier.setEnable(true);
        this.mNotifier.addListener(videoPlayerControllerListener);
        this.mVideoConfig = videoConfig;
        this.mCapability = capability;
        this.mMediaButtonControl = mediaButtonControl;
        this.mIntent = intent;
        this.mPlaylistSeed = playlistSeed.copy();
        this.mPlaySpeed = 1.0f;
        HandlerThread handlerThread = new HandlerThread("PlayerHandler");
        handlerThread.start();
        this.mMainThreadHandler = new MainThreadHandler(context.getMainLooper());
        MediaPlayerHandler.Builder builder = new MediaPlayerHandler.Builder(context, setDisplaySafeCaller, videoConfig, handlerThread.getLooper(), this.mMainThreadHandler, playlistSeed, capability, intent);
        builder.setIsRemotePlayback(!z);
        builder.setIsPauseBeforeSeek(z2);
        this.mAudioManager = (AudioManager) context.getSystemService("audio");
        AudioFocusController audioFocusController = new AudioFocusController(this.mAudioManager, this.mAudioFocusChangeListener);
        this.mAudioFocusController = audioFocusController;
        audioFocusController.setMute(videoConfig.isMute());
        MediaPlayerHandler mediaPlayerHandlerBuild = builder.build();
        this.mPlayerHandler = mediaPlayerHandlerBuild;
        mediaPlayerHandlerBuild.sendEmptyMessage(1);
        if (this.mVideoConfig.registerReceivers()) {
            this.mMediaButtonEventReceiverHolder = new MediaButtonEventReceiverHolder(this.mContext, this.mAudioManager, mediaPlaybackController, new InternalMediaButtonReceiver());
            this.mAudioPauseBroadcastReceiver = new AudioPauseBroadcastReceiver();
            this.mContext.getApplicationContext().registerReceiver(this.mAudioPauseBroadcastReceiver, new IntentFilter("android.media.AUDIO_BECOMING_NOISY"));
            this.mServiceCommandBroadcastReceiver = new ServiceCommandBroadcastReceiver();
            this.mContext.getApplicationContext().registerReceiver(this.mServiceCommandBroadcastReceiver, new IntentFilter("com.android.music.musicservicecommand"), 2);
            this.mMediaButtonEventReceiverHolder.registerMediaButtonEventReceiver();
        }
        this.mIsReleased = false;
    }

    void release() {
        Toast toast = this.mToast;
        if (toast != null) {
            toast.cancel();
            this.mToast = null;
        }
        if (this.mVideoConfig.registerReceivers()) {
            MediaButtonEventReceiverHolder mediaButtonEventReceiverHolder = this.mMediaButtonEventReceiverHolder;
            if (mediaButtonEventReceiverHolder != null) {
                mediaButtonEventReceiverHolder.unregisterMediaButtonEventReceiver();
                this.mMediaButtonEventReceiverHolder = null;
            }
            if (this.mServiceCommandBroadcastReceiver != null) {
                this.mContext.getApplicationContext().unregisterReceiver(this.mServiceCommandBroadcastReceiver);
                this.mServiceCommandBroadcastReceiver = null;
            }
            if (this.mAudioPauseBroadcastReceiver != null) {
                this.mContext.getApplicationContext().unregisterReceiver(this.mAudioPauseBroadcastReceiver);
                this.mAudioPauseBroadcastReceiver = null;
            }
        }
        this.mVideoMetadata = null;
        this.mContext = null;
        this.mIsOnCreatedNotified = false;
        setStreamMute(false);
        this.mAudioFocusController.release();
        this.mAudioManager = null;
        this.mNotifier.setEnable(false);
        this.mPlayerHandler.removeCallbacksAndMessages(null);
        this.mPlayerHandler.obtainMessage(6).sendToTarget();
        this.mIsReleased = true;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isPlayOnAudioFocus() {
        return this.mPlayOnAudioFocus;
    }

    void setPlayOnAudioFocus(boolean z) {
        if (isReleased()) {
            return;
        }
        this.mPlayOnAudioFocus = z;
    }

    void startAudioFocusDelayTimeout() {
        if (isReleased()) {
            return;
        }
        this.mAudioFocusDelayTimeoutHandler.removeCallbacks(this.mAudioFocusDelayTimeoutRunnable);
        this.mAudioFocusDelayTimeoutHandler.postDelayed(this.mAudioFocusDelayTimeoutRunnable, 1000L);
    }

    int getPlayerControllerId() {
        return this.mPlayerControllerId;
    }

    boolean isReleased() {
        return this.mIsReleased;
    }

    int getWidth() {
        return this.mWidth;
    }

    int getHeight() {
        return this.mHeight;
    }

    boolean isOnCreatedNotified() {
        return this.mIsOnCreatedNotified;
    }

    void notifyOnCreated(VideoPlayerControllerListener videoPlayerControllerListener) {
        if (isReleased() || videoPlayerControllerListener == null) {
            return;
        }
        this.mNotifier.addListener(videoPlayerControllerListener);
        this.mIsOnCreatedNotified = true;
    }

    Capability getCapability() {
        return this.mCapability;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void play() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mPlaySpeed = 1.0f;
        this.mTaskHandler.sendTask(new PlayerServiceTask.PlayTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void pause() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.PauseTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void nextTrack() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.NextTrackTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void prevTrack() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.PrevTrackTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setPlaylistPosition(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetPlaylistPositionTask(this, this.mPlayerHandler, this.mAudioFocusController, i, surfaceHolderWrapper != null ? surfaceHolderWrapper.getSurfaceHolder() : null));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void stopWinding() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mPlaySpeed = 1.0f;
        this.mTaskHandler.sendTask(new PlayerServiceTask.StopWindingTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void togglePlayPause() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mPlaySpeed = 1.0f;
        this.mTaskHandler.sendTask(new PlayerServiceTask.TogglePlayPauseTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setProgressRefreshInterval(int i) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetProgressRefreshIntervalTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isPlaying() throws RemoteException {
        if (isReleased()) {
            return false;
        }
        return this.mIsPlaying;
    }

    void setIsPlaying(boolean z) {
        if (isReleased()) {
            return;
        }
        this.mIsPlaying = z;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isBuffering() throws RemoteException {
        return !isReleased() && this.mPlayerHandler.getCurrentState() == 9;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void startSeek() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.StartSeekTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void stopSeek() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.StopSeekTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void seekTo(int i) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SeekToTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setSubtitleDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetSubtitleDisplayTask(this, this.mPlayerHandler, this.mAudioFocusController, surfaceHolderWrapper != null ? surfaceHolderWrapper.getSurfaceHolder() : null));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setClosedCaptionDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetClosedCaptionDisplayTask(this, this.mPlayerHandler, this.mAudioFocusController, surfaceHolderWrapper != null ? surfaceHolderWrapper.getSurfaceHolder() : null));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void selectStreamAndReset(int i, int i2) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SelectStreamAndResetTask(this, this.mPlayerHandler, this.mAudioFocusController, i, i2));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void enableClosedCaption(boolean z) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.EnableClosedCaptionTask(this, this.mPlayerHandler, this.mAudioFocusController, z));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void requestStreamMetadata() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.RequestStreamMetadataTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void addListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
        if (isReleased() || videoPlayerControllerListener == null) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.AddListenerTask(this, this.mPlayerHandler, this.mAudioFocusController, this.mNotifier, videoPlayerControllerListener, new PlayerServiceTask.AddListenerTask.AddListenerCallback() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerController.3
            @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.AddListenerTask.AddListenerCallback
            public void onAddListenerCallback() {
                Message messageObtainMessage = VideoPlayerController.this.mMainThreadHandler.obtainMessage(111);
                messageObtainMessage.arg1 = VideoPlayerController.this.mPlayableRangePercent;
                VideoPlayerController.this.mMainThreadHandler.notifyEvent(messageObtainMessage);
            }
        }));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void removeListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
        if (isReleased() || videoPlayerControllerListener == null) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.RemoveListenerTask(this, this.mPlayerHandler, this.mAudioFocusController, this.mNotifier, videoPlayerControllerListener));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public VideoMetadata getVideoMetadata() throws RemoteException {
        return this.mVideoMetadata;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void removeVideoDisplay(int i) throws RemoteException {
        if (i != this.mClientId) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetVideoDisplayTask(this, this.mPlayerHandler, this.mAudioFocusController, null));
        this.mClientId = -1;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setVideoDisplay(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        if (isReleased()) {
            return;
        }
        if (surfaceHolderWrapper == null) {
            throw new IllegalArgumentException("Parameter should not be null.");
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetVideoDisplayTask(this, this.mPlayerHandler, this.mAudioFocusController, surfaceHolderWrapper.getSurfaceHolder()));
        this.mClientId = i;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public int getDuration() throws RemoteException {
        return this.mDuration;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean hasClosedCaption() throws RemoteException {
        return this.mHasClosedCaption;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public int getAudioSessionId() throws RemoteException {
        return this.mAudioSessionId;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setMute(boolean z) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetMuteTask(this, this.mPlayerHandler, this.mAudioFocusController, z));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setVideoScalingMode(int i) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetScalingTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public PlaylistSeed getPlaylistSeed() throws RemoteException {
        return this.mPlaylistSeed.copy();
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public float getPlaySpeed() throws RemoteException {
        return this.mPlaySpeed;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void requestVideoSize() throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.RequestVideoSizeTask(this, this.mNotifier));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void getCurrentPosition() {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.GetCurrentPositionTask(this, this.mPlayerHandler, this.mAudioFocusController));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void flashForward(int i) {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.FlashForwardTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void flashRewind(int i) {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.FlashRewindTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public VideoConfig getVideoConfig() throws RemoteException {
        return this.mVideoConfig;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setSubtitleVisibility(boolean z) {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.SetSubtitleVisibilityTask(this, this.mPlayerHandler, this.mAudioFocusController, z));
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public Intent getNowPlayingIntent() {
        MediaPlayerHandler mediaPlayerHandler;
        if (isReleased() || (mediaPlayerHandler = this.mPlayerHandler) == null) {
            return null;
        }
        return mediaPlayerHandler.getNowPlayingIntent();
    }

    public Intent getIntent() {
        return this.mIntent;
    }

    void mediaPlaybackControlAction(int i) throws RemoteException {
        if (isReleased()) {
            return;
        }
        this.mTaskHandler.sendTask(new PlayerServiceTask.MediaPlaybackControlActionTask(this, this.mPlayerHandler, this.mAudioFocusController, i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStreamMute(boolean z) {
        if (this.mIsStreamMute != z) {
            if (DeviceProperty.isMOrLater()) {
                MAPIWrapper.adjustStreamVolume(this.mAudioManager, z);
            } else {
                this.mAudioManager.setStreamMute(3, z);
            }
            this.mIsStreamMute = z;
        }
    }

    private final class InternalMediaButtonReceiver extends BroadcastReceiver {
        private final Runnable mDelayTask;
        private final Handler mHandler;
        private boolean mWinding;

        private InternalMediaButtonReceiver() {
            this.mHandler = new Handler(Looper.getMainLooper());
            this.mDelayTask = new Runnable() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerController.InternalMediaButtonReceiver.1
                @Override // java.lang.Runnable
                public void run() {
                    if (VideoPlayerController.this.isReleased()) {
                        return;
                    }
                    VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(9);
                    InternalMediaButtonReceiver.this.mWinding = false;
                }
            };
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if (intent.hasExtra(MediaButtonEventReceiver.EXTRA_KEY_ACTION) && intent.hasExtra(MediaButtonEventReceiver.EXTRA_KEY_CODE)) {
                int intExtra = intent.getIntExtra(MediaButtonEventReceiver.EXTRA_KEY_ACTION, -1);
                int intExtra2 = intent.getIntExtra(MediaButtonEventReceiver.EXTRA_KEY_CODE, -1);
                if (intExtra != 0) {
                    if (intExtra == 1) {
                        handleMediaKeyNextPrevUp(intExtra2);
                    }
                } else {
                    this.mHandler.removeCallbacks(this.mDelayTask);
                    if (handleMediaKeyNextPrevDown(intExtra2)) {
                        return;
                    }
                    handleMediaKeyDown(intExtra2);
                }
            }
        }

        private boolean handleMediaKeyNextPrevDown(int i) {
            if (VideoPlayerController.this.mMediaButtonControl.isEnableWinding()) {
                if (i == 89) {
                    if (this.mWinding) {
                        return false;
                    }
                    this.mWinding = true;
                    VideoPlayerController.this.mPlayerHandler.sendMessage(VideoPlayerController.this.mPlayerHandler.obtainMessage(8, new Object[]{Float.valueOf(-10.0f), true, Boolean.valueOf(VideoPlayerController.this.mPlayerHandler.getCurrentState() == 3)}));
                    return true;
                }
                if (i == 90) {
                    if (this.mWinding) {
                        return false;
                    }
                    this.mWinding = true;
                    VideoPlayerController.this.mPlayerHandler.sendMessage(VideoPlayerController.this.mPlayerHandler.obtainMessage(7, new Object[]{Float.valueOf(10.0f), true, Boolean.valueOf(VideoPlayerController.this.mPlayerHandler.getCurrentState() == 3)}));
                    return true;
                }
            }
            if (i == 87) {
                VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(20);
                return true;
            }
            if (i != 88) {
                return false;
            }
            VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(21);
            return true;
        }

        private boolean handleMediaKeyNextPrevUp(int i) {
            if (!VideoPlayerController.this.mMediaButtonControl.isEnableWinding()) {
                return false;
            }
            if (i != 89 && i != 90) {
                return false;
            }
            this.mHandler.removeCallbacks(this.mDelayTask);
            this.mHandler.postDelayed(this.mDelayTask, VideoPlayerController.KEY_REPEAT_MAX_TIME);
            return true;
        }

        private void handleMediaKeyDown(int i) {
            if (i != 79 && i != 85) {
                if (i != 86) {
                    if (i == 126) {
                        VideoPlayerController.this.mPlaySpeed = 1.0f;
                        VideoPlayerServiceTaskHandler videoPlayerServiceTaskHandler = VideoPlayerController.this.mTaskHandler;
                        VideoPlayerController videoPlayerController = VideoPlayerController.this;
                        videoPlayerServiceTaskHandler.sendTask(new PlayerServiceTask.PlayTask(videoPlayerController, videoPlayerController.mPlayerHandler, VideoPlayerController.this.mAudioFocusController));
                        return;
                    }
                    if (i != 127) {
                        return;
                    }
                }
                VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
                return;
            }
            if (VideoPlayerController.this.mPlayerHandler.getCurrentState() == 3 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 9 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 13 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 11 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 12 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 10) {
                VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
                return;
            }
            if (VideoPlayerController.this.mPlayerHandler.getCurrentState() == 4 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 15 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 14 || VideoPlayerController.this.mPlayerHandler.getCurrentState() == 2) {
                VideoPlayerController.this.mPlaySpeed = 1.0f;
                VideoPlayerServiceTaskHandler videoPlayerServiceTaskHandler2 = VideoPlayerController.this.mTaskHandler;
                VideoPlayerController videoPlayerController2 = VideoPlayerController.this;
                videoPlayerServiceTaskHandler2.sendTask(new PlayerServiceTask.PlayTask(videoPlayerController2, videoPlayerController2.mPlayerHandler, VideoPlayerController.this.mAudioFocusController));
            }
        }
    }

    private class MainThreadHandler extends Handler {
        public MainThreadHandler(Looper looper) {
            super(looper);
        }

        @Override // android.os.Handler
        public void handleMessage(Message message) {
            notifyEvent(message);
            if (message.what == 110) {
                if (VideoPlayerController.this.mNotifier != null) {
                    VideoPlayerController.this.mNotifier.forceNotifiyOnRelease();
                }
                VideoPlayerController.this.mAudioFocusController.release();
                VideoPlayerController.this.mPlayerHandler.getLooper().quit();
                try {
                    VideoPlayerController.this.mPlayerHandler.getLooper().getThread().join(1500L);
                } catch (InterruptedException unused) {
                    VideoPlayerController.this.mPlayerHandler.getLooper().getThread().isInterrupted();
                }
                VideoPlayerController.this.mPlayableRangePercent = -1;
                VideoPlayerController.this.mPlayerHandler = null;
                VideoPlayerController.this.mMainThreadHandler.removeCallbacksAndMessages(null);
                VideoPlayerController.this.mMainThreadHandler = null;
                VideoPlayerController.this.mNotifier = null;
            }
            super.handleMessage(message);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void notifyEvent(Message message) {
            if (VideoPlayerController.this.mNotifier == null || VideoPlayerController.this.mNotifier.isListenerEmpty()) {
                return;
            }
            Bundle data = message.getData();
            int i = message.what;
            if (i == 18) {
                VideoPlayerController.this.mDuration = message.arg1;
                VideoPlayerController.this.mNotifier.notifyOnDurationChanged(VideoPlayerController.this.mDuration);
            }
            if (i == 109) {
                VideoPlayerController.this.mIsPlaying = false;
                VideoPlayerController.this.mPlaySpeed = 1.0f;
                VideoPlayerController.this.mPlayableRangePercent = -1;
                VideoPlayerController.this.mNotifier.notifyOnPlaybackFinished();
                return;
            }
            if (i == 111) {
                VideoPlayerController.this.mNotifier.notifyOnPlayableRangeUpdated(message.arg1);
                VideoPlayerController.this.mPlayableRangePercent = message.arg1;
                return;
            }
            if (i == 112) {
                if (data != null) {
                    VideoPlayerController.this.mNotifier.notifyOnRequestStreamMetadataCompleted((StreamMetadata) data.getParcelable(MediaPlayerHandler.BUNDLE_STREAM_META_DATA));
                    return;
                }
                return;
            }
            switch (i) {
                case 100:
                    VideoPlayerController.this.mIsPlaying = false;
                    VideoPlayerController.this.mPlaySpeed = 1.0f;
                    VideoPlayerController.this.mNotifier.notifyOnPlaybackError(data);
                    break;
                case 101:
                    if (data != null) {
                        VideoMetadata videoMetadata = getVideoMetadata(data);
                        VideoPlayerController.this.mVideoMetadata = videoMetadata;
                        VideoPlayerController.this.mDuration = data.getInt(MediaPlayerHandler.BUNDLE_DURATION);
                        VideoPlayerController.this.mAudioSessionId = data.getInt(MediaPlayerHandler.BUNDLE_AUDIO_SESSION_ID);
                        VideoPlayerController.this.mHasClosedCaption = data.getBoolean(MediaPlayerHandler.BUNDLE_HAS_CLOSED_CAPTION);
                        VideoPlayerController.this.mNotifier.notifyOnPlaybackReady(videoMetadata, false, VideoPlayerController.this.mHasClosedCaption, VideoPlayerController.this.mAudioSessionId, VideoPlayerController.this.mDuration);
                    }
                    break;
                case 102:
                    VideoPlayerController.this.mIsPlaying = true;
                    VideoPlayerController.this.mNotifier.notifyOnPlaybackStarted();
                    break;
                case 103:
                    VideoPlayerController.this.mIsPlaying = false;
                    VideoPlayerController.this.mPlaySpeed = 1.0f;
                    VideoPlayerController.this.mNotifier.notifyOnPlaybackPaused();
                    VideoPlayerController.this.mAudioFocusController.setPlaying(VideoPlayerController.this.mIsPlaying);
                    break;
                case 104:
                    VideoPlayerController.this.mNotifier.notifyOnBuffering();
                    break;
                case 105:
                    VideoPlayerController.this.mNotifier.notifyOnProgressUpdated(message.arg1);
                    break;
                case 106:
                    VideoPlayerController.this.mNotifier.notifyOnLoadingVideo();
                    break;
                case 107:
                    VideoPlayerController.this.mWidth = message.arg1;
                    VideoPlayerController.this.mHeight = message.arg2;
                    VideoPlayerController.this.mNotifier.notifyOnVideoSizeChanged(VideoPlayerController.this.mWidth, VideoPlayerController.this.mHeight);
                    break;
                default:
                    switch (i) {
                        case 114:
                            VideoPlayerController.this.mNotifier.notifyOnTrackChangeStarted();
                            break;
                        case 115:
                            VideoMetadata videoMetadata2 = getVideoMetadata(data);
                            VideoPlayerController.this.mVideoMetadata = videoMetadata2;
                            if (videoMetadata2 != null && videoMetadata2.getTrackNumber() >= 0) {
                                PlaylistSeedParams params = VideoPlayerController.this.mPlaylistSeed.getParams();
                                Uri contentUri = videoMetadata2.getContentUri();
                                params.updateStartPosition(videoMetadata2.getTrackNumber(), videoMetadata2.getDatabaseId(), contentUri != null ? MediaUtils.getDisplayNameMediaItem(VideoPlayerController.this.mContext, contentUri) : null);
                            }
                            VideoPlayerController.this.mNotifier.notifyOnTrackChanged(videoMetadata2);
                            break;
                        case 116:
                            VideoPlayerController.this.mIsPlaying = true;
                            Object[] objArr = (Object[]) message.obj;
                            VideoPlayerController.this.mNotifier.notifyOnStartWinding(((Float) objArr[0]).floatValue(), ((Boolean) objArr[1]).booleanValue());
                            break;
                        case 117:
                            VideoPlayerController.this.mAudioFocusController.setPlaying(VideoPlayerController.this.mIsPlaying);
                            VideoPlayerController.this.mNotifier.notifyOnStopWinding();
                            break;
                        case 118:
                            VideoMetadata videoMetadata3 = getVideoMetadata(data);
                            VideoPlayerController.this.mVideoMetadata = videoMetadata3;
                            VideoPlayerController.this.mNotifier.notifyOnMetadataUpdated(videoMetadata3);
                            break;
                        case 119:
                            VideoPlayerController.this.mNotifier.notifyOnWinding();
                            break;
                        case 120:
                            VideoPlayerController.this.mNotifier.notifyOnWinding();
                            break;
                        case MediaPlayerHandler.MSG_MEDIA_INFO /* 121 */:
                            VideoPlayerController.this.mNotifier.notifyOnInfo(message.arg1, message.arg2);
                            break;
                        case MediaPlayerHandler.MSG_GET_CURRENT_POSITION_COMPLETED /* 122 */:
                            VideoPlayerController.this.mNotifier.notifyOnProgressUpdated(message.arg1);
                            break;
                        case MediaPlayerHandler.MSG_STOP_SEEK /* 123 */:
                            VideoPlayerController.this.mNotifier.notifyOnStopSeek(message.arg1);
                            break;
                        case MediaPlayerHandler.MSG_FLASH_COMPLETED /* 124 */:
                            VideoPlayerController.this.mNotifier.notifyOnFlashCompleted(message.arg1, message.arg2 > 0);
                            break;
                        case MediaPlayerHandler.MSG_ON_MEDIA_PLAYBACK_CONTROL_ACTION /* 125 */:
                            VideoPlayerController.this.mNotifier.notifyOnMediaPlaybackControlAction(message.arg1);
                            break;
                    }
                    break;
            }
        }

        private VideoMetadata getVideoMetadata(Bundle bundle) {
            VideoMetadata videoMetadata = (VideoMetadata) bundle.getParcelable(MediaPlayerHandler.BUNDLE_VIDEO_META_DATA);
            if (videoMetadata != null) {
                return videoMetadata;
            }
            Logger.m70w("Failed to create VideoData object");
            return new VideoMetadata();
        }
    }

    void showAudioErrorToast() {
        Toast toast = this.mToast;
        if (toast != null) {
            toast.cancel();
            this.mToast = null;
        }
        Toast toastMakeText = Toast.makeText(this.mContext, C0686R.string.video_playback_error_generic_failure_txt, 0);
        this.mToast = toastMakeText;
        toastMakeText.show();
    }

    private final class AudioPauseBroadcastReceiver extends BroadcastReceiver {
        private AudioPauseBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("android.media.AUDIO_BECOMING_NOISY".equals(intent.getAction())) {
                VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
                VideoPlayerController.this.setStreamMute(false);
            }
        }
    }

    private final class ServiceCommandBroadcastReceiver extends BroadcastReceiver {
        private ServiceCommandBroadcastReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("com.android.music.musicservicecommand".equals(intent.getAction()) && "pause".equals(intent.getStringExtra("command"))) {
                VideoPlayerController.this.mPlayerHandler.sendEmptyMessage(3);
            }
        }
    }

    private static class MediaButtonEventReceiverHolder {
        private final AudioManager mAudioManager;
        private final Context mContext;
        private final InternalMediaButtonReceiver mInternalMediaButtonReceiver;
        private final MediaPlaybackController mMediaPlaybackController;
        private boolean mRegistered;

        private MediaButtonEventReceiverHolder(Context context, AudioManager audioManager, MediaPlaybackController mediaPlaybackController, InternalMediaButtonReceiver internalMediaButtonReceiver) {
            if (context == null || audioManager == null || mediaPlaybackController == null || internalMediaButtonReceiver == null) {
                throw new IllegalArgumentException("invalid parameters");
            }
            this.mContext = context;
            this.mAudioManager = audioManager;
            this.mMediaPlaybackController = mediaPlaybackController;
            this.mInternalMediaButtonReceiver = internalMediaButtonReceiver;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void registerMediaButtonEventReceiver() {
            if (!this.mRegistered) {
                this.mMediaPlaybackController.register(this.mAudioManager);
                LocalBroadcastManager.getInstance(this.mContext).registerReceiver(this.mInternalMediaButtonReceiver, new IntentFilter(MediaButtonEventReceiver.ACTION_MEDIA_BUTTON));
                this.mRegistered = true;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public synchronized void unregisterMediaButtonEventReceiver() {
            if (this.mRegistered) {
                this.mMediaPlaybackController.unregister(this.mAudioManager);
                LocalBroadcastManager.getInstance(this.mContext).unregisterReceiver(this.mInternalMediaButtonReceiver);
                this.mRegistered = false;
            }
        }
    }
}
