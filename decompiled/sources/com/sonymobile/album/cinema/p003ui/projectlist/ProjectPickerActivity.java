package com.sonymobile.album.cinema.p003ui.projectlist;

import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.widget.Toolbar;
import com.google.android.material.tabs.TabLayout;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.p003ui.common.BaseActivity;
import com.sonymobile.album.cinema.util.PlatformUtils;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ProjectPickerActivity extends BaseActivity {
    public static final String ACTION_PICK_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.PICK_CINEMA_PROJECT";
    public static final String EXTRA_PROJECT_NAME = "com.sonymobile.album.cinema.intent.extra.PROJECT_NAME";
    public static final String EXTRA_STORAGE_TYPE = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE";

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(C0877R.layout.activity_project_picker);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(false);
        getIddScreenEventDelegate().setScreenName(IddScreenName.PROJECT_PICKER);
        if (bundle == null) {
            if (ACTION_PICK_CINEMA_PROJECT.equals(getIntent().getAction())) {
                getIddScreenEventDelegate().setLaunchedFrom(IddScreenName.CAMERA);
            }
            currentStorageType = (StorageType) Objects.requireNonNull((StorageType) getIntent().getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class));
        }
        TabLayout tabLayout = (TabLayout) findViewById(C0877R.id.storage_selector_tab);
        if (PlatformUtils.isSdCardFeatureSupported()) {
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_internal_storage_txt).setTag(StorageType.INTERNAL));
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_sd_card_txt).setTag(StorageType.EXTERNAL_CARD));
            tabLayout.getTabAt(currentStorageType.getTabIndex()).select();
            setStorageType(currentStorageType);
            tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectPickerActivity.1
                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabReselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabUnselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabSelected(TabLayout.Tab tab) {
                    StorageType unused = ProjectPickerActivity.currentStorageType = (StorageType) Objects.requireNonNull(tab.getTag());
                    if (ProjectPickerActivity.currentStorageType == StorageType.EXTERNAL_CARD && ProjectPickerActivity.this.needRequestStorageAccessPermission()) {
                        ProjectPickerActivity.this.startStorageAccessPermissionActivity();
                    }
                    ProjectPickerActivity.this.setStorageType(ProjectPickerActivity.currentStorageType);
                    ProjectPickerActivity.this.reloadListItems();
                }
            });
            return;
        }
        tabLayout.setVisibility(8);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        if (StorageUtil.isStorageAccessGranted(this, StorageType.INTERNAL) && currentStorageType == StorageType.EXTERNAL_CARD && needRequestStorageAccessPermission()) {
            startStorageAccessPermissionActivity();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onActivityResult(int i, int i2, Intent intent) {
        if (i == 24) {
            setAccessPermissionRequesting(false);
            TabLayout tabLayout = (TabLayout) findViewById(C0877R.id.storage_selector_tab);
            if (i2 == -1) {
                tabLayout.getTabAt(StorageType.EXTERNAL_CARD.getTabIndex()).select();
                return;
            } else {
                tabLayout.getTabAt(StorageType.INTERNAL.getTabIndex()).select();
                return;
            }
        }
        super.onActivityResult(i, i2, intent);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageUnmounted() {
        if (currentStorageType == StorageType.EXTERNAL_CARD) {
            reloadListItems();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageMounted() {
        if (currentStorageType == StorageType.EXTERNAL_CARD) {
            if (needRequestStorageAccessPermission()) {
                startStorageAccessPermissionActivity();
            } else {
                reloadListItems();
            }
        }
    }

    private ProjectPickerFragment getFragment() {
        return (ProjectPickerFragment) getSupportFragmentManager().findFragmentById(C0877R.id.fragment_project_picker);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reloadListItems() {
        ProjectPickerFragment fragment = getFragment();
        if (fragment != null) {
            fragment.reloadListItems();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStorageType(StorageType storageType) {
        ProjectPickerFragment fragment = getFragment();
        if (fragment != null) {
            fragment.setStorageType(storageType);
        }
    }
}
