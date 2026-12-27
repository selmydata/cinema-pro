package com.sonyericsson.album.video.player.service;

import android.app.Service;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.RemoteException;
import android.text.TextUtils;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.Capability;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.controller.MediaButtonControl;
import com.sonyericsson.album.video.player.controller.VideoConfig;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerService extends Service {
    private PlayerServiceTask.CreateTask mCreateTask;
    private int mCurrentPosition;
    private int mDuration;
    private HandlerThread mHandlerThread;
    private boolean mIsBind;
    private MediaPlaybackController mMediaPlaybackController;
    private VideoPlayerServiceTaskHandler mTaskHandler;
    private VideoPlayerControllerHolder mVideoPlayerControllerHolder;
    private VideoPlayerServiceListenerNotifier mServiceListenerNotifier = new VideoPlayerServiceListenerNotifier();
    private final PlaylistSeedHolder mPlaylistSeedHolder = new PlaylistSeedHolder();
    private final PlayerServiceTask.CreateTask.CallbackListener mCallback = new PlayerServiceTask.CreateTask.CallbackListener() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerService.1
        @Override // com.sonyericsson.album.video.player.service.PlayerServiceTask.CreateTask.CallbackListener
        public void onExecuteDone() {
            synchronized (VideoPlayerService.this.mBinder) {
                VideoPlayerService.this.mCreateTask = null;
            }
        }
    };
    private final OnPlayerReleasedListener mOnPlayerReleasedListener = new OnPlayerReleasedListener() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerService.2
        @Override // com.sonyericsson.album.video.player.service.OnPlayerReleasedListener
        public void onReleased() {
            if (VideoPlayerService.this.mIsBind) {
                return;
            }
            VideoPlayerService.this.stopSelf();
        }
    };
    private final IVideoPlayerService.Stub mBinder = new IVideoPlayerService.Stub() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerService.3
        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void attach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
            if (VideoPlayerService.this.mTaskHandler != null) {
                VideoPlayerService.this.mTaskHandler.sendTask(new PlayerServiceTask.AttachTask(VideoPlayerService.this.mVideoPlayerControllerHolder, videoPlayerServiceListener, VideoPlayerService.this.mServiceListenerNotifier));
            }
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void create(PlaylistSeed playlistSeed, VideoConfig videoConfig, boolean z, boolean z2, MediaButtonControl mediaButtonControl, VideoPlayerControllerListener videoPlayerControllerListener, VideoPlayerServiceListener videoPlayerServiceListener, SurfaceHolderWrapper surfaceHolderWrapper, Capability capability, Intent intent) throws RemoteException {
            synchronized (VideoPlayerService.this.mBinder) {
                if (VideoPlayerService.this.mCreateTask != null) {
                    VideoPlayerService.this.mCreateTask.cancel();
                    VideoPlayerService.this.mCreateTask = null;
                }
            }
            if (VideoPlayerService.this.mTaskHandler != null) {
                SurfaceHolder surfaceHolder = surfaceHolderWrapper != null ? surfaceHolderWrapper.getSurfaceHolder() : null;
                synchronized (VideoPlayerService.this.mBinder) {
                    VideoPlayerService videoPlayerService = VideoPlayerService.this;
                    VideoPlayerService videoPlayerService2 = VideoPlayerService.this;
                    videoPlayerService.mCreateTask = new PlayerServiceTask.CreateTask(videoPlayerService2, videoPlayerService2.mVideoPlayerControllerHolder, VideoPlayerService.this.mTaskHandler, playlistSeed, videoConfig, videoPlayerControllerListener, videoPlayerServiceListener, VideoPlayerService.this.mServiceListenerNotifier, z, z2, mediaButtonControl, capability, VideoPlayerService.this.mMediaPlaybackController, surfaceHolder, VideoPlayerService.this.mCallback, intent);
                    VideoPlayerService.this.mTaskHandler.sendTask(VideoPlayerService.this.mCreateTask);
                }
            }
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void detach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
            if (VideoPlayerService.this.mTaskHandler != null) {
                VideoPlayerService.this.mTaskHandler.sendTask(new PlayerServiceTask.DetachTask(VideoPlayerService.this.mVideoPlayerControllerHolder, videoPlayerServiceListener, VideoPlayerService.this.mServiceListenerNotifier, VideoPlayerService.this.mOnPlayerReleasedListener));
            }
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void release() throws RemoteException {
            VideoPlayerService.this.sendReleaseTask(true);
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public int savePlaylistSeed() throws RemoteException {
            VideoPlayerController playerController = VideoPlayerService.this.mVideoPlayerControllerHolder.getPlayerController();
            if (playerController == null) {
                return -1;
            }
            return VideoPlayerService.this.mPlaylistSeedHolder.save(playerController.getPlayerControllerId(), playerController.getPlaylistSeed());
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public PlaylistSeed getSavedPlaylistSeed(int i) throws RemoteException {
            return VideoPlayerService.this.mPlaylistSeedHolder.get(i);
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void removeSavedPlaylistSeed(int i) throws RemoteException {
            VideoPlayerService.this.mPlaylistSeedHolder.remove(i);
        }
    };
    private VideoPlayerControllerListener mPlayerControllerListener = new VideoPlayerControllerListenerWrapper() { // from class: com.sonyericsson.album.video.player.service.VideoPlayerService.4
        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) {
            VideoPlayerService.this.mDuration = i2;
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackStarted() {
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.updateMetadata(VideoPlayerService.this.mCurrentPosition);
            }
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackPaused() {
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(2, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            }
            if (VideoPlayerService.this.isAttached() && VideoPlayerService.this.mIsBind) {
                return;
            }
            VideoPlayerService.this.sendReleaseTask(false);
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackError(Bundle bundle) {
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(1, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            }
            if (VideoPlayerService.this.isAttached() && VideoPlayerService.this.mIsBind) {
                return;
            }
            VideoPlayerService.this.sendReleaseTask(false);
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackFinished() {
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(1, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            }
            if (VideoPlayerService.this.isAttached() && VideoPlayerService.this.mIsBind) {
                return;
            }
            VideoPlayerService.this.sendReleaseTask(false);
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onTrackChanged(VideoMetadata videoMetadata) {
            VideoPlayerController playerController = VideoPlayerService.this.mVideoPlayerControllerHolder.getPlayerController();
            if (playerController != null && videoMetadata != null && videoMetadata.getTrackNumber() >= 0) {
                Uri contentUri = videoMetadata.getContentUri();
                VideoPlayerService.this.mPlaylistSeedHolder.update(playerController.getPlayerControllerId(), videoMetadata.getTrackNumber(), videoMetadata.getDatabaseId(), contentUri != null ? MediaUtils.getDisplayNameMediaItem(VideoPlayerService.this.getApplicationContext(), contentUri) : null);
            }
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(2, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            }
            VideoPlayerService.this.mCurrentPosition = 0;
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStartWinding(float f, boolean z) {
            if (VideoPlayerService.this.mMediaPlaybackController == null) {
                return;
            }
            if (z) {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(4, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            } else {
                VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(5, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
            }
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStopWinding() {
            VideoPlayerController playerController = VideoPlayerService.this.mVideoPlayerControllerHolder.getPlayerController();
            if (playerController == null || VideoPlayerService.this.mMediaPlaybackController == null) {
                return;
            }
            try {
                if (playerController.isPlaying()) {
                    VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(3, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
                } else {
                    VideoPlayerService.this.mMediaPlaybackController.setPlaybackState(2, VideoPlayerService.this.mCurrentPosition, VideoPlayerService.this.getPlaySpeed());
                }
            } catch (RemoteException e) {
                Logger.m66e("Fail to get Play Status! " + e.getMessage());
            }
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onProgressUpdated(int i) {
            VideoPlayerService.this.mCurrentPosition = i;
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setCurrentPosition(VideoPlayerService.this.mCurrentPosition);
            }
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListenerWrapper, com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStopSeek(int i) {
            VideoPlayerService.this.mCurrentPosition = i;
            if (VideoPlayerService.this.mMediaPlaybackController != null) {
                VideoPlayerService.this.mMediaPlaybackController.setCurrentPosition(VideoPlayerService.this.mCurrentPosition);
            }
        }
    };

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        VideoPlayerControllerHolder videoPlayerControllerHolder = new VideoPlayerControllerHolder(this.mPlayerControllerListener);
        this.mVideoPlayerControllerHolder = videoPlayerControllerHolder;
        this.mMediaPlaybackController = MediaPlaybackController.getController(this, videoPlayerControllerHolder);
        if (this.mHandlerThread == null) {
            HandlerThread handlerThread = new HandlerThread("VideoPlayerServiceHandlerThread");
            this.mHandlerThread = handlerThread;
            handlerThread.start();
            this.mTaskHandler = new VideoPlayerServiceTaskHandler(this, this.mHandlerThread.getLooper());
        }
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        this.mServiceListenerNotifier.clearListeners();
        this.mTaskHandler.sendTask(new PlayerServiceTask.DestroyTask(this.mVideoPlayerControllerHolder, this.mHandlerThread));
        this.mTaskHandler = null;
        this.mHandlerThread = null;
        this.mPlaylistSeedHolder.clear();
        MediaPlaybackController mediaPlaybackController = this.mMediaPlaybackController;
        if (mediaPlaybackController != null) {
            mediaPlaybackController.release();
            this.mMediaPlaybackController = null;
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        this.mIsBind = true;
        return this.mBinder;
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        this.mIsBind = false;
        sendReleaseTask(false);
        return true;
    }

    @Override // android.app.Service
    public void onRebind(Intent intent) {
        this.mIsBind = true;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        VideoPlayerController playerController;
        super.onStartCommand(intent, i, i2);
        if (intent == null) {
            return 2;
        }
        String action = intent.getAction();
        if (TextUtils.isEmpty(action) || (playerController = this.mVideoPlayerControllerHolder.getPlayerController()) == null) {
            return 2;
        }
        try {
            if (VideoPlayerServiceControl.ACTION_PLAY.equals(action)) {
                playerController.play();
            } else if (VideoPlayerServiceControl.ACTION_PAUSE.equals(action)) {
                playerController.pause();
            } else if (VideoPlayerServiceControl.ACTION_NEXT_TRACK.equals(action)) {
                playerController.nextTrack();
            } else if (VideoPlayerServiceControl.ACTION_PREV_TRACK.equals(action)) {
                playerController.prevTrack();
            }
            return 2;
        } catch (RemoteException e) {
            Logger.m66e("Requested command is failed! : " + e.getMessage());
            return 2;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void sendReleaseTask(boolean z) {
        VideoPlayerServiceTaskHandler videoPlayerServiceTaskHandler = this.mTaskHandler;
        if (videoPlayerServiceTaskHandler != null) {
            videoPlayerServiceTaskHandler.sendTask(new PlayerServiceTask.ReleaseTask(this.mVideoPlayerControllerHolder, z, this.mOnPlayerReleasedListener, this.mServiceListenerNotifier));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isAttached() {
        return PlayerServiceTask.isAttached(this.mServiceListenerNotifier);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getPlaySpeed() {
        VideoPlayerController playerController = this.mVideoPlayerControllerHolder.getPlayerController();
        if (playerController != null) {
            try {
                return playerController.getPlaySpeed();
            } catch (RemoteException e) {
                Logger.m66e("Fail to get Play Speed " + e.getMessage());
            }
        }
        return 1.0f;
    }

    @Override // android.app.Service
    public void onTaskRemoved(Intent intent) {
        super.onTaskRemoved(intent);
        stopSelf();
    }
}
