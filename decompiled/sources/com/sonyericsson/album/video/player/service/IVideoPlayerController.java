package com.sonyericsson.album.video.player.service;

import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.controller.VideoConfig;

/* JADX INFO: loaded from: classes.dex */
public interface IVideoPlayerController extends IInterface {
    public static final String DESCRIPTOR = "com.sonyericsson.album.video.player.service.IVideoPlayerController";

    public static class Default implements IVideoPlayerController {
        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void addListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void enableClosedCaption(boolean z) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void flashForward(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void flashRewind(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public int getAudioSessionId() throws RemoteException {
            return 0;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void getCurrentPosition() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public int getDuration() throws RemoteException {
            return 0;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public Intent getNowPlayingIntent() throws RemoteException {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public float getPlaySpeed() throws RemoteException {
            return 0.0f;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public PlaylistSeed getPlaylistSeed() throws RemoteException {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public VideoConfig getVideoConfig() throws RemoteException {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public VideoMetadata getVideoMetadata() throws RemoteException {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public boolean hasClosedCaption() throws RemoteException {
            return false;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public boolean hasSubtitle() throws RemoteException {
            return false;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public boolean isBuffering() throws RemoteException {
            return false;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public boolean isPlayOnAudioFocus() throws RemoteException {
            return false;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public boolean isPlaying() throws RemoteException {
            return false;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void nextTrack() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void pause() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void play() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void prevTrack() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void removeListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void removeVideoDisplay(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void requestStreamMetadata() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void requestVideoSize() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void seekTo(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void selectStreamAndReset(int i, int i2) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setClosedCaptionDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setMute(boolean z) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setPlaylistPosition(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setProgressRefreshInterval(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setSubtitleDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setSubtitleVisibility(boolean z) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setVideoDisplay(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void setVideoScalingMode(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void startSeek() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void stopSeek() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void stopWinding() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
        public void togglePlayPause() throws RemoteException {
        }
    }

    void addListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException;

    void enableClosedCaption(boolean z) throws RemoteException;

    void flashForward(int i) throws RemoteException;

    void flashRewind(int i) throws RemoteException;

    int getAudioSessionId() throws RemoteException;

    void getCurrentPosition() throws RemoteException;

    int getDuration() throws RemoteException;

    Intent getNowPlayingIntent() throws RemoteException;

    float getPlaySpeed() throws RemoteException;

    PlaylistSeed getPlaylistSeed() throws RemoteException;

    VideoConfig getVideoConfig() throws RemoteException;

    VideoMetadata getVideoMetadata() throws RemoteException;

    boolean hasClosedCaption() throws RemoteException;

    boolean hasSubtitle() throws RemoteException;

    boolean isBuffering() throws RemoteException;

    boolean isPlayOnAudioFocus() throws RemoteException;

    boolean isPlaying() throws RemoteException;

    void nextTrack() throws RemoteException;

    void pause() throws RemoteException;

    void play() throws RemoteException;

    void prevTrack() throws RemoteException;

    void removeListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException;

    void removeVideoDisplay(int i) throws RemoteException;

    void requestStreamMetadata() throws RemoteException;

    void requestVideoSize() throws RemoteException;

    void seekTo(int i) throws RemoteException;

    void selectStreamAndReset(int i, int i2) throws RemoteException;

    void setClosedCaptionDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException;

    void setMute(boolean z) throws RemoteException;

    void setPlaylistPosition(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException;

    void setProgressRefreshInterval(int i) throws RemoteException;

    void setSubtitleDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException;

    void setSubtitleVisibility(boolean z) throws RemoteException;

    void setVideoDisplay(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException;

    void setVideoScalingMode(int i) throws RemoteException;

    void startSeek() throws RemoteException;

    void stopSeek() throws RemoteException;

    void stopWinding() throws RemoteException;

    void togglePlayPause() throws RemoteException;

    public static abstract class Stub extends Binder implements IVideoPlayerController {
        static final int TRANSACTION_addListener = 19;
        static final int TRANSACTION_enableClosedCaption = 17;
        static final int TRANSACTION_flashForward = 34;
        static final int TRANSACTION_flashRewind = 35;
        static final int TRANSACTION_getAudioSessionId = 27;
        static final int TRANSACTION_getCurrentPosition = 33;
        static final int TRANSACTION_getDuration = 24;
        static final int TRANSACTION_getNowPlayingIntent = 38;
        static final int TRANSACTION_getPlaySpeed = 31;
        static final int TRANSACTION_getPlaylistSeed = 30;
        static final int TRANSACTION_getVideoConfig = 36;
        static final int TRANSACTION_getVideoMetadata = 21;
        static final int TRANSACTION_hasClosedCaption = 26;
        static final int TRANSACTION_hasSubtitle = 25;
        static final int TRANSACTION_isBuffering = 10;
        static final int TRANSACTION_isPlayOnAudioFocus = 39;
        static final int TRANSACTION_isPlaying = 9;
        static final int TRANSACTION_nextTrack = 3;
        static final int TRANSACTION_pause = 2;
        static final int TRANSACTION_play = 1;
        static final int TRANSACTION_prevTrack = 4;
        static final int TRANSACTION_removeListener = 20;
        static final int TRANSACTION_removeVideoDisplay = 22;
        static final int TRANSACTION_requestStreamMetadata = 18;
        static final int TRANSACTION_requestVideoSize = 32;
        static final int TRANSACTION_seekTo = 13;
        static final int TRANSACTION_selectStreamAndReset = 16;
        static final int TRANSACTION_setClosedCaptionDisplay = 15;
        static final int TRANSACTION_setMute = 28;
        static final int TRANSACTION_setPlaylistPosition = 5;
        static final int TRANSACTION_setProgressRefreshInterval = 8;
        static final int TRANSACTION_setSubtitleDisplay = 14;
        static final int TRANSACTION_setSubtitleVisibility = 37;
        static final int TRANSACTION_setVideoDisplay = 23;
        static final int TRANSACTION_setVideoScalingMode = 29;
        static final int TRANSACTION_startSeek = 11;
        static final int TRANSACTION_stopSeek = 12;
        static final int TRANSACTION_stopWinding = 6;
        static final int TRANSACTION_togglePlayPause = 7;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IVideoPlayerController.DESCRIPTOR);
        }

        public static IVideoPlayerController asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IVideoPlayerController.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IVideoPlayerController)) {
                return (IVideoPlayerController) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IVideoPlayerController.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IVideoPlayerController.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    play();
                    parcel2.writeNoException();
                    return true;
                case 2:
                    pause();
                    parcel2.writeNoException();
                    return true;
                case 3:
                    nextTrack();
                    parcel2.writeNoException();
                    return true;
                case 4:
                    prevTrack();
                    parcel2.writeNoException();
                    return true;
                case 5:
                    setPlaylistPosition(parcel.readInt(), (SurfaceHolderWrapper) _Parcel.readTypedObject(parcel, SurfaceHolderWrapper.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 6:
                    stopWinding();
                    parcel2.writeNoException();
                    return true;
                case 7:
                    togglePlayPause();
                    parcel2.writeNoException();
                    return true;
                case 8:
                    setProgressRefreshInterval(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 9:
                    boolean zIsPlaying = isPlaying();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsPlaying ? 1 : 0);
                    return true;
                case 10:
                    boolean zIsBuffering = isBuffering();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsBuffering ? 1 : 0);
                    return true;
                case 11:
                    startSeek();
                    parcel2.writeNoException();
                    return true;
                case 12:
                    stopSeek();
                    parcel2.writeNoException();
                    return true;
                case 13:
                    seekTo(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 14:
                    setSubtitleDisplay((SurfaceHolderWrapper) _Parcel.readTypedObject(parcel, SurfaceHolderWrapper.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 15:
                    setClosedCaptionDisplay((SurfaceHolderWrapper) _Parcel.readTypedObject(parcel, SurfaceHolderWrapper.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 16:
                    selectStreamAndReset(parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 17:
                    enableClosedCaption(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 18:
                    requestStreamMetadata();
                    parcel2.writeNoException();
                    return true;
                case 19:
                    addListener(VideoPlayerControllerListener.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 20:
                    removeListener(VideoPlayerControllerListener.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 21:
                    VideoMetadata videoMetadata = getVideoMetadata();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, videoMetadata, 1);
                    return true;
                case 22:
                    removeVideoDisplay(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 23:
                    setVideoDisplay(parcel.readInt(), (SurfaceHolderWrapper) _Parcel.readTypedObject(parcel, SurfaceHolderWrapper.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 24:
                    int duration = getDuration();
                    parcel2.writeNoException();
                    parcel2.writeInt(duration);
                    return true;
                case 25:
                    boolean zHasSubtitle = hasSubtitle();
                    parcel2.writeNoException();
                    parcel2.writeInt(zHasSubtitle ? 1 : 0);
                    return true;
                case 26:
                    boolean zHasClosedCaption = hasClosedCaption();
                    parcel2.writeNoException();
                    parcel2.writeInt(zHasClosedCaption ? 1 : 0);
                    return true;
                case 27:
                    int audioSessionId = getAudioSessionId();
                    parcel2.writeNoException();
                    parcel2.writeInt(audioSessionId);
                    return true;
                case 28:
                    setMute(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 29:
                    setVideoScalingMode(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 30:
                    PlaylistSeed playlistSeed = getPlaylistSeed();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, playlistSeed, 1);
                    return true;
                case 31:
                    float playSpeed = getPlaySpeed();
                    parcel2.writeNoException();
                    parcel2.writeFloat(playSpeed);
                    return true;
                case 32:
                    requestVideoSize();
                    parcel2.writeNoException();
                    return true;
                case 33:
                    getCurrentPosition();
                    parcel2.writeNoException();
                    return true;
                case 34:
                    flashForward(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 35:
                    flashRewind(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 36:
                    VideoConfig videoConfig = getVideoConfig();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, videoConfig, 1);
                    return true;
                case 37:
                    setSubtitleVisibility(parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 38:
                    Intent nowPlayingIntent = getNowPlayingIntent();
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, nowPlayingIntent, 1);
                    return true;
                case 39:
                    boolean zIsPlayOnAudioFocus = isPlayOnAudioFocus();
                    parcel2.writeNoException();
                    parcel2.writeInt(zIsPlayOnAudioFocus ? 1 : 0);
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IVideoPlayerController {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IVideoPlayerController.DESCRIPTOR;
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void play() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void pause() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void nextTrack() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void prevTrack() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setPlaylistPosition(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    _Parcel.writeTypedObject(parcelObtain, surfaceHolderWrapper, 0);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void stopWinding() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void togglePlayPause() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setProgressRefreshInterval(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(8, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public boolean isPlaying() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(9, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public boolean isBuffering() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(10, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void startSeek() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(11, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void stopSeek() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(12, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void seekTo(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(13, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setSubtitleDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, surfaceHolderWrapper, 0);
                    this.mRemote.transact(14, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setClosedCaptionDisplay(SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, surfaceHolderWrapper, 0);
                    this.mRemote.transact(15, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void selectStreamAndReset(int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(16, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void enableClosedCaption(boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(17, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void requestStreamMetadata() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(18, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void addListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoPlayerControllerListener);
                    this.mRemote.transact(19, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void removeListener(VideoPlayerControllerListener videoPlayerControllerListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoPlayerControllerListener);
                    this.mRemote.transact(20, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public VideoMetadata getVideoMetadata() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(21, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (VideoMetadata) _Parcel.readTypedObject(parcelObtain2, VideoMetadata.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void removeVideoDisplay(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(22, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setVideoDisplay(int i, SurfaceHolderWrapper surfaceHolderWrapper) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    _Parcel.writeTypedObject(parcelObtain, surfaceHolderWrapper, 0);
                    this.mRemote.transact(23, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public int getDuration() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(24, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public boolean hasSubtitle() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(25, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public boolean hasClosedCaption() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(26, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public int getAudioSessionId() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(27, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setMute(boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(28, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setVideoScalingMode(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(29, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public PlaylistSeed getPlaylistSeed() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(30, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (PlaylistSeed) _Parcel.readTypedObject(parcelObtain2, PlaylistSeed.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public float getPlaySpeed() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(31, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readFloat();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void requestVideoSize() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(32, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void getCurrentPosition() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(33, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void flashForward(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(34, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void flashRewind(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(35, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public VideoConfig getVideoConfig() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(36, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (VideoConfig) _Parcel.readTypedObject(parcelObtain2, VideoConfig.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public void setSubtitleVisibility(boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(37, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public Intent getNowPlayingIntent() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(38, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (Intent) _Parcel.readTypedObject(parcelObtain2, Intent.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerController
            public boolean isPlayOnAudioFocus() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerController.DESCRIPTOR);
                    this.mRemote.transact(39, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }

    public static class _Parcel {
        /* JADX INFO: Access modifiers changed from: private */
        public static <T> T readTypedObject(Parcel parcel, Parcelable.Creator<T> creator) {
            if (parcel.readInt() != 0) {
                return creator.createFromParcel(parcel);
            }
            return null;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static <T extends Parcelable> void writeTypedObject(Parcel parcel, T t, int i) {
            if (t != null) {
                parcel.writeInt(1);
                t.writeToParcel(parcel, i);
            } else {
                parcel.writeInt(0);
            }
        }
    }
}
