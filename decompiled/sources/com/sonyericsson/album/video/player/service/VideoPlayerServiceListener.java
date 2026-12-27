package com.sonyericsson.album.video.player.service;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface VideoPlayerServiceListener extends IInterface {
    public static final String DESCRIPTOR = "com.sonyericsson.album.video.player.service.VideoPlayerServiceListener";

    public static class Default implements VideoPlayerServiceListener {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
        public void onAttachError() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
        public void onAttached(IVideoPlayerController iVideoPlayerController) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
        public void onChanged(IVideoPlayerController iVideoPlayerController) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
        public void onCreateError(Bundle bundle) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
        public void onCreated(IVideoPlayerController iVideoPlayerController) throws RemoteException {
        }
    }

    void onAttachError() throws RemoteException;

    void onAttached(IVideoPlayerController iVideoPlayerController) throws RemoteException;

    void onChanged(IVideoPlayerController iVideoPlayerController) throws RemoteException;

    void onCreateError(Bundle bundle) throws RemoteException;

    void onCreated(IVideoPlayerController iVideoPlayerController) throws RemoteException;

    public static abstract class Stub extends Binder implements VideoPlayerServiceListener {
        static final int TRANSACTION_onAttachError = 4;
        static final int TRANSACTION_onAttached = 3;
        static final int TRANSACTION_onChanged = 5;
        static final int TRANSACTION_onCreateError = 2;
        static final int TRANSACTION_onCreated = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, VideoPlayerServiceListener.DESCRIPTOR);
        }

        public static VideoPlayerServiceListener asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(VideoPlayerServiceListener.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof VideoPlayerServiceListener)) {
                return (VideoPlayerServiceListener) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(VideoPlayerServiceListener.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(VideoPlayerServiceListener.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                onCreated(IVideoPlayerController.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else if (i == 2) {
                onCreateError((Bundle) _Parcel.readTypedObject(parcel, Bundle.CREATOR));
                parcel2.writeNoException();
            } else if (i == 3) {
                onAttached(IVideoPlayerController.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else if (i == 4) {
                onAttachError();
                parcel2.writeNoException();
            } else if (i == 5) {
                onChanged(IVideoPlayerController.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements VideoPlayerServiceListener {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return VideoPlayerServiceListener.DESCRIPTOR;
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
            public void onCreated(IVideoPlayerController iVideoPlayerController) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerServiceListener.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iVideoPlayerController);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
            public void onCreateError(Bundle bundle) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerServiceListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, bundle, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
            public void onAttached(IVideoPlayerController iVideoPlayerController) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerServiceListener.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iVideoPlayerController);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
            public void onAttachError() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerServiceListener.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerServiceListener
            public void onChanged(IVideoPlayerController iVideoPlayerController) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerServiceListener.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(iVideoPlayerController);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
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
