package com.sonymobile.cinemapro;

import android.content.Intent;
import android.os.Bundle;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.p005mr.MrUserOperationListener;
import com.sonymobile.cinemapro.p005mr.fragment.MemoryRecallSlotItem;
import com.sonymobile.cinemapro.p005mr.fragment.MrSettingDetailFragment;
import com.sonymobile.cinemapro.p005mr.fragment.MrSettingItemBuilder;
import com.sonymobile.cinemapro.p005mr.fragment.MrSlotListFragment;
import com.sonymobile.cinemapro.p005mr.setting.MrManager;
import com.sonymobile.cinemapro.p005mr.setting.MrSettings;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class MrBaseActivity extends AppCompatActivity implements MrUserOperationListener {
    public static final String EXTRA_CURRENT_PROJECT_FPS = "current_project_fps";
    public static final String EXTRA_CURRENT_RESOLUTION = "current_resolution";
    public static final String EXTRA_IS_PROJECT_INFO_EXISTS = "is_project_info_exists";
    public static final String EXTRA_KEY_CAMERA_SETTINGS = "camera_settings";
    public static final String EXTRA_KEY_COMMON_SETTINGS = "common_settings";
    public static final int EXTRA_KEY_RESULT_NO_ACTION = 0;
    public static final String EXTRA_KEY_RESULT_TYPE = "mr_result";
    public static final String EXTRA_KEY_SLOT_NUM = "saved_or_loaded_slot_number";
    public static final int RESULT_LOAD_SETTING_FAILED = 3;
    public static final int RESULT_LOAD_SETTING_SUCCESS = 2;
    public static final int RESULT_OVERWRITE_SUCCESS = 1;
    private static final String STATE_IS_SAVED = "is_saved";
    private static final String STATE_LAST_SELECTED_SLOT_ITEM_KEY = "last_camera_slot_item";
    protected SlotItem mLastSelectedSlotItem;
    protected MrManager mMrManager;
    protected Intent resultIntent = new Intent();

    @Override // com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onLoadSettings() {
    }

    @Override // com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onOverWriteSettings() {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onCreate invoked");
        }
        super.onCreate(bundle);
        if (!PlatformCapability.isPrepared() || !PermissionsUtil.arePermissionsGranted(this)) {
            finish();
            return;
        }
        setContentView(C1007R.layout.activity_memory_recall);
        this.mMrManager = new MrManager(this);
        this.resultIntent.putExtra(EXTRA_KEY_RESULT_TYPE, 0);
        setResult(0, this.resultIntent);
        if (bundle != null) {
            boolean z = bundle.getBoolean(STATE_IS_SAVED, false);
            this.mLastSelectedSlotItem = (SlotItem) bundle.getSerializable(STATE_LAST_SELECTED_SLOT_ITEM_KEY, SlotItem.class);
            if (z) {
                return;
            }
        }
        launchMrSlotListFragment(MrSettingItemBuilder.createMrSlotItems(this, this.mMrManager));
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onResume invoked");
        }
        super.onResume();
        hideSystemUi();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause invoked");
        }
        super.onPause();
        this.mMrManager.apply();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onPause invoked");
        }
        super.onDestroy();
        if (this.mMrManager != null) {
            this.mMrManager = null;
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (CamLog.DEBUG) {
            CamLog.m77d("onBackPressed invoked");
        }
        if (getSupportFragmentManager().getBackStackEntryCount() == 0) {
            this.mMrManager.apply();
            setResult(-1, this.resultIntent);
        }
        super.onBackPressed();
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onWindowFocusChanged invoked");
        }
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemUi();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        if (CamLog.DEBUG) {
            CamLog.m77d("onSaveInstanceState invoked");
        }
        super.onSaveInstanceState(bundle);
        bundle.putBoolean(STATE_IS_SAVED, true);
        SlotItem slotItem = this.mLastSelectedSlotItem;
        if (slotItem != null) {
            bundle.putSerializable(STATE_LAST_SELECTED_SLOT_ITEM_KEY, slotItem);
        }
    }

    @Override // com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onSlotItemSelected(SlotItem slotItem) {
        this.mLastSelectedSlotItem = slotItem;
    }

    protected void launchMrSettingDetailFragment(String str, MrSettings mrSettings) {
        Fragment fragmentNewInstance = MrSettingDetailFragment.newInstance(str, mrSettings);
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.addToBackStack(fragmentNewInstance.getClass().getSimpleName());
        fragmentTransactionBeginTransaction.replace(C1007R.id.content_frame, fragmentNewInstance, fragmentNewInstance.getClass().getSimpleName());
        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        supportFragmentManager.executePendingTransactions();
    }

    private void launchMrSlotListFragment(List<MemoryRecallSlotItem> list) {
        Fragment fragmentNewInstance = MrSlotListFragment.newInstance(list);
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.replace(C1007R.id.content_frame, fragmentNewInstance, fragmentNewInstance.getClass().getSimpleName());
        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        supportFragmentManager.executePendingTransactions();
    }

    public boolean isSaveSettings() {
        return this instanceof MrSaveSettingsActivity;
    }

    private void hideSystemUi() {
        WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.hide(WindowInsets.Type.systemBars());
            windowInsetsController.setSystemBarsBehavior(2);
        }
    }
}
