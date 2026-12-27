package com.sonymobile.album.cinema.p003ui.screengrab;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.widget.Toolbar;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.idd.event.IddPlayerClosedEvent;
import com.sonymobile.album.cinema.p003ui.common.BaseActivity;
import com.sonymobile.album.cinema.util.ScapeModeHelper;
import com.sonymobile.album.cinema.util.ViewAnimatorUtils;
import com.sonymobile.cinemapro.common.util.ArchiveIntents;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class ScreenGrabPagerActivity extends BaseActivity implements ScapeModeHelper.ScapeModeChangeListener {
    private ScapeModeHelper mScapeModeHelper;

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageMounted() {
    }

    public static void startCinemaScreenGrabPlayerActivity(Context context, String str, Uri uri, ArrayList<Uri> arrayList) {
        startActivity(context, str, uri, arrayList, IddScreenName.FINAL_FILM_SCREEN_GRAB_PLAYER, IddContentType.FINAL_FILM_SCREEN_GRAB);
    }

    public static void startClipScreenGrabPlayerActivity(Context context, String str, Uri uri, ArrayList<Uri> arrayList) {
        startActivity(context, str, uri, arrayList, IddScreenName.CLIP_SCREEN_GRAB_PLAYER, IddContentType.CLIP_SCREEN_GRAB);
    }

    private static void startActivity(Context context, String str, Uri uri, ArrayList<Uri> arrayList, IddScreenName iddScreenName, IddContentType iddContentType) {
        Intent intent = new Intent(context, (Class<?>) ScreenGrabPagerActivity.class);
        intent.setData(uri);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME", str);
        intent.putExtra(IddScreenName.EXTRA_SCREEN_NAME, iddScreenName);
        intent.putExtra(IddContentType.EXTRA_CONTENT_TYPE, iddContentType);
        intent.putParcelableArrayListExtra(ArchiveIntents.EXTRA_PLAY_LIST_KEY, ArchiveIntents.trimPlaylist(uri, arrayList));
        context.startActivity(intent);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.mScapeModeHelper = new ScapeModeHelper(this);
        IddScreenName iddScreenName = (IddScreenName) getIntent().getSerializableExtra(IddScreenName.EXTRA_SCREEN_NAME, IddScreenName.class);
        if (iddScreenName == null) {
            iddScreenName = IddScreenName.CLIP_SCREEN_GRAB_PLAYER;
        }
        getIddScreenEventDelegate().setScreenName(iddScreenName);
        setContentView(C0877R.layout.activity_screengrab_pager);
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayHomeAsUpEnabled(true);
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayShowTitleEnabled(false);
        updateViewVisibility();
        getWindow().addFlags(256);
        WindowInsetsController windowInsetsController = getWindow().getDecorView().getWindowInsetsController();
        if (windowInsetsController != null) {
            windowInsetsController.setSystemBarsBehavior(1);
        }
        getWindow().getDecorView().setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() { // from class: com.sonymobile.album.cinema.ui.screengrab.ScreenGrabPagerActivity.1
            @Override // android.view.View.OnApplyWindowInsetsListener
            public WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
                ScreenGrabPagerActivity.this.updateViewVisibility();
                return windowInsets;
            }
        });
        if (bundle == null) {
            String stringExtra = getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.PROJECT_NAME");
            if (stringExtra == null) {
                finish();
                return;
            }
            Uri data = getIntent().getData();
            if (data == null) {
                finish();
                return;
            }
            StorageType storageType = (StorageType) getIntent().getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
            ArrayList parcelableArrayListExtra = getIntent().getParcelableArrayListExtra(ArchiveIntents.EXTRA_PLAY_LIST_KEY, Uri.class);
            if (storageType != null) {
                currentStorageType = storageType;
            }
            if (parcelableArrayListExtra == null) {
                parcelableArrayListExtra = new ArrayList(Collections.singletonList(data));
            }
            getSupportFragmentManager().beginTransaction().replace(C0877R.id.fragment_screengrab_pager, ScreenGrabPagerFragment.newInstance(stringExtra, data, parcelableArrayListExtra, currentStorageType)).commitNow();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        this.mScapeModeHelper.setScapeModeChangeListener(this);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        super.onStop();
        this.mScapeModeHelper.setScapeModeChangeListener(null);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.mScapeModeHelper.destroy();
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyUp(int i, KeyEvent keyEvent) {
        if (i == 4) {
            IddPlayerClosedEvent.create().closedBy(IddUtilCommon.ClosedBy.BACK_KEY).contentType(getContentType()).send();
        }
        return super.onKeyUp(i, keyEvent);
    }

    @Override // com.sonymobile.album.cinema.util.ScapeModeHelper.ScapeModeChangeListener
    public void onScapeModeChanged() {
        updateViewVisibility();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateViewVisibility() {
        View viewFindViewById;
        View viewFindViewById2 = findViewById(C0877R.id.app_bar);
        int currentDisplayOrientation = this.mScapeModeHelper.getCurrentDisplayOrientation();
        if (currentDisplayOrientation == 1) {
            viewFindViewById = findViewById(C0877R.id.view_navigation_bar_landscape);
            findViewById(C0877R.id.view_navigation_bar_seascape).setVisibility(8);
            findViewById(C0877R.id.view_navigation_bar_portrait).setVisibility(8);
        } else if (currentDisplayOrientation == 3) {
            findViewById(C0877R.id.view_navigation_bar_landscape).setVisibility(8);
            viewFindViewById = findViewById(C0877R.id.view_navigation_bar_seascape);
            findViewById(C0877R.id.view_navigation_bar_portrait).setVisibility(8);
        } else {
            findViewById(C0877R.id.view_navigation_bar_landscape).setVisibility(8);
            findViewById(C0877R.id.view_navigation_bar_seascape).setVisibility(8);
            viewFindViewById = findViewById(C0877R.id.view_navigation_bar_portrait);
        }
        WindowInsets windowInsets = ((WindowManager) getSystemService("window")).getCurrentWindowMetrics().getWindowInsets();
        boolean zIsVisible = windowInsets.isVisible(WindowInsets.Type.statusBars());
        boolean zIsVisible2 = windowInsets.isVisible(WindowInsets.Type.navigationBars());
        if (!zIsVisible && !zIsVisible2) {
            ViewAnimatorUtils.createFadeOutAnimator(viewFindViewById2, 4).start();
            ViewAnimatorUtils.createFadeOutAnimator(viewFindViewById, 4).start();
        } else {
            ViewAnimatorUtils.createFadeInAnimator(viewFindViewById2).start();
            ViewAnimatorUtils.createFadeInAnimator(viewFindViewById).start();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageUnmounted() {
        if (currentStorageType == StorageType.EXTERNAL_CARD) {
            finish();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (menuItem.getItemId() == 16908332) {
            IddPlayerClosedEvent.create().closedBy(IddUtilCommon.ClosedBy.BACK_KEY).contentType(getContentType()).send();
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public IddContentType getContentType() {
        Serializable serializableExtra = getIntent().getSerializableExtra(IddContentType.EXTRA_CONTENT_TYPE, IddContentType.class);
        if (serializableExtra != null) {
            return (IddContentType) serializableExtra;
        }
        return null;
    }
}
