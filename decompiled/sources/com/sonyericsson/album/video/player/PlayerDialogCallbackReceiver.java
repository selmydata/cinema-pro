package com.sonyericsson.album.video.player;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import androidx.localbroadcastmanager.content.LocalBroadcastManager;

/* JADX INFO: loaded from: classes.dex */
public class PlayerDialogCallbackReceiver extends BroadcastReceiver {
    private VideoPlayerControllerWrapper mController;
    private boolean mIsRegistered;
    private boolean mShouldPlayAfterDialogDismiss;

    public void register(Activity activity, VideoPlayerControllerWrapper videoPlayerControllerWrapper) {
        if (this.mIsRegistered) {
            return;
        }
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(PlayerFragmentDialog.CALLBACK_ACTION_DISMISSED);
        LocalBroadcastManager.getInstance(activity.getApplicationContext()).registerReceiver(this, intentFilter);
        this.mController = videoPlayerControllerWrapper;
        this.mIsRegistered = true;
    }

    public void unregister(Activity activity) {
        if (this.mIsRegistered) {
            LocalBroadcastManager.getInstance(activity.getApplicationContext()).unregisterReceiver(this);
        }
        this.mIsRegistered = false;
    }

    public void setShouldPlayAfterDialogDismiss(boolean z) {
        this.mShouldPlayAfterDialogDismiss = z;
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        VideoPlayerControllerWrapper videoPlayerControllerWrapper;
        if (PlayerFragmentDialog.CALLBACK_ACTION_DISMISSED.equals(intent.getAction()) && this.mShouldPlayAfterDialogDismiss && (videoPlayerControllerWrapper = this.mController) != null) {
            videoPlayerControllerWrapper.play();
        }
    }
}
