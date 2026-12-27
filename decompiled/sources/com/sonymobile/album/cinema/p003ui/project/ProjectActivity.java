package com.sonymobile.album.cinema.p003ui.project;

import android.content.Intent;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.widget.Toolbar;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.p003ui.TopActivity;
import com.sonymobile.album.cinema.p003ui.common.BaseActivity;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ProjectActivity extends BaseActivity {
    public static final String ACTION_VIEW_CINEMA_PROJECT = "com.sonymobile.album.cinema.intent.action.VIEW_CINEMA_PROJECT";

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageMounted() {
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getIddScreenEventDelegate().setScreenName(IddScreenName.CLIP_LIST);
        if (ACTION_VIEW_CINEMA_PROJECT.equals(getIntent().getAction())) {
            getIddScreenEventDelegate().setLaunchedFrom(IddScreenName.CAMERA);
        }
        setContentView(C0877R.layout.activity_project);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(true);
        setActionModeBar((Toolbar) findViewById(C0877R.id.action_bar));
        String stringExtra = getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
        if (stringExtra == null) {
            finish();
        } else if (bundle == null) {
            StorageType storageType = (StorageType) getIntent().getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
            if (storageType != null) {
                currentStorageType = storageType;
            }
            getSupportFragmentManager().beginTransaction().replace(C0877R.id.fragment_project, ProjectFragment.newInstance(stringExtra, currentStorageType)).commitNow();
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        super.onCreateOptionsMenu(menu);
        getMenuInflater().inflate(C0877R.menu.activity_project, menu);
        return true;
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == C0877R.id.action_go_to_top) {
            startGoToTopAction();
            return true;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageUnmounted() {
        if (currentStorageType == StorageType.EXTERNAL_CARD) {
            finish();
        }
    }

    private void startGoToTopAction() {
        Intent intent = new Intent(getApplicationContext(), (Class<?>) TopActivity.class);
        intent.addFlags(67108864);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.SCREEN_FROM", IddScreenName.CLIP_LIST.name());
        startActivity(intent);
        finish();
    }
}
