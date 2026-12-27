package com.sonyericsson.album.video.player;

import android.content.Intent;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.Window;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.ActionBarWrapper;
import com.sonyericsson.album.video.common.Config;
import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.UriConverter;
import com.sonyericsson.album.video.common.VideoPerformanceReporter;
import com.sonyericsson.album.video.player.service.VideoPlayerServiceConnectionHandler;
import com.sonyericsson.album.video.security.IPermissionListener;
import com.sonyericsson.album.video.security.PermissionDenyRequiredDialog;
import com.sonyericsson.album.video.security.PermissionManager;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;

/* JADX INFO: loaded from: classes.dex */
public class PlayerActivity extends AppCompatActivity implements PlayerServiceHandleable, PlayerTransitionManagerAccessible, ActionBarWrapper.IActionBarWrapperAccessible {
    public static final String EXTRA_LAUNCHED_FROM_MEIZU = "launched_from_meizu";
    public static final String EXTRA_LAUNCH_FROM_ALBUM = "launch_from_album";
    public static final String EXTRA_SHOW_OVER_LOCK_SCREEN = "show_over_lock_screen";
    private static final String MEIZU_PACKAGE_NAME = "com.fm.media.gallery.sony";
    public static final int REQUEST_LAUNCH_SETTINGS = 1002;
    public static final int REQUEST_STORAGE_ACCESS_PERMISSION = 1001;
    private ActionBarWrapper mActionBarWrapper;
    private VideoPlayerServiceConnectionHandler mConnectionHandler;
    private PermissionManager mPermissionManager;
    private PlayerFragmentController mPlayerFragmentController;
    private PlayerTransitionManager mPlayerTransitionManager;
    private ShutdownBroadcastReceiver mShutdownBroadcastReceiver;
    private final StoragePermissionListener mStoragePermissionListener = new StoragePermissionListener();
    private boolean mReqConnectConnectionHandler = false;
    private boolean mIsAccessPermissionRequesting = false;
    private boolean mIsMultiWindowLaunched = false;
    private PermissionDenyRequiredDialog.DenyRequiredDialogResultCallback mDenyRequiredDialogCallback = new PermissionDenyRequiredDialog.DenyRequiredDialogResultCallback() { // from class: com.sonyericsson.album.video.player.PlayerActivity.1
        @Override // com.sonyericsson.album.video.security.PermissionDenyRequiredDialog.DenyRequiredDialogResultCallback
        public void onProceeded() {
            Intent intent = new Intent();
            intent.setAction("android.settings.APPLICATION_DETAILS_SETTINGS");
            intent.setData(Uri.parse("package:" + PlayerActivity.this.getPackageName()));
            PlayerActivity.this.startActivityForResult(intent, 1002);
        }

        @Override // com.sonyericsson.album.video.security.PermissionDenyRequiredDialog.DenyRequiredDialogResultCallback
        public void onCanceled() {
            PlayerActivity.this.finish();
        }
    };

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        DataSenderManager.getInstance().init(this);
        VideoPerformanceReporter.startMeasure();
        VideoPerformanceReporter.printElapsedTime(VideoPerformanceReporter.Trace.ACTIVITY_ON_CREATE);
        Config.logVersionName();
        setTheme(C0686R.style.Theme_Dark_Player);
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (isInvalidIntent(intent)) {
            showToast(C0686R.string.video_playback_error_generic_failure_txt);
            finish();
            return;
        }
        if (intent.hasExtra(Constants.Intent.KEY_EXTRA_ACCEPT_CTA_PRIVACY_POLICY)) {
            DataSenderManager.getInstance().setIddEnabled(intent.getBooleanExtra(Constants.Intent.KEY_EXTRA_ACCEPT_CTA_PRIVACY_POLICY, true));
        }
        this.mPermissionManager = new PermissionManager(this);
        this.mPlayerTransitionManager = new PlayerTransitionManager(C0686R.id.main_content);
        PlayerFragmentController playerFragmentController = new PlayerFragmentController(this, getFragmentManager(), this.mPlayerTransitionManager);
        this.mPlayerFragmentController = playerFragmentController;
        playerFragmentController.initPlayback(intent);
        setContentView(C0686R.layout.video_activity);
        if (getIntent().getBooleanExtra(Constants.Intent.KEY_SCREEN_ORIENTATION_SENSOR, false)) {
            setRequestedOrientation(4);
        } else {
            setRequestedOrientation(-1);
        }
        setSupportActionBar((Toolbar) findViewById(C0686R.id.toolbar));
        if (getPlayerFragment() == null) {
            this.mPlayerFragmentController.getIntent().putExtra(Constants.Intent.KEY_CHECK_REMOTE_PLAYBACK, true);
            this.mPlayerFragmentController.getIntent().putExtra(EXTRA_LAUNCHED_FROM_MEIZU, MEIZU_PACKAGE_NAME.equals(getCallingPackage()));
            this.mPlayerTransitionManager.start(this, this.mPlayerFragmentController.getIntent());
        }
        this.mConnectionHandler = new VideoPlayerServiceConnectionHandler(this);
        if (!arePermissionGranted()) {
            this.mConnectionHandler.setPermissionStatus(false);
            this.mPermissionManager.requestPermissions(3, this.mStoragePermissionListener);
        } else {
            StorageType storageType = getStorageType();
            if (!StorageUtil.isStorageAccessGranted(this, storageType)) {
                this.mConnectionHandler.setPermissionStatus(false);
                startStorageAccessPermission(storageType);
            }
        }
        this.mReqConnectConnectionHandler = false;
        this.mShutdownBroadcastReceiver = new ShutdownBroadcastReceiver(this);
        this.mActionBarWrapper = new ActionBarWrapper(this, C0686R.id.main_content);
    }

    private boolean isInvalidIntent(Intent intent) {
        return intent == null || intent.getData() == null;
    }

    private boolean isInvalidUri() {
        return UriConverter.convertPhotosUri(this, getIntent().getData()) == null;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.onSaveInstanceState(bundle);
        }
        ShutdownBroadcastReceiver shutdownBroadcastReceiver = this.mShutdownBroadcastReceiver;
        if (shutdownBroadcastReceiver != null) {
            shutdownBroadcastReceiver.setFragmentTransactionAllowed(false);
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        getWindow().getDecorView().setSystemUiVisibility(4100);
        if (arePermissionGranted()) {
            boolean z = !isInvalidUri() && StorageUtil.isStorageAccessGranted(this, getStorageType());
            this.mConnectionHandler.setPermissionStatus(z);
            if (z) {
                doResume();
            } else {
                if (this.mIsAccessPermissionRequesting) {
                    return;
                }
                this.mPlayerFragmentController.onError();
            }
        }
    }

    private void doResume() {
        if (isInMultiWindowMode() && !this.mIsMultiWindowLaunched) {
            launchMultiWindow();
            return;
        }
        if (!this.mReqConnectConnectionHandler) {
            this.mConnectionHandler.connect();
            this.mReqConnectConnectionHandler = true;
        }
        ShutdownBroadcastReceiver shutdownBroadcastReceiver = this.mShutdownBroadcastReceiver;
        if (shutdownBroadcastReceiver != null) {
            shutdownBroadcastReceiver.setFragmentTransactionAllowed(true);
        }
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.onResume();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.onPause();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStart() {
        super.onStart();
        Intent intent = getIntent();
        boolean booleanExtra = intent.getBooleanExtra(EXTRA_SHOW_OVER_LOCK_SCREEN, false);
        boolean booleanExtra2 = intent.getBooleanExtra(EXTRA_LAUNCH_FROM_ALBUM, false);
        if (booleanExtra && booleanExtra2) {
            setShowOverLockScreen(true);
        }
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.onStart();
        }
        ShutdownBroadcastReceiver shutdownBroadcastReceiver = this.mShutdownBroadcastReceiver;
        if (shutdownBroadcastReceiver != null) {
            shutdownBroadcastReceiver.register();
        }
    }

    private void setShowOverLockScreen(boolean z) {
        Window window = getWindow();
        if (z) {
            window.addFlags(524288);
        } else {
            window.clearFlags(524288);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onStop() {
        super.onStop();
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.onStop();
        }
        ShutdownBroadcastReceiver shutdownBroadcastReceiver = this.mShutdownBroadcastReceiver;
        if (shutdownBroadcastReceiver != null) {
            shutdownBroadcastReceiver.setFragmentTransactionAllowed(false);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController != null) {
            playerFragmentController.finishPlayback();
            this.mPlayerFragmentController = null;
        }
        VideoPlayerServiceConnectionHandler videoPlayerServiceConnectionHandler = this.mConnectionHandler;
        if (videoPlayerServiceConnectionHandler != null) {
            videoPlayerServiceConnectionHandler.disconnect();
            this.mConnectionHandler = null;
        }
        ShutdownBroadcastReceiver shutdownBroadcastReceiver = this.mShutdownBroadcastReceiver;
        if (shutdownBroadcastReceiver != null) {
            shutdownBroadcastReceiver.unregister();
            this.mShutdownBroadcastReceiver = null;
        }
        this.mActionBarWrapper = null;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        ActionBarWrapper actionBarWrapper = this.mActionBarWrapper;
        if (actionBarWrapper != null) {
            actionBarWrapper.onConfigurationChanged(configuration);
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController == null) {
            return super.onKeyDown(i, keyEvent);
        }
        return playerFragmentController.onKeyDown(i, keyEvent) || super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i == 4 && getPlayerFragment() != null) {
            getPlayerFragment().sendPlayerClosedEvent(IddUtilCommon.ClosedBy.BACK_KEY);
        }
        PlayerFragmentController playerFragmentController = this.mPlayerFragmentController;
        if (playerFragmentController == null) {
            return super.onKeyUp(i, keyEvent);
        }
        return playerFragmentController.onKeyUp(i, keyEvent) || super.onKeyUp(i, keyEvent);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, android.app.Activity, android.view.Window.Callback
    public boolean onMenuOpened(int i, Menu menu) {
        if (i == 108) {
            return false;
        }
        return super.onMenuOpened(i, menu);
    }

    @Override // com.sonyericsson.album.video.player.PlayerServiceHandleable
    public VideoPlayerServiceConnectionHandler getServiceConnectionHandler() {
        return this.mConnectionHandler;
    }

    private void showToast(int i) {
        Toast.makeText(getApplicationContext(), getResources().getString(i), 1).show();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        finish();
        startActivity(intent);
    }

    private PlayerFragment getPlayerFragment() {
        return (PlayerFragment) getFragmentManager().findFragmentByTag(PlayerFragment.FRAGMENT_TAG);
    }

    @Override // com.sonyericsson.album.video.player.PlayerTransitionManagerAccessible
    public PlayerTransitionManager getPlayerTransitionManager() {
        return this.mPlayerTransitionManager;
    }

    @Override // com.sonyericsson.album.video.common.ActionBarWrapper.IActionBarWrapperAccessible
    public ActionBarWrapper getActionBarWrapper() {
        return this.mActionBarWrapper;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i == 1001) {
            this.mIsAccessPermissionRequesting = false;
            if (i2 == 2) {
                finish();
                return;
            }
            return;
        }
        if (i != 1002) {
            return;
        }
        if (arePermissionGranted()) {
            if (StorageUtil.isStorageAccessGranted(this, getStorageType())) {
                this.mConnectionHandler.setPermissionStatus(true);
                return;
            } else {
                startStorageAccessPermission(getStorageType());
                return;
            }
        }
        finish();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (this.mPermissionManager.onRequestPermissionsResult(i, strArr, iArr)) {
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private class StoragePermissionListener implements IPermissionListener {
        private StoragePermissionListener() {
        }

        @Override // com.sonyericsson.album.video.security.IPermissionListener
        public void onPermissionResult(PermissionManager.ResultList resultList) {
            if (!resultList.isAllGranted()) {
                PlayerActivity.this.mPermissionManager.showDenyRequiredDialog(3, PlayerActivity.this.mDenyRequiredDialogCallback);
            } else if (!StorageUtil.isStorageAccessGranted(PlayerActivity.this.getApplicationContext(), PlayerActivity.this.getStorageType())) {
                PlayerActivity playerActivity = PlayerActivity.this;
                playerActivity.startStorageAccessPermission(playerActivity.getStorageType());
            } else {
                PlayerActivity.this.mConnectionHandler.setPermissionStatus(true);
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onMultiWindowModeChanged(boolean z) {
        super.onMultiWindowModeChanged(z);
        if (z && StorageUtil.isStorageAccessGranted(this, getStorageType()) && arePermissionGranted() && !this.mIsMultiWindowLaunched) {
            launchMultiWindow();
        }
    }

    private boolean arePermissionGranted() {
        return this.mPermissionManager.checkPermissions(3).isAllGranted();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StorageType getStorageType() {
        StorageType storageType = StorageType.UNKNOWN;
        Uri uriConvertPhotosUri = UriConverter.convertPhotosUri(this, getIntent().getData());
        return uriConvertPhotosUri != null ? StorageUtil.getStorageTypeFromVolumeName(MediaUtils.getCinemaMediaItems(this, uriConvertPhotosUri).getVolumeName()) : storageType;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startStorageAccessPermission(StorageType storageType) {
        if (this.mIsAccessPermissionRequesting || storageType == StorageType.UNKNOWN) {
            return;
        }
        startActivityForResult(StorageAccessPermissionActivity.newIntent(getPackageName(), storageType), 1001);
        this.mIsAccessPermissionRequesting = true;
    }

    private void launchMultiWindow() {
        this.mIsMultiWindowLaunched = true;
        Intent intent = new Intent(getIntent());
        intent.setClass(getApplicationContext(), MultiWindowActivity.class);
        intent.addFlags(33554432);
        startActivity(intent);
        finish();
    }
}
