package com.sonymobile.album.cinema.service;

import android.net.Uri;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface VideoCombineChangeListener extends IInterface {
    public static final String DESCRIPTOR = "com.sonymobile.album.cinema.service.VideoCombineChangeListener";

    public static class Default implements VideoCombineChangeListener {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onCompleted(String str, Uri uri) throws RemoteException {
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onError(String str, int i) throws RemoteException {
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onProgress(String str, int i, int i2) throws RemoteException {
        }
    }

    void onCompleted(String str, Uri uri) throws RemoteException;

    void onError(String str, int i) throws RemoteException;

    void onProgress(String str, int i, int i2) throws RemoteException;

    public static abstract class Stub extends Binder implements VideoCombineChangeListener {
        static final int TRANSACTION_onCompleted = 2;
        static final int TRANSACTION_onError = 3;
        static final int TRANSACTION_onProgress = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, VideoCombineChangeListener.DESCRIPTOR);
        }

        public static VideoCombineChangeListener asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(VideoCombineChangeListener.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof VideoCombineChangeListener)) {
                return (VideoCombineChangeListener) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(VideoCombineChangeListener.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(VideoCombineChangeListener.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                onProgress(parcel.readString(), parcel.readInt(), parcel.readInt());
                parcel2.writeNoException();
            } else if (i == 2) {
                onCompleted(parcel.readString(), (Uri) _Parcel.readTypedObject(parcel, Uri.CREATOR));
                parcel2.writeNoException();
            } else if (i == 3) {
                onError(parcel.readString(), parcel.readInt());
                parcel2.writeNoException();
            } else {
                return super.onTransact(i, parcel, parcel2, i2);
            }
            return true;
        }

        private static class Proxy implements VideoCombineChangeListener {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return VideoCombineChangeListener.DESCRIPTOR;
            }

            @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
            public void onProgress(String str, int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoCombineChangeListener.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
            public void onCompleted(String str, Uri uri) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoCombineChangeListener.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    _Parcel.writeTypedObject(parcelObtain, uri, 0);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
            public void onError(String str, int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoCombineChangeListener.DESCRIPTOR);
                    parcelObtain.writeString(str);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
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
