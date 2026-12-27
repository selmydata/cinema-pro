package com.sonyericsson.album.video.player.service;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.HandlerThread;
import android.os.RemoteException;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.VideoPerformanceReporter;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.Capability;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.controller.AudioFocusController;
import com.sonyericsson.album.video.player.controller.MediaButtonControl;
import com.sonyericsson.album.video.player.controller.MediaPlayerHandler;
import com.sonyericsson.album.video.player.controller.SetDisplaySafeCaller;
import com.sonyericsson.album.video.player.controller.VideoConfig;
import com.sonyericsson.mediaproxy.player.IPlayer;
import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
abstract class PlayerServiceTask {
    abstract boolean execute();

    abstract void onPostExecute();

    PlayerServiceTask() {
    }

    static class AttachTask extends PlayerServiceTask {
        private VideoPlayerController mController;
        private final VideoPlayerControllerHolder mControllerHolder;
        private final VideoPlayerServiceListenerNotifier mListenerNotifier;
        private final VideoPlayerServiceListener mServiceListener;

        AttachTask(VideoPlayerControllerHolder videoPlayerControllerHolder, VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerServiceListenerNotifier videoPlayerServiceListenerNotifier) {
            if (videoPlayerControllerHolder == null || videoPlayerServiceListener == null || videoPlayerServiceListenerNotifier == null) {
                throw new IllegalArgumentException("Input parameters should not be null.");
            }
            this.mControllerHolder = videoPlayerControllerHolder;
            this.mServiceListener = videoPlayerServiceListener;
            this.mListenerNotifier = videoPlayerServiceListenerNotifier;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            this.mController = this.mControllerHolder.getPlayerController();
            this.mListenerNotifier.addListener(this.mServiceListener);
            return true;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        public void onPostExecute() {
            VideoPlayerController videoPlayerController = this.mController;
            if (videoPlayerController == null) {
                this.mListenerNotifier.notifyOnAttachError(this.mServiceListener);
                this.mListenerNotifier.removeListener(this.mServiceListener);
            } else {
                this.mListenerNotifier.notifyOnAttached(this.mServiceListener, videoPlayerController);
            }
        }
    }

    static class CreateTask extends PlayerServiceTask {
        private int mAudioSessionId;
        private final CallbackListener mCallback;
        private volatile boolean mCanceled;
        private final Capability mCapability;
        private final Context mContext;
        private VideoPlayerController mController;
        private final VideoPlayerControllerHolder mControllerHolder;
        private final VideoPlayerControllerListener mControllerListener;
        private final CountDownLatch mCountDownLatch;
        private int mDuration;
        private boolean mHasClosedCaption;
        private boolean mHasSubtitle;
        private final Intent mIntent;
        private volatile boolean mIsCreateError;
        private final boolean mIsPauseBeforeSeek;
        private final boolean mIsPlayingOnDevice;
        private final VideoPlayerControllerListener mListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.service.PlayerServiceTask.CreateTask.1
            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) {
                CreateTask.this.mVideoMetadata = videoMetadata;
                CreateTask.this.mHasSubtitle = z;
                CreateTask.this.mHasClosedCaption = z2;
                CreateTask.this.mAudioSessionId = i;
                CreateTask.this.mDuration = i2;
                CreateTask.this.mCountDownLatch.countDown();
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackError(Bundle bundle) {
                CreateTask.this.mIsCreateError = true;
                CreateTask.this.mPlaybackErrorInfo = bundle;
                CreateTask.this.mCountDownLatch.countDown();
            }
        };
        private final MediaButtonControl mMediaButtonControl;
        private final MediaPlaybackController mMediaPlaybackController;
        private Bundle mPlaybackErrorInfo;
        private final PlaylistSeed mPlaylistSeed;
        private final VideoPlayerServiceListener mServiceListener;
        private final VideoPlayerServiceListenerNotifier mServiceListenerNotifier;
        private final SetDisplaySafeCaller mSetDisplaySafeCaller;
        private final VideoPlayerServiceTaskHandler mTaskHandler;
        private final VideoConfig mVideoConfig;
        private VideoMetadata mVideoMetadata;

        interface CallbackListener {
            void onExecuteDone();
        }

