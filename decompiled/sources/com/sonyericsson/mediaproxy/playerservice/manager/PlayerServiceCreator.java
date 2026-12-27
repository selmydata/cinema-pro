package com.sonyericsson.mediaproxy.playerservice.manager;

import android.content.Context;
import com.sonyericsson.mediaproxy.playerservice.IPlayerService;

/* JADX INFO: loaded from: classes.dex */
public abstract class PlayerServiceCreator {
    private final Context mContext;
    private PlayerServiceManager.PlayerServiceListener mListener;
    protected final String mPlayerServiceId;
    private final int mRequestId;

    public abstract void create();

    public abstract void disconnect();

    public abstract IPlayerService getPlayerService();

    public PlayerServiceCreator(Context context, int i, String str, PlayerServiceManager.PlayerServiceListener playerServiceListener) {
        if (context == null) {
            throw new IllegalArgumentException("Context not allowed to be null");
        }
        if (playerServiceListener == null) {
            throw new IllegalArgumentException("Listener not allowed to be null");
        }
        this.mContext = context;
        this.mRequestId = i;
        this.mPlayerServiceId = str;
        this.mListener = playerServiceListener;
    }

    public int getRequestId() {
        return this.mRequestId;
    }

    public void setListener(PlayerServiceManager.PlayerServiceListener playerServiceListener) {
        this.mListener = playerServiceListener;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public PlayerServiceManager.PlayerServiceListener getListener() {
        return this.mListener;
    }

    protected Context getContext() {
        return this.mContext;
    }
}
