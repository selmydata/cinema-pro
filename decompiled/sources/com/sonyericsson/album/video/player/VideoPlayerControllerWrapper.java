package com.sonyericsson.album.video.player;

import android.content.Intent;
import android.os.IBinder;
import android.os.RemoteException;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.controller.VideoConfig;
import com.sonyericsson.album.video.player.service.IVideoPlayerController;
import com.sonyericsson.album.video.player.service.IVideoPlayerService;
import com.sonyericsson.album.video.player.service.SurfaceHolderWrapper;
import com.sonyericsson.album.video.player.service.VideoPlayerControllerListener;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerControllerWrapper implements IVideoPlayerController {
    public static final int SCALING_MODE_TO_FIT = 1;
    public static final int SCALING_MODE_TO_FIT_WITH_CROP = 2;
    private IVideoPlayerController mController;

    @Override // android.os.IInterface
    public IBinder asBinder() {
        return null;
    }

    public static class Params {
        private IVideoPlayerService mPlayerService;
        private PlaylistSeed mPlaylistSeed;
        private SurfaceHolder mSurfaceHolder;

        public void setPlaylistSeed(PlaylistSeed playlistSeed) {
            this.mPlaylistSeed = playlistSeed;
        }

        public void setPlayerServiceInterface(IVideoPlayerService iVideoPlayerService) {
            this.mPlayerService = iVideoPlayerService;
        }

        public void setSurfaceHolder(SurfaceHolder surfaceHolder) {
            this.mSurfaceHolder = surfaceHolder;
        }

        public PlaylistSeed getPlaylistSeed() {
            return this.mPlaylistSeed;
        }

        public IVideoPlayerService getPlayerServiceInterface() {
            return this.mPlayerService;
        }

        public SurfaceHolder getSurfaceHolder() {
            return this.mSurfaceHolder;
        }

        public boolean isReadyToCreate() {
            return (this.mPlaylistSeed == null || this.mPlayerService == null || this.mSurfaceHolder == null) ? false : true;
        }
    }

    public void setVideoPlayerController(IVideoPlayerController iVideoPlayerController) {
        this.mController = iVideoPlayerController;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isPlayOnAudioFocus() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.isPlayOnAudioFocus();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return false;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return false;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void play() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.play();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void pause() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.pause();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void nextTrack() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.nextTrack();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void prevTrack() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.prevTrack();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setPlaylistPosition(int i, SurfaceHolderWrapper surfaceHolderWrapper) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setPlaylistPosition(i, surfaceHolderWrapper);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void stopWinding() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.stopWinding();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void togglePlayPause() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.togglePlayPause();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setProgressRefreshInterval(int i) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setProgressRefreshInterval(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isPlaying() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.isPlaying();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return false;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return false;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean isBuffering() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.isBuffering();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return false;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return false;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void startSeek() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.startSeek();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void stopSeek() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.stopSeek();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void seekTo(int i) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.seekTo(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setSubtitleDisplay(SurfaceHolderWrapper surfaceHolderWrapper) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setSubtitleDisplay(surfaceHolderWrapper);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setClosedCaptionDisplay(SurfaceHolderWrapper surfaceHolderWrapper) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setClosedCaptionDisplay(surfaceHolderWrapper);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void selectStreamAndReset(int i, int i2) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.selectStreamAndReset(i, i2);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void requestStreamMetadata() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.requestStreamMetadata();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void addListener(VideoPlayerControllerListener videoPlayerControllerListener) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.addListener(videoPlayerControllerListener);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void removeListener(VideoPlayerControllerListener videoPlayerControllerListener) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.removeListener(videoPlayerControllerListener);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public VideoMetadata getVideoMetadata() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getVideoMetadata();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return null;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return null;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void removeVideoDisplay(int i) {
        if (i == -1) {
            i = hashCode();
        }
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.removeVideoDisplay(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setVideoDisplay(int i, SurfaceHolderWrapper surfaceHolderWrapper) {
        if (i == -1) {
            i = hashCode();
        }
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setVideoDisplay(i, surfaceHolderWrapper);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void enableClosedCaption(boolean z) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.enableClosedCaption(z);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public int getDuration() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getDuration();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return 0;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return 0;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean hasSubtitle() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.hasSubtitle();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return false;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return false;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public boolean hasClosedCaption() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.hasClosedCaption();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return false;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return false;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public int getAudioSessionId() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getAudioSessionId();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return 0;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return 0;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setMute(boolean z) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setMute(z);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setVideoScalingMode(int i) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setVideoScalingMode(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public PlaylistSeed getPlaylistSeed() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getPlaylistSeed();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return null;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return null;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public float getPlaySpeed() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getPlaySpeed();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return 0.0f;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return 0.0f;
    }

    public boolean isVideoPlayerControllerAvailable() {
        return this.mController != null;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void requestVideoSize() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.requestVideoSize();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void getCurrentPosition() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.getCurrentPosition();
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void flashForward(int i) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.flashForward(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void flashRewind(int i) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.flashRewind(i);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public VideoConfig getVideoConfig() {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getVideoConfig();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return null;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return null;
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public void setSubtitleVisibility(boolean z) {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                iVideoPlayerController.setSubtitleVisibility(z);
                return;
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
    }

    @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
    public Intent getNowPlayingIntent() throws RemoteException {
        IVideoPlayerController iVideoPlayerController = this.mController;
        if (iVideoPlayerController != null) {
            try {
                return iVideoPlayerController.getNowPlayingIntent();
            } catch (RemoteException unused) {
                Logger.m70w("Caught RemoteException!");
                return null;
            }
        }
        Logger.m70w("Ignore since IVideoPlayerController sets null");
        return null;
    }
}
