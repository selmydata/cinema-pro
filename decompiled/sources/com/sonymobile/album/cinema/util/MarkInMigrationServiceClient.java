package com.sonymobile.album.cinema.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Message;
import android.os.Messenger;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class MarkInMigrationServiceClient implements ServiceConnection, Handler.Callback {
    static final int MSG_COMPLETE_MIGRATION = 1301;
    static final int MSG_START_MIGRATION = 1300;
    private final WeakReference<Context> mContext;
    private boolean mIsServiceBound;
    private final Handler mReplyMessageHandler = new Handler(Looper.getMainLooper(), this);
    public static final String ACTION_MIGRATE_MARK_IN = "com.sonymobile.album.cinema.intent.action.MIGRATION_SERVICE";
    private static final Intent SERVICE_INTENT = new Intent(ACTION_MIGRATE_MARK_IN).setPackage("com.sonymobile.cinemapro");

    public MarkInMigrationServiceClient(Context context) {
        this.mContext = new WeakReference<>(context);
    }

    public void startMigration() {
        bindInternal();
    }

    public void stopMigration() {
        unbindInternal();
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        Context context = this.mContext.get();
        if (context == null) {
            return;
        }
        try {
            Message messageObtain = Message.obtain();
            messageObtain.what = MSG_START_MIGRATION;
            messageObtain.replyTo = new Messenger(this.mReplyMessageHandler);
            new Messenger(iBinder).send(messageObtain);
            context.startService(SERVICE_INTENT);
        } catch (Exception unused) {
        }
    }

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName componentName) {
        this.mIsServiceBound = false;
    }

    @Override // android.content.ServiceConnection
    public void onNullBinding(ComponentName componentName) {
        unbindInternal();
    }

    @Override // android.os.Handler.Callback
    public boolean handleMessage(Message message) {
        if (message.what != MSG_COMPLETE_MIGRATION) {
            return false;
        }
        unbindInternal();
        return true;
    }

    private void bindInternal() {
        Context context = this.mContext.get();
        if (context == null || this.mIsServiceBound) {
            return;
        }
        this.mIsServiceBound = context.bindService(SERVICE_INTENT, this, 1);
    }

    private void unbindInternal() {
        Context context = this.mContext.get();
        if (context != null && this.mIsServiceBound) {
            try {
                context.unbindService(this);
                this.mIsServiceBound = false;
            } catch (Exception unused) {
            }
        }
    }
}
