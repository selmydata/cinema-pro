package com.sonymobile.cameracommon;

import android.content.ContentValues;
import android.os.Binder;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;

/* JADX INFO: loaded from: classes.dex */
public interface ICameraExtensionService extends IInterface {
    public static final String DESCRIPTOR = "com.sonymobile.cameracommon.ICameraExtensionService";

    public static class Default implements ICameraExtensionService {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonymobile.cameracommon.ICameraExtensionService
        public void updateCameraStatus(ContentValues contentValues) throws RemoteException {
        }
    }

    void updateCameraStatus(ContentValues contentValues) throws RemoteException;

    public static abstract class Stub extends Binder implements ICameraExtensionService {
        static final int TRANSACTION_updateCameraStatus = 1;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, ICameraExtensionService.DESCRIPTOR);
        }

        public static ICameraExtensionService asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(ICameraExtensionService.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof ICameraExtensionService)) {
                return (ICameraExtensionService) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(ICameraExtensionService.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(ICameraExtensionService.DESCRIPTOR);
                return true;
            }
            if (i == 1) {
                updateCameraStatus((ContentValues) _Parcel.readTypedObject(parcel, ContentValues.CREATOR));
                parcel2.writeNoException();
                return true;
            }
            return super.onTransact(i, parcel, parcel2, i2);
        }

        private static class Proxy implements ICameraExtensionService {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return ICameraExtensionService.DESCRIPTOR;
            }

            @Override // com.sonymobile.cameracommon.ICameraExtensionService
            public void updateCameraStatus(ContentValues contentValues) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(ICameraExtensionService.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, contentValues, 0);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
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
