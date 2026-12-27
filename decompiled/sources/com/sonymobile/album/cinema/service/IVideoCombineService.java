package com.sonymobile.album.cinema.service;

import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface IVideoCombineService extends IInterface {
    public static final String DESCRIPTOR = "com.sonymobile.album.cinema.service.IVideoCombineService";

    public static class Default implements IVideoCombineService {
        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void addListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException {
        }

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void cancel() throws RemoteException {
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public boolean isCombining() throws RemoteException {
            return false;
        }

        @Override // com.sonymobile.album.cinema.service.IVideoCombineService
        public void removeListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException {
        }
    }

    void addListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException;

    void cancel() throws RemoteException;

    boolean isCombining() throws RemoteException;

    void removeListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException;

    public static abstract class Stub extends Binder implements IVideoCombineService {
        static final int TRANSACTION_addListener = 1;
        static final int TRANSACTION_cancel = 3;
        static final int TRANSACTION_isCombining = 4;
        static final int TRANSACTION_removeListener = 2;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, IVideoCombineService.DESCRIPTOR);
        }

        public static IVideoCombineService asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(IVideoCombineService.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof IVideoCombineService)) {
                return (IVideoCombineService) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(IVideoCombineService.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(IVideoCombineService.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                addListener(VideoCombineChangeListener.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else if (i == 2) {
                removeListener(VideoCombineChangeListener.Stub.asInterface(parcel.readStrongBinder()));
                parcel2.writeNoException();
            } else if (i == 3) {
                cancel();
                parcel2.writeNoException();
            } else if (i == 4) {
                boolean zIsCombining = isCombining();
                parcel2.writeNoException();
                parcel2.writeInt(zIsCombining ? 1 : 0);
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements IVideoCombineService {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return IVideoCombineService.DESCRIPTOR;
            }

            @Override // com.sonymobile.album.cinema.service.IVideoCombineService
            public void addListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoCombineService.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoCombineChangeListener);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonymobile.album.cinema.service.IVideoCombineService
            public void removeListener(VideoCombineChangeListener videoCombineChangeListener) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoCombineService.DESCRIPTOR);
                    parcelObtain.writeStrongInterface(videoCombineChangeListener);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonymobile.album.cinema.service.IVideoCombineService
            public void cancel() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoCombineService.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonymobile.album.cinema.service.IVideoCombineService
            public boolean isCombining() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(IVideoCombineService.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                    return parcelObtain2.readInt() != 0;
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }
        }
    }
}
