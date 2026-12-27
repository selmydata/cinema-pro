package com.sonyericsson.mediaproxy.playerservice.manager.playanywhere;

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
public class PlayAnywherePlayerServiceCreator extends PlayerServiceCreator {
    private static final boolean DOLOGGING = false;
    private static final String PA_PLAYER_SERVICE_CLASS_NAME = "com.sonymobile.playanywhere.player.PlayAnywherePlayerService";
    private static final String PA_PLAYER_SERVICE_INTENT_ACTION = "com.sonymobile.playanywhere.intent.action.PLAYANYWHERE_PLAYER_SERVICE";
    private static final String PA_PLAYER_SERVICE_PACKAGE_NAME = "com.sonymobile.playanywhere";
    private boolean mBinded;
    private IPlayerService mPlayerService;
    private ServiceConnection mServiceConnection;

    public PlayAnywherePlayerServiceCreator(Context context, int i, String str, PlayerServiceManager.PlayerServiceListener playerServiceListener) {
        super(context, i, str, playerServiceListener);
        this.mServiceConnection = new ServiceConnection() { // from class: com.sonyericsson.mediaproxy.playerservice.manager.playanywhere.PlayAnywherePlayerServiceCreator.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                PlayAnywherePlayerServiceCreator.this.mPlayerService = IPlayerService.Stub.asInterface(iBinder);
                try {
                    PlayAnywherePlayerServiceCreator.this.mPlayerService.setPlayerId(PlayAnywherePlayerServiceCreator.this.mPlayerServiceId);
                    PlayerServiceManager.PlayerServiceListener listener = PlayAnywherePlayerServiceCreator.this.getListener();
                    if (listener != null) {
                        listener.onPlayerCreated(PlayAnywherePlayerServiceCreator.this.getRequestId(), PlayAnywherePlayerServiceCreator.this.mPlayerService);
                    }
                } catch (RemoteException unused) {
                    Log.e(Constants.LOG_TAG, "Failed to setup PlayAnywhere Player!");
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                PlayerServiceManager.PlayerServiceListener listener = PlayAnywherePlayerServiceCreator.this.getListener();
                if (listener != null) {
                    listener.onPlayerDisconnected(PlayAnywherePlayerServiceCreator.this.getRequestId(), PlayAnywherePlayerServiceCreator.this.mPlayerService);
                }
            }
        };
    }

    @Override // com.sonyericsson.mediaproxy.playerservice.manager.PlayerServiceCreator
    public void create() {
        Intent intent = new Intent(PA_PLAYER_SERVICE_INTENT_ACTION);
        intent.setComponent(new ComponentName(PA_PLAYER_SERVICE_PACKAGE_NAME, PA_PLAYER_SERVICE_CLASS_NAME));
        if (getContext().startService(intent) == null) {
            Log.e(Constants.LOG_TAG, "Failed to start PlayAnywhere service!");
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
