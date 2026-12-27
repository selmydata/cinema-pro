package com.sonyericsson.mediaproxy.playerservice.manager.dlna;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.RemoteException;
import android.util.Log;
import com.sonyericsson.mediaproxy.playerservice.IPlayerService;
import com.sonyericsson.mediaproxy.playerservice.common.Constants;
import com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceCreator;
import com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceManager;

/* JADX INFO: loaded from: classes.dex */
public class DlnaPlayerServiceCreator extends PlayerServiceCreator {
    private static final String DLNA_SERVICE_CLASS_NAME = "com.sonyericsson.dlna.pushplayer2.service.PushServiceImpl";
    private static final String DLNA_SERVICE_INTENT_ACTION = "com.sonyericsson.dlna.intent.action.BIND_PUSH_SERVICE";
    private static final String DLNA_SERVICE_PACKAGE_NAME = "com.sonyericsson.dlna";
    private static final boolean DOLOGGING = false;
    private boolean mBinded;
    private IPlayerService mPlayerService;
    private final ServiceConnection mServiceConnection;

    public DlnaPlayerServiceCreator(Context context, int i, String str, PlayerServiceManager.PlayerServiceListener playerServiceListener) {
        super(context, i, str, playerServiceListener);
        this.mServiceConnection = new ServiceConnection() { // from class: com.sonyericsson.mediaproxy.playerservice.manager.dlna.DlnaPlayerServiceCreator.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                DlnaPlayerServiceCreator.this.mPlayerService = IPlayerService.Stub.asInterface(iBinder);
                try {
                    if (!IPlayerService.class.getName().equals(DlnaPlayerServiceCreator.this.mPlayerService.asBinder().getInterfaceDescriptor())) {
                        return;
                    } else {
                        DlnaPlayerServiceCreator.this.mPlayerService.setPlayerId(DlnaPlayerServiceCreator.this.mPlayerServiceId);
                    }
                } catch (RemoteException unused) {
                }
                PlayerServiceManager.PlayerServiceListener listener = DlnaPlayerServiceCreator.this.getListener();
                if (listener != null) {
                    listener.onPlayerCreated(DlnaPlayerServiceCreator.this.getRequestId(), DlnaPlayerServiceCreator.this.mPlayerService);
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                PlayerServiceManager.PlayerServiceListener listener = DlnaPlayerServiceCreator.this.getListener();
                if (listener != null) {
                    listener.onPlayerDisconnected(DlnaPlayerServiceCreator.this.getRequestId(), DlnaPlayerServiceCreator.this.mPlayerService);
                }
            }
        };
    }

    @Override // com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceCreator
    public void create() {
        Intent intent = new Intent(DLNA_SERVICE_INTENT_ACTION);
        intent.setComponent(new ComponentName(DLNA_SERVICE_PACKAGE_NAME, DLNA_SERVICE_CLASS_NAME));
        if (getContext().startService(intent) == null) {
            Log.e(Constants.LOG_TAG, "Failed to start DLNA service!");
        }
        this.mBinded = getContext().bindService(intent, this.mServiceConnection, 1);
    }

    @Override // com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceCreator
    public void disconnect() {
        if (this.mBinded) {
            getContext().unbindService(this.mServiceConnection);
            setListener(null);
            this.mPlayerService = null;
            this.mBinded = false;
        }
    }

    @Override // com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceCreator
    public IPlayerService getPlayerService() {
        return this.mPlayerService;
    }
}
