package com.sonymobile.cinemapro.common.util.storage;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import com.sonyericsson.album.video.common.VideoTypeChecker;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public class StorageBroadcastReceiver extends BroadcastReceiver {
    private final Activity mActivity;
    private final Listener mListener;
    private boolean mStorageRemove;

    public interface Listener {
        void onMounted();

        void onUnmounted();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (CamLog.DEBUG) {
            CamLog.m77d("onReceive() action: " + action);
        }
        if (action == null) {
            return;
        }
        if (action.equals("android.intent.action.MEDIA_EJECT") || action.equals("android.intent.action.MEDIA_UNMOUNTED") || action.equals("android.intent.action.MEDIA_BAD_REMOVAL") || action.equals("android.intent.action.MEDIA_REMOVED")) {
            onMediaUnavailable();
        } else {
            onMediaAvailable();
        }
    }

    public StorageBroadcastReceiver(Activity activity, Listener listener) {
        if (activity == null) {
            throw new IllegalArgumentException("Param is null");
        }
        this.mActivity = activity;
        this.mListener = listener;
        this.mStorageRemove = !StorageUtil.isStorageMounted(activity, StorageType.EXTERNAL_CARD);
    }

    public void register() {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.MEDIA_MOUNTED");
        intentFilter.addAction("android.intent.action.MEDIA_UNMOUNTED");
        intentFilter.addAction("android.intent.action.MEDIA_EJECT");
        intentFilter.addAction("android.intent.action.MEDIA_BAD_REMOVAL");
        intentFilter.addAction("android.intent.action.MEDIA_REMOVED");
        intentFilter.addDataScheme(VideoTypeChecker.SCHEME_FILE);
        this.mActivity.registerReceiver(this, intentFilter);
    }

    public void unregister() {
        this.mActivity.unregisterReceiver(this);
    }

    private void onMediaUnavailable() {
        if (this.mStorageRemove) {
            return;
        }
        this.mStorageRemove = true;
        Listener listener = this.mListener;
        if (listener != null) {
            listener.onUnmounted();
        }
    }

    private void onMediaAvailable() {
        if (this.mStorageRemove) {
            this.mStorageRemove = false;
            Listener listener = this.mListener;
            if (listener != null) {
                listener.onMounted();
            }
        }
    }
}
