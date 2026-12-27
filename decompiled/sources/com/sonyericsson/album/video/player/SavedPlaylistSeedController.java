package com.sonyericsson.album.video.player;

import android.os.RemoteException;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.player.service.IVideoPlayerService;

/* JADX INFO: loaded from: classes.dex */
class SavedPlaylistSeedController {
    private int mSavedPlaylistSeedId = -1;

    SavedPlaylistSeedController() {
    }

    void savePlaylistSeed(IVideoPlayerService iVideoPlayerService, VideoPlayerControllerWrapper videoPlayerControllerWrapper) {
        if (iVideoPlayerService != null) {
            try {
                if (videoPlayerControllerWrapper.isVideoPlayerControllerAvailable()) {
                    this.mSavedPlaylistSeedId = iVideoPlayerService.savePlaylistSeed();
                }
            } catch (RemoteException unused) {
                Logger.m66e("savePlaylistSeed failed");
            }
        }
    }

    PlaylistSeed getSavedPlaylistSeed(IVideoPlayerService iVideoPlayerService) {
        int i;
        if (iVideoPlayerService != null && (i = this.mSavedPlaylistSeedId) != -1) {
            try {
                return iVideoPlayerService.getSavedPlaylistSeed(i);
            } catch (RemoteException unused) {
                Logger.m66e("getSavedPlaylistSeed failed");
            }
        }
        return null;
    }

    void removeSavedPlaylistSeed(IVideoPlayerService iVideoPlayerService) {
        int i;
        if (iVideoPlayerService == null || (i = this.mSavedPlaylistSeedId) == -1) {
            return;
        }
        try {
            iVideoPlayerService.removeSavedPlaylistSeed(i);
        } catch (RemoteException unused) {
            Logger.m66e("removeSavedPlaylistSeed failed");
        }
    }
}
