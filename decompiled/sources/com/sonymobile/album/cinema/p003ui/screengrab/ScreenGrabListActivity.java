package com.sonymobile.album.cinema.p003ui.screengrab;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.widget.Toolbar;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.p003ui.common.BaseActivity;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabListActivity extends BaseActivity {
    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageMounted() {
    }

    public static void startCinemaScreenGrabListActivity(Context context, String str) {
        startActivity(context, str, IddScreenName.FINAL_FILM_SCREEN_GRAB_LIST, IddContentType.FINAL_FILM_SCREEN_GRAB);
    }

    public static void startClipScreenGrabListActivity(Context context, String str) {
        startActivity(context, str, IddScreenName.CLIP_SCREEN_GRAB_LIST, IddContentType.CLIP_SCREEN_GRAB);
    }

    private static void startActivity(Context context, String str, IddScreenName iddScreenName, IddContentType iddContentType) {
        Intent intent = new Intent(context, (Class<?>) ScreenGrabListActivity.class);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        intent.putExtra(IddScreenName.EXTRA_SCREEN_NAME, iddScreenName);
        intent.putExtra(IddContentType.EXTRA_CONTENT_TYPE, iddContentType);
        context.startActivity(intent);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getIddScreenEventDelegate().setScreenName((IddScreenName) getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class));
        setContentView(C0877R.layout.activity_screengrab_list);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(true);
        setActionModeBar((Toolbar) findViewById(C0877R.id.action_bar));
        String stringExtra = getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
        if (stringExtra == null) {
            finish();
        } else if (bundle == null) {
            getSupportFragmentManager().beginTransaction().replace(C0877R.id.fragment_screengrab_list, ScreenGrabListFragment.newInstance(stringExtra, currentStorageType)).commitNow();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageUnmounted() {
        if (currentStorageType == StorageType.EXTERNAL_CARD) {
            finish();
        }
    }
}