        CreateTask(Context context, VideoPlayerControllerHolder videoPlayerControllerHolder, VideoPlayerServiceTaskHandler videoPlayerServiceTaskHandler, PlaylistSeed playlistSeed, VideoConfig videoConfig, VideoPlayerControllerListener videoPlayerControllerListener, VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerServiceListenerNotifier videoPlayerServiceListenerNotifier, boolean z, boolean z2, MediaButtonControl mediaButtonControl, Capability capability, MediaPlaybackController mediaPlaybackController, SurfaceHolder surfaceHolder, CallbackListener callbackListener, Intent intent) {
            if (context == null || videoPlayerControllerHolder == null || videoPlayerServiceTaskHandler == null || playlistSeed == null || videoConfig == null || videoPlayerServiceListener == null || videoPlayerServiceListenerNotifier == null || mediaButtonControl == null || mediaPlaybackController == null || callbackListener == null || intent == null) {
                throw new IllegalArgumentException("Input parameters should not be null.");
            }
            this.mContext = context;
            this.mControllerHolder = videoPlayerControllerHolder;
            this.mTaskHandler = videoPlayerServiceTaskHandler;
            this.mPlaylistSeed = playlistSeed;
            this.mVideoConfig = videoConfig;
            this.mControllerListener = videoPlayerControllerListener;
            this.mServiceListener = videoPlayerServiceListener;
            this.mServiceListenerNotifier = videoPlayerServiceListenerNotifier;
            this.mIsPlayingOnDevice = z;
            this.mIsPauseBeforeSeek = z2;
            this.mMediaButtonControl = mediaButtonControl;
            this.mCountDownLatch = new CountDownLatch(1);
            this.mCapability = capability;
            this.mMediaPlaybackController = mediaPlaybackController;
            this.mSetDisplaySafeCaller = new SetDisplaySafeCaller(surfaceHolder);
            this.mCallback = callbackListener;
            this.mIntent = intent;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            VideoPerformanceReporter.printElapsedTime(VideoPerformanceReporter.Trace.CREATE_TASK);
            VideoPlayerController playerController = this.mControllerHolder.getPlayerController();
            if (playerController != null) {
                playerController.release();
                this.mControllerHolder.setPlayerController(null);
            }
            VideoPlayerController videoPlayerController = new VideoPlayerController(this.mTaskHandler);
            this.mController = videoPlayerController;
            videoPlayerController.init(this.mContext, this.mPlaylistSeed, this.mVideoConfig, this.mListener, this.mIsPlayingOnDevice, this.mIsPauseBeforeSeek, this.mMediaButtonControl, this.mSetDisplaySafeCaller, this.mCapability, this.mMediaPlaybackController, this.mIntent);
            try {
                this.mCountDownLatch.await();
            } catch (InterruptedException unused) {
                this.mIsCreateError = true;
            }
            if (this.mCanceled) {
                this.mIsCreateError = true;
            }
            this.mServiceListenerNotifier.addListener(this.mServiceListener);
            if (this.mIsCreateError) {
                this.mController.release();
                this.mController = null;
                return true;
            }
            this.mControllerHolder.setPlayerController(this.mController);
            return true;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        public void onPostExecute() {
            if (this.mIsCreateError) {
                this.mCallback.onExecuteDone();
                this.mServiceListenerNotifier.notifyOnCreateError(this.mServiceListener, this.mPlaybackErrorInfo);
                return;
            }
            try {
                this.mController.removeListener(this.mListener);
            } catch (RemoteException unused) {
            }
            this.mCallback.onExecuteDone();
            this.mServiceListenerNotifier.notifyOnCreated(this.mServiceListener, this.mController, this.mControllerListener);
            this.mServiceListenerNotifier.notifyOnChanged(this.mServiceListener, this.mController);
            notifyOnPlaybackReady();
        }

        private void notifyOnPlaybackReady() {
            try {
                this.mControllerHolder.getPlayerControllerListener().onPlaybackReady(this.mVideoMetadata, this.mHasSubtitle, this.mHasClosedCaption, this.mAudioSessionId, this.mDuration);
            } catch (RemoteException e) {
                Logger.m66e("onPlaybackReady: " + e);
            }
        }

        void cancel() {
            this.mCanceled = true;
            this.mCountDownLatch.countDown();
        }
    }

    static class DetachTask extends PlayerServiceTask {
        private final VideoPlayerControllerHolder mControllerHolder;
        private final VideoPlayerServiceListenerNotifier mListenerNotifier;
        private boolean mPlayerReleased = false;
        private final OnPlayerReleasedListener mPlayerReleasedListener;
        private final VideoPlayerServiceListener mServiceListener;

