package com.sonyericsson.album.video.player;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.text.TextUtils;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.VideoTypeChecker;

/* JADX INFO: loaded from: classes.dex */
public class StorageBroadcastReceiver extends BroadcastReceiver {
    private final Activity mActivity;
    private final PlayerFragmentController mFragmentController;
    private final Intent mIntentParameter;
    private boolean mIsSavedInstanceStateCalled = false;
    private final Listener mListener;
    private boolean mStorageRemove;

    public interface Listener {
        void onFinish();
    }

    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        String action = intent.getAction();
        if (action.equals("android.intent.action.MEDIA_EJECT") || action.equals("android.intent.action.MEDIA_UNMOUNTED") || action.equals("android.intent.action.MEDIA_BAD_REMOVAL") || action.equals("android.intent.action.MEDIA_REMOVED")) {
            onMediaUnavailable(intent);
        }
    }

    public StorageBroadcastReceiver(Activity activity, Listener listener, Intent intent, PlayerFragmentController playerFragmentController) {
        if (activity == null) {
            throw new IllegalArgumentException("Param is null");
        }
        this.mActivity = activity;
        this.mListener = listener;
        this.mIntentParameter = intent;
        this.mFragmentController = playerFragmentController;
    }

    public void register() {
        IntentFilter intentFilter = new IntentFilter("android.intent.action.MEDIA_UNMOUNTED");
        intentFilter.addAction("android.intent.action.MEDIA_EJECT");
        intentFilter.addAction("android.intent.action.MEDIA_BAD_REMOVAL");
        intentFilter.addAction("android.intent.action.MEDIA_REMOVED");
        intentFilter.addDataScheme(VideoTypeChecker.SCHEME_FILE);
        this.mActivity.registerReceiver(this, intentFilter);
    }

    public void unregister() {
        this.mActivity.unregisterReceiver(this);
    }

    public void setSavedInstanceStateCalled(boolean z) {
        this.mIsSavedInstanceStateCalled = z;
    }

    private void onMediaUnavailable(Intent intent) {
        Uri videoUri;
        Uri data;
        if (this.mIsSavedInstanceStateCalled || this.mStorageRemove || (videoUri = getVideoUri(getPlaylistSeed())) == null || TextUtils.isEmpty(videoUri.getScheme()) || (data = intent.getData()) == null || !"content".equals(videoUri.getScheme())) {
            return;
        }
        PlayerFragmentController playerFragmentController = this.mFragmentController;
        PlayerFragment playerFragment = playerFragmentController != null ? playerFragmentController.getPlayerFragment() : null;
        if (playerFragment == null || playerFragment.isUnmountedContents(data.getPath())) {
            this.mStorageRemove = true;
            Listener listener = this.mListener;
            if (listener != null) {
                listener.onFinish();
            }
        }
    }

    private PlaylistSeed getPlaylistSeed() {
        Intent intent = this.mIntentParameter;
        if (intent == null) {
            intent = this.mActivity.getIntent();
        }
        return (PlaylistSeed) intent.getParcelableExtra(Constants.PLAYLIST_SEED, PlaylistSeed.class);
    }

    private Uri getVideoUri(PlaylistSeed playlistSeed) {
        if (playlistSeed != null) {
            return playlistSeed.getParams().getUri();
        }
        Intent intent = this.mIntentParameter;
        if (intent == null) {
            intent = this.mActivity.getIntent();
        }
        return intent.getData();
    }
}
