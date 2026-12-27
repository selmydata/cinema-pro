package com.sonymobile.cinemapro;

import android.os.Bundle;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.FragmentManager;
import androidx.fragment.app.FragmentTransaction;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import com.sonymobile.cinemapro.view.fragment.CommonTutorialFragment;
import com.sonymobile.cinemapro.view.fragment.NoImageTutorialFragment;
import com.sonymobile.cinemapro.view.tutorial.TutorialType;

/* JADX INFO: loaded from: classes.dex */
public class SettingInfoActivity extends AppCompatActivity {
    public static final String KEY_TUTORIAL_TYPE = "key_tutorial_type";

    public enum LayoutType {
        INFO_PAGE_COMMON,
        INFO_PAGE_NO_IMAGE
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        Fragment fragmentNewInstance;
        super.onCreate(bundle);
        if (!PlatformCapability.isPrepared() || !PermissionsUtil.arePermissionsGranted(this)) {
            finish();
            return;
        }
        setContentView(C1007R.layout.tutorial_setting_info_base_layout);
        TutorialType tutorialType = (TutorialType) getIntent().getSerializableExtra(KEY_TUTORIAL_TYPE, TutorialType.class);
        if (tutorialType == null) {
            finish();
            return;
        }
        if (tutorialType.getLayoutType() == LayoutType.INFO_PAGE_NO_IMAGE) {
            fragmentNewInstance = NoImageTutorialFragment.newInstance(tutorialType);
        } else {
            fragmentNewInstance = CommonTutorialFragment.newInstance(tutorialType);
        }
        launchFragment(fragmentNewInstance);
    }

    private void launchFragment(Fragment fragment) {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.addToBackStack(fragment.getClass().getSimpleName());
        fragmentTransactionBeginTransaction.replace(C1007R.id.content_frame, fragment, fragment.getClass().getSimpleName());
        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        supportFragmentManager.executePendingTransactions();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        hideSystemUi();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        finish();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
        if (getSupportFragmentManager().getBackStackEntryCount() == 0) {
            finish();
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public void onWindowFocusChanged(boolean z) {
        super.onWindowFocusChanged(z);
        if (z) {
            hideSystemUi();
        }
    }

    private void hideSystemUi() {
        WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.hide(WindowInsets.Type.statusBars());
            windowInsetsController.hide(WindowInsets.Type.captionBar());
            windowInsetsController.setSystemBarsBehavior(2);
        }
    }
}
