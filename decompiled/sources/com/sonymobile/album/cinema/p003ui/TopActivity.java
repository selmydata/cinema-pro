package com.sonymobile.album.cinema.p003ui;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ShortcutInfo;
import android.content.pm.ShortcutManager;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.widget.Toolbar;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.AlertDialogFragment;
import com.sonymobile.album.cinema.common.view.ClickTicker;
import com.sonymobile.album.cinema.idd.event.IddLaunchEventTask;
import com.sonymobile.album.cinema.p003ui.cinemalist.CinemaListActivity;
import com.sonymobile.album.cinema.p003ui.common.BaseActivity;
import com.sonymobile.album.cinema.p003ui.common.CinemaDialogs;
import com.sonymobile.album.cinema.p003ui.projectlist.ProjectListActivity;
import com.sonymobile.album.cinema.receiver.PinShortcutReceiver;
import com.sonymobile.album.cinema.util.CinemaArchivePreferences;
import com.sonymobile.album.cinema.util.MarkInMigrationServiceClient;
import com.sonymobile.cinemapro.common.util.ActivityExtensionsKt;
import com.sonymobile.cinemapro.common.util.CinemaProPreferences;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.ViewExtensionsKt;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.util.Iterator;
import java.util.Objects;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class TopActivity extends BaseActivity implements View.OnClickListener {
    private static final String EXTRA_SCREEN_FROM = "com.sonymobile.album.cinema.intent.extra.SCREEN_FROM";
    private static final String EXTRA_SHORTCUT_WAKEUP = "APP_SHORTCUT";
    private static final String EXTRA_SUGGEST_SHORTCUT = "com.sonymobile.album.cinema.intent.extra.SUGGEST_SHORTCUT";
    private static final String REQUEST_CONFIRM_CREATE_PIN_SHORTCUT = "REQUEST_CONFIRM_CREATE_PIN_SHORTCUT";
    private static final String THREAD_NAME_IDD_EVENT = "IddEventTask";
    private static final String THREAD_NAME_TOP_ITEM = "TopItemTask";
    public static final int THUMBNAIL_SIZE = 768;
    private ImageView mCinemaListButtonImage;
    private TextView mCinemaListButtonText;
    private ExecutorService mIddEventExecutorService;
    private ImageView mProjectListButtonImage;
    private TextView mProjectListButtonText;
    private final MarkInMigrationServiceClient mServiceClient = new MarkInMigrationServiceClient(this);
    private ExecutorService mTopItemExecutorService;

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getIddScreenEventDelegate().setScreenName(IddScreenName.TOP);
        setContentView(C0877R.layout.activity_top);
        ViewExtensionsKt.reserveSystemBarMargin(ActivityExtensionsKt.getActivityRootView(this));
        setSupportActionBar((Toolbar) findViewById(C0877R.id.app_bar));
        ((ActionBar) Objects.requireNonNull(getSupportActionBar())).setDisplayShowTitleEnabled(false);
        getSupportActionBar().setDisplayHomeAsUpEnabled(true);
        View viewFindViewById = findViewById(C0877R.id.btn_cinema_list);
        viewFindViewById.setOnClickListener(this);
        ((TextView) viewFindViewById.findViewById(C0877R.id.txt_title)).setText(C0877R.string.cine_arch_panel_title_final_film_txt);
        this.mCinemaListButtonText = (TextView) viewFindViewById.findViewById(C0877R.id.txt_subtitle);
        this.mCinemaListButtonImage = (ImageView) viewFindViewById.findViewById(C0877R.id.img_thumbnail);
        View viewFindViewById2 = findViewById(C0877R.id.btn_project_list);
        viewFindViewById2.setOnClickListener(this);
        ((TextView) viewFindViewById2.findViewById(C0877R.id.txt_title)).setText(C0877R.string.cine_arch_panel_title_project_txt);
        this.mProjectListButtonText = (TextView) viewFindViewById2.findViewById(C0877R.id.txt_subtitle);
        this.mProjectListButtonImage = (ImageView) viewFindViewById2.findViewById(C0877R.id.img_thumbnail);
        if (this.mIddEventExecutorService == null) {
            this.mIddEventExecutorService = ThreadUtil.buildExecutor(getApplicationContext(), THREAD_NAME_IDD_EVENT);
        }
        if (this.mTopItemExecutorService == null) {
            this.mTopItemExecutorService = ThreadUtil.buildExecutor(getApplicationContext(), THREAD_NAME_TOP_ITEM);
        }
        if (bundle == null) {
            StorageType storageType = (StorageType) getIntent().getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
            if (storageType == null) {
                if (getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.SCREEN_FROM") != null && getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.SCREEN_FROM").equals(EXTRA_SHORTCUT_WAKEUP)) {
                    currentStorageType = CinemaProPreferences.getLastStorageType(this);
                }
            } else {
                currentStorageType = storageType;
            }
            String stringExtra = getIntent().getStringExtra("com.sonymobile.album.cinema.intent.extra.SCREEN_FROM");
            if (stringExtra != null) {
                this.mIddEventExecutorService.execute(new IddLaunchEventTask(getApplicationContext(), currentStorageType, (IddScreenName) IddValues.valueOf(stringExtra, IddScreenName.UNKNOWN)));
            }
            showShortcutSuggestionDialogIfNeeded();
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        this.mServiceClient.startMigration();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        this.mServiceClient.stopMigration();
        super.onStop();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        loadItem();
        getIddScreenEventDelegate().onContentShown(null);
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        ExecutorService executorService = this.mIddEventExecutorService;
        if (executorService != null) {
            executorService.shutdown();
            this.mIddEventExecutorService = null;
        }
        ExecutorService executorService2 = this.mTopItemExecutorService;
        if (executorService2 != null) {
            executorService2.shutdown();
            this.mTopItemExecutorService = null;
        }
        super.onDestroy();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (ClickTicker.tick()) {
            return;
        }
        int id = view.getId();
        if (id == C0877R.id.btn_cinema_list) {
            startActivity(new Intent(getApplicationContext(), (Class<?>) CinemaListActivity.class));
        } else if (id == C0877R.id.btn_project_list) {
            startActivity(new Intent(getApplicationContext(), (Class<?>) ProjectListActivity.class));
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity, com.sonymobile.album.cinema.common.dialog.OnDialogResultListener
    public void onDialogResult(String str, int i, Intent intent) {
        str.hashCode();
        if (!str.equals(REQUEST_CONFIRM_CREATE_PIN_SHORTCUT)) {
            super.onDialogResult(str, i, intent);
        } else {
            if (i == 0) {
                return;
            }
            if (i == -1) {
                createPinShortcut();
            }
            CinemaArchivePreferences.setShouldSuggestShortcut(getApplicationContext(), !intent.getBooleanExtra(AlertDialogFragment.EXTRA_OPTIONAL_ACTION, false));
        }
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageUnmounted() {
        loadItem();
    }

    @Override // com.sonymobile.album.cinema.p003ui.common.BaseActivity
    public void onStorageMounted() {
        loadItem();
    }

    private void showShortcutSuggestionDialogIfNeeded() {
        if (getIntent().getBooleanExtra(EXTRA_SUGGEST_SHORTCUT, false) && CinemaArchivePreferences.getShouldSuggestShortcut(this)) {
            Iterator<ShortcutInfo> it = ((ShortcutManager) getSystemService(ShortcutManager.class)).getPinnedShortcuts().iterator();
            while (it.hasNext()) {
                if (it.next().getId().equals(Constants.CINEMA_SHORTCUT_ID)) {
                    CinemaArchivePreferences.setShouldSuggestShortcut(getApplicationContext(), false);
                    return;
                }
            }
            getDialogManager().showDialogForResult(CinemaDialogs.newShortcutSuggestionDialog(getApplicationContext()), REQUEST_CONFIRM_CREATE_PIN_SHORTCUT);
        }
    }

    private void createPinShortcut() {
        ShortcutManager shortcutManager = (ShortcutManager) getSystemService(ShortcutManager.class);
        if (shortcutManager.isRequestPinShortcutSupported()) {
            shortcutManager.requestPinShortcut(new ShortcutInfo.Builder(this, Constants.CINEMA_SHORTCUT_ID).build(), PendingIntent.getBroadcast(this, Constants.PENDING_REQUEST_HANDLE_PIN_SHORTCUT_RESULT, new Intent(this, (Class<?>) PinShortcutReceiver.class), 201326592).getIntentSender());
        }
    }

    private void loadItem() {
        Context applicationContext = getApplicationContext();
        CinemaListTopItemTask cinemaListTopItemTask = new CinemaListTopItemTask(applicationContext);
        cinemaListTopItemTask.setTaskListener(new TaskListener() { // from class: com.sonymobile.album.cinema.ui.TopActivity.1
            @Override // com.sonymobile.album.cinema.p003ui.TaskListener
            public void onSuccess(TopItem topItem) {
                TopActivity.this.bindToCinemaListButton(topItem);
            }
        });
        this.mTopItemExecutorService.execute(cinemaListTopItemTask);
        ProjectTopItemTask projectTopItemTask = new ProjectTopItemTask(applicationContext);
        projectTopItemTask.setTaskListener(new TaskListener() { // from class: com.sonymobile.album.cinema.ui.TopActivity.2
            @Override // com.sonymobile.album.cinema.p003ui.TaskListener
            public void onSuccess(TopItem topItem) {
                TopActivity.this.bindToProjectListButton(topItem);
            }
        });
        this.mTopItemExecutorService.execute(projectTopItemTask);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bindToCinemaListButton(TopItem topItem) {
        if (topItem == null) {
            this.mCinemaListButtonImage.setImageBitmap(null);
            this.mCinemaListButtonText.setText(getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_final_film_txt, 0, 0));
            return;
        }
        if (topItem.getId() != 0) {
            if (topItem.getBitmap() != null) {
                this.mCinemaListButtonImage.setScaleType(ImageView.ScaleType.CENTER_CROP);
                this.mCinemaListButtonImage.setImageBitmap(topItem.getBitmap());
            } else {
                this.mCinemaListButtonImage.setScaleType(ImageView.ScaleType.CENTER);
                this.mCinemaListButtonImage.setImageResource(C0877R.drawable.cine_arch_thumb_corrupted_icn);
            }
        }
        int count = topItem.getCount();
        this.mCinemaListButtonText.setText(getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_final_film_txt, count, Integer.valueOf(count)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bindToProjectListButton(TopItem topItem) {
        if (topItem == null) {
            this.mProjectListButtonImage.setImageBitmap(null);
            this.mProjectListButtonText.setText(getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_project_txt, 0, 0));
            return;
        }
        if (topItem.getId() != 0) {
            if (topItem.getBitmap() != null) {
                this.mProjectListButtonImage.setScaleType(ImageView.ScaleType.CENTER_CROP);
                this.mProjectListButtonImage.setImageBitmap(topItem.getBitmap());
            } else {
                this.mProjectListButtonImage.setScaleType(ImageView.ScaleType.CENTER);
                this.mProjectListButtonImage.setImageResource(C0877R.drawable.cine_arch_thumb_corrupted_icn);
            }
        } else {
            this.mProjectListButtonImage.setImageBitmap(null);
        }
        int count = topItem.getCount();
        this.mProjectListButtonText.setText(getResources().getQuantityString(C0877R.plurals.cine_arch_panel_number_project_txt, count, Integer.valueOf(count)));
    }
}
