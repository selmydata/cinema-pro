package com.sonyericsson.album.video.common;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
public abstract class PlayerServiceConnectionHandler {
    private ComponentName mComponentName;
    private final Context mContext;
    private IBinder mService;
    private final ServiceConnection mServiceConnection = new ServiceConnection() { // from class: com.sonyericsson.album.video.common.PlayerServiceConnectionHandler.1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            synchronized (this) {
                if (!State.CONNECTING.equals(PlayerServiceConnectionHandler.this.mState)) {
                    PlayerServiceConnectionHandler.this.mService = null;
                    PlayerServiceConnectionHandler.this.mComponentName = null;
                    PlayerServiceConnectionHandler.this.mContext.unbindService(this);
                } else {
                    if (!PlayerServiceConnectionHandler.this.isAvailable(componentName, iBinder)) {
                        PlayerServiceConnectionHandler.this.disconnectImpl(State.SERVICE_UNAVAILABLE);
                        return;
                    }
                    PlayerServiceConnectionHandler.this.mState = State.CONNECTED;
                    PlayerServiceConnectionHandler.this.mService = iBinder;
                    PlayerServiceConnectionHandler.this.mComponentName = componentName;
                    PlayerServiceConnectionHandler playerServiceConnectionHandler = PlayerServiceConnectionHandler.this;
                    playerServiceConnectionHandler.onConnected(playerServiceConnectionHandler.mComponentName, PlayerServiceConnectionHandler.this.mService);
                }
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            synchronized (this) {
                PlayerServiceConnectionHandler.this.mService = null;
                PlayerServiceConnectionHandler.this.mComponentName = null;
                if (State.CONNECTED.equals(PlayerServiceConnectionHandler.this.mState)) {
                    PlayerServiceConnectionHandler.this.mState = State.CONNECTING;
                }
            }
            PlayerServiceConnectionHandler.this.onDisconnected(componentName);
        }
    };
    private State mState = State.NOT_TRIED;

    private enum State {
        NOT_TRIED,
        SERVICE_UNAVAILABLE,
        CONNECTING,
        CONNECTED
    }

    protected abstract Intent getBindIntent();

    protected abstract Intent getStartIntent();

    protected abstract boolean isAvailable(ComponentName componentName, IBinder iBinder);

    protected abstract void onConnected(ComponentName componentName, IBinder iBinder);

    protected abstract void onDisconnected(ComponentName componentName);

    public PlayerServiceConnectionHandler(Context context) {
        if (context == null) {
            throw new IllegalArgumentException("Context not allowed to be null.");
        }
        this.mContext = context;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.video.common.PlayerServiceConnectionHandler$2 */
    static /* synthetic */ class C06922 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$album$video$common$PlayerServiceConnectionHandler$State */
        static final /* synthetic */ int[] f111xbb004cac;

        static {
            int[] iArr = new int[State.values().length];
            f111xbb004cac = iArr;
            try {
                iArr[State.NOT_TRIED.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f111xbb004cac[State.CONNECTING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f111xbb004cac[State.CONNECTED.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f111xbb004cac[State.SERVICE_UNAVAILABLE.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    public void connect() {
        int i = C06922.f111xbb004cac[this.mState.ordinal()];
        if (i == 1) {
            connectImpl();
        } else if (i == 3) {
            onConnected(this.mComponentName, this.mService);
        } else {
            if (i != 4) {
                return;
            }
            onConnected(null, null);
        }
    }

    public void disconnect() {
        disconnectImpl(State.NOT_TRIED);
    }

    protected Context getContext() {
        return this.mContext;
    }

    private void connectImpl() {
        boolean zBindService;
        Intent startIntent = getStartIntent();
        if (startIntent != null && this.mContext.startService(startIntent) == null) {
            Logger.m66e("Service is not exist with this name : " + startIntent.getAction());
            this.mState = State.SERVICE_UNAVAILABLE;
            onConnected(null, null);
            return;
        }
        Intent bindIntent = getBindIntent();
        if (bindIntent != null) {
            synchronized (this.mServiceConnection) {
                zBindService = this.mContext.bindService(bindIntent, this.mServiceConnection, 1);
                if (zBindService) {
                    this.mState = State.CONNECTING;
                } else {
                    Logger.m66e("connection failed.");
                    this.mState = State.SERVICE_UNAVAILABLE;
                }
            }
            if (zBindService) {
                return;
            }
            onConnected(null, null);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void disconnectImpl(State state) {
        synchronized (this.mServiceConnection) {
            int i = C06922.f111xbb004cac[this.mState.ordinal()];
            if (i == 2 || i == 3) {
                try {
                    this.mContext.unbindService(this.mServiceConnection);
                } catch (IllegalArgumentException e) {
                    Logger.m71w("unbindService failed.", e);
                }
                this.mService = null;
                this.mComponentName = null;
                this.mState = state;
            } else {
                this.mService = null;
                this.mComponentName = null;
                this.mState = state;
            }
            throw th;
        }
    }
}