        DetachTask(VideoPlayerControllerHolder videoPlayerControllerHolder, VideoPlayerServiceListener videoPlayerServiceListener, VideoPlayerServiceListenerNotifier videoPlayerServiceListenerNotifier, OnPlayerReleasedListener onPlayerReleasedListener) {
            if (videoPlayerControllerHolder == null || videoPlayerServiceListener == null || videoPlayerServiceListenerNotifier == null || onPlayerReleasedListener == null) {
                throw new IllegalArgumentException("Input parameters should not be null.");
            }
            this.mControllerHolder = videoPlayerControllerHolder;
            this.mServiceListener = videoPlayerServiceListener;
            this.mListenerNotifier = videoPlayerServiceListenerNotifier;
            this.mPlayerReleasedListener = onPlayerReleasedListener;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            this.mListenerNotifier.removeListener(this.mServiceListener);
            VideoPlayerController playerController = this.mControllerHolder.getPlayerController();
            if (playerController == null) {
                return true;
            }
            if (isAttached(this.mListenerNotifier) || !PlayerServiceTask.releasePlayer(playerController, false)) {
                return false;
            }
            this.mPlayerReleased = true;
            this.mControllerHolder.setPlayerController(null);
            return true;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        public void onPostExecute() {
            OnPlayerReleasedListener onPlayerReleasedListener;
            if (!this.mPlayerReleased || (onPlayerReleasedListener = this.mPlayerReleasedListener) == null) {
                return;
            }
            onPlayerReleasedListener.onReleased();
        }
    }

    static class ReleaseTask extends PlayerServiceTask {
        private final VideoPlayerControllerHolder mControllerHolder;
        private final boolean mIsForceRelease;
        private final VideoPlayerServiceListenerNotifier mListenerNotifier;
        private boolean mPlayerReleased = false;
        private final OnPlayerReleasedListener mPlayerReleasedListener;

        ReleaseTask(VideoPlayerControllerHolder videoPlayerControllerHolder, boolean z, OnPlayerReleasedListener onPlayerReleasedListener, VideoPlayerServiceListenerNotifier videoPlayerServiceListenerNotifier) {
            if (videoPlayerControllerHolder == null || onPlayerReleasedListener == null || videoPlayerServiceListenerNotifier == null) {
                throw new IllegalArgumentException("OnReleaseListener should not be null.");
            }
            this.mControllerHolder = videoPlayerControllerHolder;
            this.mIsForceRelease = z;
            this.mPlayerReleasedListener = onPlayerReleasedListener;
            this.mListenerNotifier = videoPlayerServiceListenerNotifier;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            VideoPlayerController playerController = this.mControllerHolder.getPlayerController();
            if (playerController == null) {
                return true;
            }
            if (isAttached(this.mListenerNotifier) || !PlayerServiceTask.releasePlayer(playerController, this.mIsForceRelease)) {
                return false;
            }
            this.mPlayerReleased = true;
            this.mControllerHolder.setPlayerController(null);
            return true;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        public void onPostExecute() {
            OnPlayerReleasedListener onPlayerReleasedListener;
            if (!this.mPlayerReleased || (onPlayerReleasedListener = this.mPlayerReleasedListener) == null) {
                return;
            }
            onPlayerReleasedListener.onReleased();
        }
    }

    static abstract class PlayerControllerTask extends PlayerServiceTask {
        private final AudioFocusController mAudioFocusController;
        private final VideoPlayerController mController;
        private final MediaPlayerHandler mPlayerHandler;

        abstract void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController);

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        void onPostExecute() {
        }

        PlayerControllerTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            this.mController = videoPlayerController;
            this.mAudioFocusController = audioFocusController;
            this.mPlayerHandler = mediaPlayerHandler;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            if (this.mController.isReleased()) {
                return false;
            }
            execute(this.mController, this.mPlayerHandler, this.mAudioFocusController);
            return false;
        }
    }

    static class PlayTask extends PlayerControllerTask {
        PlayTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            AudioFocusController.SetResult playing = audioFocusController.setPlaying(true);
            if (playing == AudioFocusController.SetResult.SET_OK) {
                videoPlayerController.setIsPlaying(true);
                mediaPlayerHandler.sendEmptyMessage(2);
            } else if (playing == AudioFocusController.SetResult.SET_FAILED) {
                mediaPlayerHandler.sendEmptyMessage(3);
                videoPlayerController.showAudioErrorToast();
            } else if (playing == AudioFocusController.SetResult.SET_DELAYED) {
                videoPlayerController.setPlayOnAudioFocus(true);
                videoPlayerController.startAudioFocusDelayTimeout();
            }
        }
    }

