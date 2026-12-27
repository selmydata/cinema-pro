package com.sonymobile.album.cinema.p003ui.cinemalist;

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
public class CinemaListActivity extends BaseActivity {
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getIddScreenEventDelegate().setScreenName(IddScreenName.FINAL_FILM_LIST);
        setContentView(C0877R.layout.activity_cinema_list);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(true);
        setActionModeBar((Toolbar) findViewById(C0877R.id.action_bar));
        TabLayout tabLayout = (TabLayout) findViewById(C0877R.id.storage_selector_tab);
        if (PlatformUtils.isSdCardFeatureSupported()) {
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_internal_storage_txt).setTag(StorageType.INTERNAL));
            tabLayout.addTab(tabLayout.newTab().setText(C0877R.string.cinema_arch_rec_tab_sd_card_txt).setTag(StorageType.EXTERNAL_CARD));
            tabLayout.getTabAt(currentStorageType.getTabIndex()).select();
            setStorageType(currentStorageType);
            tabLayout.addOnTabSelectedListener(new TabLayout.OnTabSelectedListener() { // from class: com.sonymobile.album.cinema.ui.cinemalist.CinemaListActivity.1
                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabReselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabUnselected(TabLayout.Tab tab) {
                }

                @Override // com.google.android.material.tabs.TabLayout.BaseOnTabSelectedListener
                public void onTabSelected(TabLayout.Tab tab) {
                    StorageType unused = CinemaListActivity.currentStorageType = (StorageType) Objects.requireNonNull(tab.getTag());
                    if (CinemaListActivity.currentStorageType == StorageType.EXTERNAL_CARD && CinemaListActivity.this.needRequestStorageAccessPermission()) {
                        CinemaListActivity.this.startStorageAccessPermissionActivity();
                    }
                    CinemaListActivity.this.setStorageType(CinemaListActivity.currentStorageType);
                    CinemaListActivity.this.reloadListItems();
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
            if (i2 == -1) {
                currentStorageType = StorageType.EXTERNAL_CARD;
            } else {
                currentStorageType = StorageType.INTERNAL;
            }
            ((TabLayout) findViewById(C0877R.id.storage_selector_tab)).getTabAt(currentStorageType.getTabIndex()).select();
            setStorageType(currentStorageType);
            reloadListItems();
            return;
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

    private CinemaGridFragment getFragment() {
        return (CinemaGridFragment) getSupportFragmentManager().findFragmentById(C0877R.id.fragment_cinema_list);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void reloadListItems() {
        CinemaGridFragment fragment = getFragment();
        if (fragment != null) {
            fragment.reloadListItems();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStorageType(StorageType storageType) {
        CinemaGridFragment fragment = getFragment();
        if (fragment != null) {
            fragment.setStorageType(storageType);
        }
    }
}
