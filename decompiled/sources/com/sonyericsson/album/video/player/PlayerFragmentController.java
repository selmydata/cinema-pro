package com.sonyericsson.album.video.player;

import android.app.Activity;
import android.app.FragmentManager;
import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.View;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.player.engine.IMediaPlayerEngine;

/* JADX INFO: loaded from: classes.dex */
public class PlayerFragmentController {
    private final Activity mActivity;
    private final FragmentManager mFragmentManager;
    private final IntentParameterHolder mIntentParameterHolder;
    private boolean mIsAddRouteListener;
    private boolean mIsBackgroundScanStarted;
    private boolean mIsInitialized;
    private boolean mNeedReplacePlayerFragment;
    private final PlaybackTracker mPlaybackTracker;
    private final PlayerTransitionManager mPlayerTransitionManager;
    private StorageBroadcastReceiver mStorageBroadcastReceiver;
    private final StorageBroadcastReceiver.Listener mStorageListner = new StorageBroadcastReceiver.Listener() { // from class: com.sonyericsson.album.video.player.PlayerFragmentController.1
        @Override // com.sonyericsson.album.video.player.StorageBroadcastReceiver.Listener
        public void onFinish() {
            PlayerFragmentController.this.mPlayerTransitionManager.start(PlayerFragmentController.this.mActivity, new Intent(Constants.Intent.ACTION_FINISH_PLAYER));
        }
    };
    private boolean mAutoStart = true;

    public void onPause() {
    }

    public PlayerFragmentController(Activity activity, FragmentManager fragmentManager, PlayerTransitionManager playerTransitionManager) {
        if (activity == null || fragmentManager == null || playerTransitionManager == null) {
            throw new IllegalArgumentException("Params is null");
        }
        this.mFragmentManager = fragmentManager;
        this.mActivity = activity;
        this.mPlayerTransitionManager = playerTransitionManager;
        this.mIntentParameterHolder = new IntentParameterHolder(activity);
        this.mPlaybackTracker = new PlaybackTracker(activity);
    }

    public void initPlayback(Intent intent) {
        if (this.mIsInitialized) {
            return;
        }
        this.mIsInitialized = true;
        registerBackgroundScanClientIfNeed();
        addMediaRouteListenerIfNeed();
        updatePlaybackIntent(intent);
        this.mPlaybackTracker.startPlaybackTrack();
    }

    public void finishPlayback() {
        removeMediaRouteListenerIfNeed();
        unregisterBackgroundScanClientIfNeed();
        StorageBroadcastReceiver storageBroadcastReceiver = this.mStorageBroadcastReceiver;
        if (storageBroadcastReceiver != null) {
            storageBroadcastReceiver.unregister();
            this.mStorageBroadcastReceiver = null;
        }
        this.mIntentParameterHolder.clear();
        this.mIsInitialized = false;
        this.mPlaybackTracker.stopPlaybackTrack();
    }

    public void updatePlaybackIntent(Intent intent) {
        if (this.mIsInitialized) {
            this.mIntentParameterHolder.setInitParameter(intent);
            StorageBroadcastReceiver storageBroadcastReceiver = this.mStorageBroadcastReceiver;
            if (storageBroadcastReceiver != null) {
                storageBroadcastReceiver.unregister();
                this.mStorageBroadcastReceiver = null;
            }
            StorageBroadcastReceiver storageBroadcastReceiver2 = new StorageBroadcastReceiver(this.mActivity, this.mStorageListner, this.mIntentParameterHolder.getIntent(), this);
            this.mStorageBroadcastReceiver = storageBroadcastReceiver2;
            storageBroadcastReceiver2.register();
        }
    }

    public boolean isInitialized() {
        return this.mIsInitialized;
    }

    public void onResume() {
        StorageBroadcastReceiver storageBroadcastReceiver = this.mStorageBroadcastReceiver;
        if (storageBroadcastReceiver != null) {
            storageBroadcastReceiver.setSavedInstanceStateCalled(false);
        }
        if (getPlayerFragment() != null && this.mNeedReplacePlayerFragment) {
            startReplacePlayerFragment(true);
            this.mNeedReplacePlayerFragment = false;
        }
    }

    public void onStart() {
        if (getPlayerFragment() == null) {
            return;
        }
        addMediaRouteListenerIfNeed();
        registerBackgroundScanClientIfNeed();
    }

    public void onStop() {
        removeMediaRouteListenerIfNeed();
        unregisterBackgroundScanClientIfNeed();
    }

    public void onError() {
        PlayerFragment playerFragment = getPlayerFragment();
        if (playerFragment != null) {
            Bundle bundle = new Bundle();
            bundle.putString(IMediaPlayerEngine.KEY_BUNDLE_ERROR_MESSAGE, this.mActivity.getString(C0686R.string.video_playback_error_generic_failure_txt));
            playerFragment.onPlaybackError(bundle);
        }
    }

    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PlayerFragment playerFragment = getPlayerFragment();
        if (playerFragment == null) {
            return false;
        }
        return playerFragment.onKeyDown(i, keyEvent);
    }

    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        PlayerFragment playerFragment = getPlayerFragment();
        if (playerFragment == null) {
            return false;
        }
        return playerFragment.onKeyUp(i, keyEvent);
    }

    public void onSaveInstanceState(Bundle bundle) {
        StorageBroadcastReceiver storageBroadcastReceiver = this.mStorageBroadcastReceiver;
        if (storageBroadcastReceiver != null) {
            storageBroadcastReceiver.setSavedInstanceStateCalled(true);
        }
    }

    public Intent getIntent() {
        return this.mIntentParameterHolder.getIntent();
    }

    public boolean hasFocus() {
        View view;
        PlayerFragment playerFragment = getPlayerFragment();
        if (playerFragment == null || (view = playerFragment.getView()) == null) {
            return false;
        }
        return view.hasFocus();
    }

    public PlayerFragment getPlayerFragment() {
        return (PlayerFragment) this.mFragmentManager.findFragmentByTag(PlayerFragment.FRAGMENT_TAG);
    }

    private void registerBackgroundScanClientIfNeed() {
        if (this.mIsBackgroundScanStarted) {
            return;
        }
        this.mIsBackgroundScanStarted = true;
    }

    private void unregisterBackgroundScanClientIfNeed() {
        if (this.mIsBackgroundScanStarted) {
            this.mIsBackgroundScanStarted = false;
        }
    }

    private void addMediaRouteListenerIfNeed() {
        if (this.mIsAddRouteListener) {
            return;
        }
        this.mIsAddRouteListener = true;
    }

    private void removeMediaRouteListenerIfNeed() {
        if (this.mIsAddRouteListener) {
            this.mIsAddRouteListener = false;
        }
    }

    private void removeCapability(boolean z) {
        if (!z || this.mIntentParameterHolder.getIntent() == null) {
            return;
        }
        this.mIntentParameterHolder.removeExtra(Constants.CAPABILITY_PREFS);
    }

    private void startReplacePlayerFragment(boolean z) {
        if (this.mIntentParameterHolder.getIntent() != null) {
            this.mIntentParameterHolder.putExtra(Constants.Intent.KEY_CHECK_REMOTE_PLAYBACK, z);
            this.mIntentParameterHolder.putExtra(Constants.Intent.KEY_AUTO_START, this.mAutoStart);
            this.mPlayerTransitionManager.start(this.mActivity, this.mIntentParameterHolder.getIntent());
        }
    }
}
