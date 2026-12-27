package com.sonyericsson.album.video.player.service;

import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import com.sonyericsson.album.video.player.Capability;
import com.sonyericsson.album.video.player.PlaylistSeed;
import com.sonyericsson.album.video.player.controller.MediaButtonControl;
import com.sonyericsson.album.video.player.controller.VideoConfig;

/* JADX INFO: loaded from: classes.dex */
public interface IVideoPlayerService extends IInterface {
    public static final String DESCRIPTOR = "com.sonyericsson.album.video.player.service.IVideoPlayerService";

    public static class Default implements IVideoPlayerService {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void attach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void create(PlaylistSeed playlistSeed, VideoConfig videoConfig, boolean z, boolean z2, MediaButtonControl mediaButtonControl, VideoPlayerControllerListener videoPlayerControllerListener, VideoPlayerServiceListener videoPlayerServiceListener, SurfaceHolderWrapper surfaceHolderWrapper, Capability capability, Intent intent) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void detach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public PlaylistSeed getSavedPlaylistSeed(int i) throws RemoteException {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void release() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public void removeSavedPlaylistSeed(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
        public int savePlaylistSeed() throws RemoteException {
            return 0;
        }
    }

    void attach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException;

    void create(PlaylistSeed playlistSeed, VideoConfig videoConfig, boolean z, boolean z2, MediaButtonControl mediaButtonControl, VideoPlayerControllerListener videoPlayerControllerListener, VideoPlayerServiceListener videoPlayerServiceListener, SurfaceHolderWrapper surfaceHolderWrapper, Capability capability, Intent intent) throws RemoteException;

    void detach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException;

    PlaylistSeed getSavedPlaylistSeed(int i) throws RemoteException;

    void release() throws RemoteException;

    void removeSavedPlaylistSeed(int i) throws RemoteException;

    int savePlaylistSeed() throws RemoteException;

    public static abstract class Stub extends Binder implements IVideoPlayerService {
        static final int TRANSACTION_attach = 1;
        static final int TRANSACTION_create = 2;
        static final int TRANSACTION_detach = 3;
        static final int TRANSACTION_getSavedPlaylistSeed = 6;
        static final int TRANSACTION_release = 4;
        static final int TRANSACTION_removeSavedPlaylistSeed = 7;
        static final int TRANSACTION_savePlaylistSeed = 5;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IVideoPlayerService.DESCRIPTOR);
        }

        public static IVideoPlayerService asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IVideoPlayerService.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IVideoPlayerService)) {
                return (IVideoPlayerService) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IVideoPlayerService.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IVideoPlayerService.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    attach(VideoPlayerServiceListener.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 2:
                    create((PlaylistSeed) _Parcel.readTypedObject(parcel, PlaylistSeed.CREATOR), (VideoConfig) _Parcel.readTypedObject(parcel, VideoConfig.CREATOR), parcel.readInt() != 0, parcel.readInt() != 0, (MediaButtonControl) _Parcel.readTypedObject(parcel, MediaButtonControl.CREATOR), VideoPlayerControllerListener.Stub.asInterface(parcel.readStrongBinder()), VideoPlayerServiceListener.Stub.asInterface(parcel.readStrongBinder()), (SurfaceHolderWrapper) _Parcel.readTypedObject(parcel, SurfaceHolderWrapper.CREATOR), (Capability) _Parcel.readTypedObject(parcel, Capability.CREATOR), (Intent) _Parcel.readTypedObject(parcel, Intent.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 3:
                    detach(VideoPlayerServiceListener.Stub.asInterface(parcel.readStrongBinder()));
                    parcel2.writeNoException();
                    return true;
                case 4:
                    release();
                    parcel2.writeNoException();
                    return true;
                case 5:
                    int iSavePlaylistSeed = savePlaylistSeed();
                    parcel2.writeNoException();
                    parcel2.writeInt(iSavePlaylistSeed);
                    return true;
                case 6:
                    PlaylistSeed savedPlaylistSeed = getSavedPlaylistSeed(parcel.readInt());
                    parcel2.writeNoException();
                    _Parcel.writeTypedObject(parcel2, savedPlaylistSeed, 1);
                    return true;
                case 7:
                    removeSavedPlaylistSeed(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements IVideoPlayerService {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IVideoPlayerService.DESCRIPTOR;
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public void attach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoPlayerServiceListener);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public void create(PlaylistSeed playlistSeed, VideoConfig videoConfig, boolean z, boolean z2, MediaButtonControl mediaButtonControl, VideoPlayerControllerListener videoPlayerControllerListener, VideoPlayerServiceListener videoPlayerServiceListener, SurfaceHolderWrapper surfaceHolderWrapper, Capability capability, Intent intent) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, playlistSeed, 0);
                    _Parcel.writeTypedObject(parcelObtain, videoConfig, 0);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeInt(z2 ? 1 : 0);
                    _Parcel.writeTypedObject(parcelObtain, mediaButtonControl, 0);
                    parcelObtain.writeStrongInterface(videoPlayerControllerListener);
                    parcelObtain.writeStrongInterface(videoPlayerServiceListener);
                    _Parcel.writeTypedObject(parcelObtain, surfaceHolderWrapper, 0);
                    _Parcel.writeTypedObject(parcelObtain, capability, 0);
                    _Parcel.writeTypedObject(parcelObtain, intent, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public void detach(VideoPlayerServiceListener videoPlayerServiceListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoPlayerServiceListener);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public void release() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public int savePlaylistSeed() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public PlaylistSeed getSavedPlaylistSeed(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return (PlaylistSeed) _Parcel.readTypedObject(parcelObtain2, PlaylistSeed.CREATOR);
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.IVideoPlayerService
            public void removeSavedPlaylistSeed(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoPlayerService.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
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
