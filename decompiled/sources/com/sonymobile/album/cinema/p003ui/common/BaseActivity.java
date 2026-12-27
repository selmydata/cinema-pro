package com.sonymobile.album.cinema.p003ui.common;

import android.content.Intent;
import android.os.Bundle;
import android.view.MenuItem;
import android.view.WindowInsetsController;
import androidx.appcompat.view.ActionMode;
import androidx.appcompat.widget.Toolbar;
import androidx.core.app.NavUtils;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.DialogManager;
import com.sonymobile.album.cinema.common.dialog.OnDialogResultListener;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.album.cinema.common.view.ToolbarActionMode;
import com.sonymobile.album.cinema.debug.LogTag;
import com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate;
import com.sonymobile.album.cinema.util.AndroidIntents;
import com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity;
import com.sonymobile.cinemapro.common.util.PermissionUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageBroadcastReceiver;

/* JADX INFO: loaded from: classes.dex */
public abstract class BaseActivity extends AccessPermissionCheckActivity implements OnDialogResultListener, IddScreenEventDelegate.Holder {
    public static final String REQUEST_CONFIRM_PERMISSION_USAGE = "REQUEST_CONFIRM_PERMISSION_USAGE";
    private Toolbar mActionBar;
    private Toolbar mAppBar;
    public DialogManager mDialogManager;
    private IddScreenEventDelegate mIddScreenEventDelegate = new IddScreenEventDelegate(this);
    private StorageBroadcastReceiver mReceiver;

    public abstract void onStorageMounted();

    public abstract void onStorageUnmounted();

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        IddManager.init(getApplicationContext(), LogTag.IDD, false);
        DialogManager dialogManagerFrom = DialogManager.from(getSupportFragmentManager());
        this.mDialogManager = dialogManagerFrom;
        dialogManagerFrom.setOnDialogResultListener(this);
        StorageBroadcastReceiver storageBroadcastReceiver = new StorageBroadcastReceiver(this, new StorageBroadcastReceiver.Listener() { // from class: com.sonymobile.album.cinema.ui.common.BaseActivity.1
            @Override // com.sonymobile.cinemapro.common.util.storage.StorageBroadcastReceiver.Listener
            public void onUnmounted() {
                BaseActivity.this.onStorageUnmounted();
            }

            @Override // com.sonymobile.cinemapro.common.util.storage.StorageBroadcastReceiver.Listener
            public void onMounted() {
                BaseActivity.this.onStorageMounted();
            }
        });
        this.mReceiver = storageBroadcastReceiver;
        storageBroadcastReceiver.register();
        this.mIddScreenEventDelegate.onCreate(bundle);
    }

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        this.mIddScreenEventDelegate.onStart();
        if (PermissionUtils.hasStoragePermission(this) || this.mDialogManager.isShowing(REQUEST_CONFIRM_PERMISSION_USAGE)) {
            return;
        }
        PermissionUtils.requestStoragePermission(this, 101);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.mIddScreenEventDelegate.onResume();
        if (PermissionUtils.hasStoragePermission(this)) {
            getDialogManager().dismissDialog(REQUEST_CONFIRM_PERMISSION_USAGE);
        }
    }

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        this.mIddScreenEventDelegate.onSaveInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        this.mIddScreenEventDelegate.onPause();
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        this.mIddScreenEventDelegate.onStop();
        super.onStop();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        StorageBroadcastReceiver storageBroadcastReceiver = this.mReceiver;
        if (storageBroadcastReceiver != null) {
            storageBroadcastReceiver.unregister();
        }
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == 16908332) {
            Intent parentActivityIntent = NavUtils.getParentActivityIntent(this);
            if (parentActivityIntent == null) {
                finish();
                return true;
            }
            parentActivityIntent.addFlags(67108864);
            startActivity(parentActivityIntent);
            finish();
            return true;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 101) {
            if (iArr.length <= 0 || PermissionUtils.hasStoragePermission(this) || this.mDialogManager.isShowing(REQUEST_CONFIRM_PERMISSION_USAGE)) {
                return;
            }
            getDialogManager().showDialogForResult(CinemaDialogs.newPermissionDialog(this, "android.permission.READ_EXTERNAL_STORAGE", C0877R.string.cine_arch_dialog_permission_message_2_txt), REQUEST_CONFIRM_PERMISSION_USAGE);
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.appcompat.app.AppCompatCallback
    public ActionMode onWindowStartingSupportActionMode(ActionMode.Callback callback) {
        if (this.mActionBar != null) {
            return new ToolbarActionMode(this.mActionBar, callback);
        }
        return super.onWindowStartingSupportActionMode(callback);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.appcompat.app.AppCompatCallback
    public void onSupportActionModeStarted(ActionMode actionMode) {
        super.onSupportActionModeStarted(actionMode);
        Toolbar toolbar = this.mActionBar;
        if (toolbar != null) {
            toolbar.setVisibility(0);
            this.mAppBar.setVisibility(4);
            WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
            if (windowInsetsController != null) {
                windowInsetsController.setSystemBarsAppearance(8, 8);
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.appcompat.app.AppCompatCallback
    public void onSupportActionModeFinished(ActionMode actionMode) {
        Toolbar toolbar = this.mActionBar;
        if (toolbar != null) {
            toolbar.setVisibility(8);
            this.mAppBar.setVisibility(0);
            WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
            if (windowInsetsController != null) {
                windowInsetsController.setSystemBarsAppearance(0, 8);
            }
        }
        super.onSupportActionModeFinished(actionMode);
    }

    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        if (str.equals(REQUEST_CONFIRM_PERMISSION_USAGE)) {
            if (i == -1) {
                AndroidIntents.startAppSettingsActivity(this, getPackageName());
            } else {
                finish();
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity
    public void setSupportActionBar(Toolbar toolbar) {
        super.setSupportActionBar(toolbar);
        this.mAppBar = toolbar;
    }

    public void setActionModeBar(Toolbar toolbar) {
        this.mActionBar = toolbar;
    }

    public DialogManager getDialogManager() {
        return this.mDialogManager;
    }

    @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate.Holder
    public IddScreenEventDelegate getIddScreenEventDelegate() {
        return this.mIddScreenEventDelegate;
    }
}
