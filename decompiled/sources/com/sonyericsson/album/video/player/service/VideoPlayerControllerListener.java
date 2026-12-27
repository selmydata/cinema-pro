package com.sonyericsson.album.video.player.service;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.IInterface;
import android.os.Parcel;
import android.os.Parcelable;
import android.os.RemoteException;
import com.sonyericsson.album.video.metadata.common.StreamMetadata;
import com.sonyericsson.album.video.metadata.common.VideoMetadata;

/* JADX INFO: loaded from: classes.dex */
public interface VideoPlayerControllerListener extends IInterface {
    public static final String DESCRIPTOR = "com.sonyericsson.album.video.player.service.VideoPlayerControllerListener";

    public static class Default implements VideoPlayerControllerListener {
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onBuffering() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onDurationChange(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onFlashCompleted(int i, boolean z) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onInfo(int i, int i2) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onLoadingVideo() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onMediaPlaybackControlAction(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onMetadataUpdated(VideoMetadata videoMetadata) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlayableRangeUpdated(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackError(Bundle bundle) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackFinished() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackPaused() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onPlaybackStarted() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onProgressUpdated(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onRelease() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onRequestStreamMetadataCompleted(StreamMetadata streamMetadata) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onRequestVideoSize(int i, int i2) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStartWinding(float f, boolean z) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStopSeek(int i) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onStopWinding() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onTrackChangeStarted() throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onTrackChanged(VideoMetadata videoMetadata) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onVideoSizeChanged(int i, int i2) throws RemoteException {
        }

        @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
        public void onWinding() throws RemoteException {
        }
    }

    void onBuffering() throws RemoteException;

    void onDurationChange(int i) throws RemoteException;

    void onFlashCompleted(int i, boolean z) throws RemoteException;

    void onInfo(int i, int i2) throws RemoteException;

    void onLoadingVideo() throws RemoteException;

    void onMediaPlaybackControlAction(int i) throws RemoteException;

    void onMetadataUpdated(VideoMetadata videoMetadata) throws RemoteException;

    void onPlayableRangeUpdated(int i) throws RemoteException;

    void onPlaybackError(Bundle bundle) throws RemoteException;

    void onPlaybackFinished() throws RemoteException;

    void onPlaybackPaused() throws RemoteException;

    void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) throws RemoteException;

    void onPlaybackStarted() throws RemoteException;

    void onProgressUpdated(int i) throws RemoteException;

    void onRelease() throws RemoteException;

    void onRequestStreamMetadataCompleted(StreamMetadata streamMetadata) throws RemoteException;

    void onRequestVideoSize(int i, int i2) throws RemoteException;

    void onStartWinding(float f, boolean z) throws RemoteException;

    void onStopSeek(int i) throws RemoteException;

    void onStopWinding() throws RemoteException;

    void onTrackChangeStarted() throws RemoteException;

    void onTrackChanged(VideoMetadata videoMetadata) throws RemoteException;

    void onVideoSizeChanged(int i, int i2) throws RemoteException;

    void onWinding() throws RemoteException;

    public static abstract class Stub extends Binder implements VideoPlayerControllerListener {
        static final int TRANSACTION_onBuffering = 6;
        static final int TRANSACTION_onDurationChange = 9;
        static final int TRANSACTION_onFlashCompleted = 23;
        static final int TRANSACTION_onInfo = 20;
        static final int TRANSACTION_onLoadingVideo = 1;
        static final int TRANSACTION_onMediaPlaybackControlAction = 24;
        static final int TRANSACTION_onMetadataUpdated = 19;
        static final int TRANSACTION_onPlayableRangeUpdated = 11;
        static final int TRANSACTION_onPlaybackError = 7;
        static final int TRANSACTION_onPlaybackFinished = 10;
        static final int TRANSACTION_onPlaybackPaused = 4;
        static final int TRANSACTION_onPlaybackReady = 2;
        static final int TRANSACTION_onPlaybackStarted = 3;
        static final int TRANSACTION_onProgressUpdated = 5;
        static final int TRANSACTION_onRelease = 13;
        static final int TRANSACTION_onRequestStreamMetadataCompleted = 12;
        static final int TRANSACTION_onRequestVideoSize = 21;
        static final int TRANSACTION_onStartWinding = 16;
        static final int TRANSACTION_onStopSeek = 22;
        static final int TRANSACTION_onStopWinding = 17;
        static final int TRANSACTION_onTrackChangeStarted = 14;
        static final int TRANSACTION_onTrackChanged = 15;
        static final int TRANSACTION_onVideoSizeChanged = 8;
        static final int TRANSACTION_onWinding = 18;

        @Override // android.os.IInterface
        public IBinder asBinder() {
            return this;
        }

        public Stub() {
            attachInterface(this, VideoPlayerControllerListener.DESCRIPTOR);
        }

        public static VideoPlayerControllerListener asInterface(IBinder iBinder) {
            if (iBinder == null) {
                return null;
            }
            IInterface iInterfaceQueryLocalInterface = iBinder.queryLocalInterface(VideoPlayerControllerListener.DESCRIPTOR);
            if (iInterfaceQueryLocalInterface != null && (iInterfaceQueryLocalInterface instanceof VideoPlayerControllerListener)) {
                return (VideoPlayerControllerListener) iInterfaceQueryLocalInterface;
            }
            return new Proxy(iBinder);
        }

        @Override // android.os.Binder
        public boolean onTransact(int i, Parcel parcel, Parcel parcel2, int i2) throws RemoteException {
            if (i >= 1 && i <= 16777215) {
                parcel.enforceInterface(VideoPlayerControllerListener.DESCRIPTOR);
            }
            if (i == 1598968902) {
                parcel2.writeString(VideoPlayerControllerListener.DESCRIPTOR);
                return true;
            }
            switch (i) {
                case 1:
                    onLoadingVideo();
                    parcel2.writeNoException();
                    return true;
                case 2:
                    onPlaybackReady((VideoMetadata) _Parcel.readTypedObject(parcel, VideoMetadata.CREATOR), parcel.readInt() != 0, parcel.readInt() != 0, parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 3:
                    onPlaybackStarted();
                    parcel2.writeNoException();
                    return true;
                case 4:
                    onPlaybackPaused();
                    parcel2.writeNoException();
                    return true;
                case 5:
                    onProgressUpdated(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 6:
                    onBuffering();
                    parcel2.writeNoException();
                    return true;
                case 7:
                    onPlaybackError((Bundle) _Parcel.readTypedObject(parcel, Bundle.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 8:
                    onVideoSizeChanged(parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 9:
                    onDurationChange(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 10:
                    onPlaybackFinished();
                    parcel2.writeNoException();
                    return true;
                case 11:
                    onPlayableRangeUpdated(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 12:
                    onRequestStreamMetadataCompleted((StreamMetadata) _Parcel.readTypedObject(parcel, StreamMetadata.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 13:
                    onRelease();
                    parcel2.writeNoException();
                    return true;
                case 14:
                    onTrackChangeStarted();
                    parcel2.writeNoException();
                    return true;
                case 15:
                    onTrackChanged((VideoMetadata) _Parcel.readTypedObject(parcel, VideoMetadata.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 16:
                    onStartWinding(parcel.readFloat(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 17:
                    onStopWinding();
                    parcel2.writeNoException();
                    return true;
                case 18:
                    onWinding();
                    parcel2.writeNoException();
                    return true;
                case 19:
                    onMetadataUpdated((VideoMetadata) _Parcel.readTypedObject(parcel, VideoMetadata.CREATOR));
                    parcel2.writeNoException();
                    return true;
                case 20:
                    onInfo(parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 21:
                    onRequestVideoSize(parcel.readInt(), parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 22:
                    onStopSeek(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                case 23:
                    onFlashCompleted(parcel.readInt(), parcel.readInt() != 0);
                    parcel2.writeNoException();
                    return true;
                case 24:
                    onMediaPlaybackControlAction(parcel.readInt());
                    parcel2.writeNoException();
                    return true;
                default:
                    return super.onTransact(i, parcel, parcel2, i2);
            }
        }

        private static class Proxy implements VideoPlayerControllerListener {
            private IBinder mRemote;

            Proxy(IBinder iBinder) {
                this.mRemote = iBinder;
            }

            @Override // android.os.IInterface
            public IBinder asBinder() {
                return this.mRemote;
            }

            public String getInterfaceDescriptor() {
                return VideoPlayerControllerListener.DESCRIPTOR;
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onLoadingVideo() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(1, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackReady(VideoMetadata videoMetadata, boolean z, boolean z2, int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, videoMetadata, 0);
                    parcelObtain.writeInt(z ? 1 : 0);
                    parcelObtain.writeInt(z2 ? 1 : 0);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(2, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackStarted() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(3, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackPaused() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(4, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onProgressUpdated(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(5, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onBuffering() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(6, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackError(Bundle bundle) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, bundle, 0);
                    this.mRemote.transact(7, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onVideoSizeChanged(int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(8, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onDurationChange(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(9, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlaybackFinished() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(10, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onPlayableRangeUpdated(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(11, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRequestStreamMetadataCompleted(StreamMetadata streamMetadata) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, streamMetadata, 0);
                    this.mRemote.transact(12, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRelease() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(13, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onTrackChangeStarted() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(14, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onTrackChanged(VideoMetadata videoMetadata) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, videoMetadata, 0);
                    this.mRemote.transact(15, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStartWinding(float f, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeFloat(f);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(16, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStopWinding() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(17, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onWinding() throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    this.mRemote.transact(18, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onMetadataUpdated(VideoMetadata videoMetadata) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    _Parcel.writeTypedObject(parcelObtain, videoMetadata, 0);
                    this.mRemote.transact(19, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onInfo(int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(20, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onRequestVideoSize(int i, int i2) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(i2);
                    this.mRemote.transact(21, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onStopSeek(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(22, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onFlashCompleted(int i, boolean z) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    parcelObtain.writeInt(z ? 1 : 0);
                    this.mRemote.transact(23, parcelObtain, parcelObtain2, 0);
                    parcelObtain2.readException();
                } finally {
                    parcelObtain2.recycle();
                    parcelObtain.recycle();
                }
            }

            @Override // com.sonyericsson.album.video.player.service.VideoPlayerControllerListener
            public void onMediaPlaybackControlAction(int i) throws RemoteException {
                Parcel parcelObtain = Parcel.obtain();
                Parcel parcelObtain2 = Parcel.obtain();
                try {
                    parcelObtain.writeInterfaceToken(VideoPlayerControllerListener.DESCRIPTOR);
                    parcelObtain.writeInt(i);
                    this.mRemote.transact(24, parcelObtain, parcelObtain2, 0);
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
