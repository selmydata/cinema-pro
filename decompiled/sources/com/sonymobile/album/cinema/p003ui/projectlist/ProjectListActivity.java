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
public class ProjectListActivity extends BaseActivity {
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getIddScreenEventDelegate().setScreenName(IddScreenName.PROJECT_LIST);
        setContentView(C0877R.layout.activity_project_list);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(true);
        TabLayout tabLayout = (TabLayout) findViewById(C0877R.id.storage_selector_tab);
        if (PlatformUtils.isSdCardFeatureSupported()) {
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_internal_storage_txt).setTag(StorageType.INTERNAL));
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_sd_card_txt).setTag(StorageType.EXTERNAL_CARD));
            tabLayout.getTabAt(currentStorageType.getTabIndex()).select();
            setStorageType(currentStorageType);
            tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() { // from class: com.sonymobile.album.cinema.ui.projectlist.ProjectListActivity.1
                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabReselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabUnselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabSelected(TabLayout.Tab tab) {
                    StorageType unused = ProjectListActivity.currentStorageType = (StorageType) Objects.requireNonNull(tab.getTag());
                    if (ProjectListActivity.currentStorageType == StorageType.EXTERNAL_CARD && ProjectListActivity.this.needRequestStorageAccessPermission()) {
                        ProjectListActivity.this.startStorageAccessPermissionActivity();
                    }
                    ProjectListActivity.this.setStorageType(ProjectListActivity.currentStorageType);
                    ProjectListActivity.this.reloadListItems();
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

    private ProjectListFragment getFragment() {
        return (ProjectListFragment) getSupportFragmentManager().findFragmentById(C0877R.id.fragment_project_list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reloadListItems() {
        ProjectListFragment fragment = getFragment();
        if (fragment != null) {
            fragment.reloadListItems();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStorageType(StorageType storageType) {
        ProjectListFragment fragment = getFragment();
        if (fragment != null) {
            fragment.setStorageType(storageType);
        }
    }
}