    static class PauseTask extends PlayerControllerTask {
        PauseTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(3);
        }
    }

    static class NextTrackTask extends PlayerControllerTask {
        NextTrackTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(20);
        }
    }

    static class PrevTrackTask extends PlayerControllerTask {
        PrevTrackTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(21);
        }
    }

    static class SetPlaylistPositionTask extends PlayerControllerTask {
        private final SetDisplaySafeCaller mCaller;
        private final int mPosition;

        SetPlaylistPositionTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i, SurfaceHolder surfaceHolder) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mPosition = i;
            this.mCaller = new SetDisplaySafeCaller(surfaceHolder);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(24, this.mPosition, 0, this.mCaller));
        }
    }

    static class StopWindingTask extends PlayerControllerTask {
        StopWindingTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(9);
        }
    }

    static class TogglePlayPauseTask extends PlayerControllerTask {
        TogglePlayPauseTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            if (mediaPlayerHandler.getCurrentState() == 3 || mediaPlayerHandler.getCurrentState() == 13 || mediaPlayerHandler.getCurrentState() == 12) {
                mediaPlayerHandler.sendEmptyMessage(3);
                return;
            }
            if (mediaPlayerHandler.getCurrentState() == 4 || mediaPlayerHandler.getCurrentState() == 15 || mediaPlayerHandler.getCurrentState() == 14 || mediaPlayerHandler.getCurrentState() == 2 || mediaPlayerHandler.getCurrentState() == 20) {
                AudioFocusController.SetResult playing = audioFocusController.setPlaying(true);
                if (playing == AudioFocusController.SetResult.SET_OK) {
                    mediaPlayerHandler.sendEmptyMessage(2);
                    return;
                }
                if (playing == AudioFocusController.SetResult.SET_FAILED) {
                    mediaPlayerHandler.sendEmptyMessage(3);
                    videoPlayerController.showAudioErrorToast();
                } else if (playing == AudioFocusController.SetResult.SET_DELAYED) {
                    videoPlayerController.setPlayOnAudioFocus(true);
                    videoPlayerController.startAudioFocusDelayTimeout();
                }
            }
        }
    }

    static class SetProgressRefreshIntervalTask extends PlayerControllerTask {
        private final int mInterval;

        SetProgressRefreshIntervalTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mInterval = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(113, this.mInterval, 0));
        }
    }

    static class StartSeekTask extends PlayerControllerTask {
        StartSeekTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(14);
        }
    }

    static class StopSeekTask extends PlayerControllerTask {
        StopSeekTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(15);
        }
    }

    static class SeekToTask extends PlayerControllerTask {
        private final int mMsec;

        SeekToTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mMsec = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(4, this.mMsec, 0));
        }
    }

    static class SetSubtitleDisplayTask extends PlayerControllerTask {
        private final SurfaceHolder mHolder;

        SetSubtitleDisplayTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, SurfaceHolder surfaceHolder) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mHolder = surfaceHolder;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(12, this.mHolder));
        }
    }

    static class SetClosedCaptionDisplayTask extends PlayerControllerTask {
        private final SurfaceHolder mHolder;

        SetClosedCaptionDisplayTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, SurfaceHolder surfaceHolder) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mHolder = surfaceHolder;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(18, this.mHolder));
        }
    }

    static class SelectStreamAndResetTask extends PlayerControllerTask {
        private final int mIndex;
        private final int mStreamTypeVal;

        SelectStreamAndResetTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i, int i2) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mStreamTypeVal = i;
            this.mIndex = i2;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(13, this.mIndex, 0, convStreamType(this.mStreamTypeVal)));
        }

        private static IPlayer.StreamType convStreamType(int i) {
            return i == 1 ? IPlayer.StreamType.Subtitle : IPlayer.StreamType.Audio;
        }
    }

    static class EnableClosedCaptionTask extends PlayerControllerTask {
        private final boolean mEnable;

        EnableClosedCaptionTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, boolean z) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mEnable = z;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(17, Boolean.valueOf(this.mEnable)));
        }
    }

    static class RequestStreamMetadataTask extends PlayerControllerTask {
        RequestStreamMetadataTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(16);
        }
    }

    static class GetCurrentPositionTask extends PlayerControllerTask {
        GetCurrentPositionTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendEmptyMessage(25);
        }
    }

    static class SetVideoDisplayTask extends PlayerControllerTask {
        private final SetDisplaySafeCaller mCaller;

        SetVideoDisplayTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, SurfaceHolder surfaceHolder) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mCaller = new SetDisplaySafeCaller(surfaceHolder);
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(19, this.mCaller));
        }
    }

    static class SetMuteTask extends PlayerControllerTask {
        private final boolean mEnable;

        SetMuteTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, boolean z) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mEnable = z;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            if (audioFocusController.setMute(this.mEnable)) {
                mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(22, Boolean.valueOf(this.mEnable)));
            }
        }
    }

    static class SetScalingTask extends PlayerControllerTask {
        private final int mMode;

        SetScalingTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mMode = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(23, this.mMode, 0));
        }
    }

    static class AddListenerTask extends PlayerControllerTask {
        private final AddListenerCallback mCallback;
        private final VideoPlayerControllerListener mListener;
        private final VideoPlayerControllerListenerNotifier mNotifier;

        interface AddListenerCallback {
            void onAddListenerCallback();
        }

        AddListenerTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, VideoPlayerControllerListenerNotifier videoPlayerControllerListenerNotifier, VideoPlayerControllerListener videoPlayerControllerListener, AddListenerCallback addListenerCallback) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mNotifier = videoPlayerControllerListenerNotifier;
            this.mListener = videoPlayerControllerListener;
            this.mCallback = addListenerCallback;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            this.mNotifier.addListener(this.mListener);
            this.mCallback.onAddListenerCallback();
        }
    }

    static class RemoveListenerTask extends PlayerControllerTask {
        private final VideoPlayerControllerListener mListener;
        private final VideoPlayerControllerListenerNotifier mNotifier;

        RemoveListenerTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, VideoPlayerControllerListenerNotifier videoPlayerControllerListenerNotifier, VideoPlayerControllerListener videoPlayerControllerListener) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mNotifier = videoPlayerControllerListenerNotifier;
            this.mListener = videoPlayerControllerListener;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            this.mNotifier.removeListener(this.mListener);
        }
    }

    static class DestroyTask extends PlayerServiceTask {
        private final VideoPlayerControllerHolder mControllerHolder;
        private final HandlerThread mHandlerThread;

        DestroyTask(VideoPlayerControllerHolder videoPlayerControllerHolder, HandlerThread handlerThread) {
            this.mControllerHolder = videoPlayerControllerHolder;
            this.mHandlerThread = handlerThread;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            VideoPlayerController playerController = this.mControllerHolder.getPlayerController();
            if (playerController != null && PlayerServiceTask.releasePlayer(playerController, true)) {
                this.mControllerHolder.setPlayerController(null);
            }
            return true;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        void onPostExecute() {
            this.mHandlerThread.quit();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Code restructure failed: missing block: B:7:0x000a, code lost:
    
        if ((!r3.isPlaying()) != false) goto L11;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static boolean releasePlayer(VideoPlayerController videoPlayerController, boolean z) {
        if (videoPlayerController != null) {
            if (!z) {
                try {
                } catch (RemoteException e) {
                    Logger.m66e("isPlaying() is failed. " + e.getMessage());
                }
            }
            videoPlayerController.release();
            return true;
        }
        return false;
    }

    static class RequestVideoSizeTask extends PlayerServiceTask {
        private final VideoPlayerController mController;
        private final VideoPlayerControllerListenerNotifier mNotifier;

        RequestVideoSizeTask(VideoPlayerController videoPlayerController, VideoPlayerControllerListenerNotifier videoPlayerControllerListenerNotifier) {
            this.mController = videoPlayerController;
            this.mNotifier = videoPlayerControllerListenerNotifier;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        boolean execute() {
            return !this.mController.isReleased();
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask
        void onPostExecute() {
            this.mNotifier.notifyOnRequestVideoSize(this.mController.getWidth(), this.mController.getHeight());
        }
    }

    static class FlashForwardTask extends PlayerControllerTask {
        private final int mSpan;

        FlashForwardTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mSpan = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(26, this.mSpan, 0));
        }
    }

    static class FlashRewindTask extends PlayerControllerTask {
        private final int mSpan;

        FlashRewindTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mSpan = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(27, this.mSpan, 0));
        }
    }

    static class MediaPlaybackControlActionTask extends PlayerControllerTask {
        private final int mAction;

        MediaPlaybackControlActionTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, int i) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mAction = i;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(28, this.mAction, 0));
        }
    }

    static class SetSubtitleVisibilityTask extends PlayerControllerTask {
        private final boolean mVisible;

        SetSubtitleVisibilityTask(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController, boolean z) {
            super(videoPlayerController, mediaPlayerHandler, audioFocusController);
            this.mVisible = z;
        }

        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.PlayerControllerTask
        void execute(VideoPlayerController videoPlayerController, MediaPlayerHandler mediaPlayerHandler, AudioFocusController audioFocusController) {
            mediaPlayerHandler.sendMessage(mediaPlayerHandler.obtainMessage(29, Boolean.valueOf(this.mVisible)));
        }
    }

    static boolean isAttached(VideoPlayerServiceListenerNotifier videoPlayerServiceListenerNotifier) {
        return !videoPlayerServiceListenerNotifier.isListenerEmpty();
    }
}
