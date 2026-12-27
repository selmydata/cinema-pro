package com.sonymobile.album.cinema.p003ui.project;

import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.ServiceConnection;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.os.RemoteException;
import android.text.TextUtils;
import com.sonymobile.album.cinema.C0877R;
import com.sonymobile.album.cinema.common.dialog.ProgressDialogHelper;
import com.sonymobile.album.cinema.service.IVideoCombineService;
import com.sonymobile.album.cinema.service.VideoCombineChangeListener;
import com.sonymobile.album.cinema.service.VideoCombineService;
import com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.media.MediaUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectPathUtils;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class ClipCombineActivity extends AccessPermissionCheckActivity implements ServiceConnection {
    private static final String ACTION_COMBINE_CLIPS = "com.sonymobile.album.cinema.intent.action.COMBINE_CLIPS";
    private static final String ACTION_SHOW_PROGRESS = "com.sonymobile.album.cinema.intent.action.SHOW_PROGRESS";
    private static final int CANCEL_BUTTON_NONE = 0;
    public static final String EXTRA_FORMAT = "com.sonymobile.album.cinema.intent.extra.FORMAT";
    private static final String EXTRA_IS_TASK_CANCELLED = "IS_TASK_CANCELLED";
    private static final String EXTRA_PARENT_INTENT = "com.sonymobile.album.cinema.intent.extra.PARENT_INTENT";
    public static final String EXTRA_PROJECT_KEY = "com.sonymobile.album.cinema.intent.extra.PROJECT_KEY";
    private static final String EXTRA_STORAGE_TYPE = "com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE";
    private static final String EXTRA_VIDEO_URIS = "com.sonymobile.album.cinema.intent.extra.VIDEO_URIS";
    public static final int RESULT_ERROR = 1;
    public static final int RESULT_ERROR_STORAGE_FULL = 2;
    private IVideoCombineService mService;
    private final ProgressDialogHelper mProgressDialogHelper = new ProgressDialogHelper(this);
    private final VideoCombineChangeListener mChangeListener = new VideoCombineChangeListener() { // from class: com.sonymobile.album.cinema.ui.project.ClipCombineActivity.1
        @Override // android.os.IInterface
        public IBinder asBinder() {
            return null;
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onProgress(String str, final int i, final int i2) {
            ClipCombineActivity.this.runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.project.ClipCombineActivity.1.1
                @Override // java.lang.Runnable
                public void run() {
                    if (ClipCombineActivity.this.mIsCancelled) {
                        ClipCombineActivity.this.showCancelingDialog();
                    } else {
                        ClipCombineActivity.this.showCombineDialog();
                        ClipCombineActivity.this.mProgressDialogHelper.setProgress(i, i2);
                    }
                }
            });
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onCompleted(final String str, final Uri uri) {
            ClipCombineActivity.this.runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.project.ClipCombineActivity.1.2
                @Override // java.lang.Runnable
                public void run() {
                    ClipCombineActivity.this.dismissProgressDialog();
                    if (uri != null) {
                        ClipCombineActivity.this.setResult(-1, str, uri);
                    } else {
                        ClipCombineActivity.this.setResult(0, str, null);
                    }
                    ClipCombineActivity.this.finish();
                }
            });
        }

        @Override // com.sonymobile.album.cinema.service.VideoCombineChangeListener
        public void onError(final String str, final int i) {
            ClipCombineActivity.this.runOnUiThread(new Runnable() { // from class: com.sonymobile.album.cinema.ui.project.ClipCombineActivity.1.3
                @Override // java.lang.Runnable
                public void run() {
                    ClipCombineActivity.this.dismissProgressDialog();
                    if (i == -2) {
                        ClipCombineActivity.this.setResult(2, str, null);
                    } else {
                        ClipCombineActivity.this.setResult(1, str, null);
                    }
                    ClipCombineActivity.this.finish();
                }
            });
        }
    };
    private boolean mIsCancelled = false;

    public static Intent getCombineClipsActionIntent(Context context, String str, Bundle bundle, ArrayList<Uri> arrayList, PendingIntent pendingIntent, StorageType storageType) {
        Intent intent = new Intent(context, (Class<?>) ClipCombineActivity.class);
        intent.setAction(ACTION_COMBINE_CLIPS);
        intent.addFlags(67108864);
        intent.addFlags(536870912);
        intent.putExtra(EXTRA_PROJECT_KEY, str);
        intent.putExtra(EXTRA_FORMAT, bundle);
        intent.putParcelableArrayListExtra(EXTRA_VIDEO_URIS, arrayList);
        intent.putExtra(EXTRA_PARENT_INTENT, pendingIntent);
        intent.putExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", storageType);
        return intent;
    }

    public static Intent getShowProgressActionIntent(Context context, PendingIntent pendingIntent) {
        Intent intent = new Intent(context, (Class<?>) ClipCombineActivity.class);
        intent.addFlags(67108864);
        intent.addFlags(536870912);
        intent.setAction(ACTION_SHOW_PROGRESS);
        intent.putExtra(EXTRA_PARENT_INTENT, pendingIntent);
        return intent;
    }

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.mIsCancelled = bundle.getBoolean(EXTRA_IS_TASK_CANCELLED, false);
        }
        connect();
    }

    @Override // com.sonymobile.cinemapro.common.util.AccessPermissionCheckActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putBoolean(EXTRA_IS_TASK_CANCELLED, this.mIsCancelled);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onDestroy() {
        super.onDestroy();
        dismissProgressDialog();
        if (this.mService != null) {
            removeListenerCombineService();
            unbindService(this);
            this.mService = null;
        }
    }

    @Override // android.content.ServiceConnection
    public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        this.mService = (IVideoCombineService) iBinder;
        if (ACTION_COMBINE_CLIPS.equals(getIntent().getAction())) {
            addListenerCombineService();
            if (isCombiningCombineService()) {
                return;
            }
            startCombine();
            return;
        }
        if (ACTION_SHOW_PROGRESS.equals(getIntent().getAction())) {
            if (isCombiningCombineService()) {
                addListenerCombineService();
            } else {
                finish();
            }
        }
    }

    @Override // android.content.ServiceConnection
    public void onServiceDisconnected(ComponentName componentName) {
        this.mService = null;
        finish();
    }

    private void connect() {
        bindService(new Intent(this, (Class<?>) VideoCombineService.class), this, 129);
    }

    private void addListenerCombineService() {
        try {
            this.mService.addListener(this.mChangeListener);
        } catch (RemoteException unused) {
        }
    }

    private void removeListenerCombineService() {
        try {
            this.mService.removeListener(this.mChangeListener);
        } catch (RemoteException unused) {
        }
    }

    private boolean isCombiningCombineService() {
        try {
            return this.mService.isCombining();
        } catch (RemoteException unused) {
            return false;
        }
    }

    private void startCombine() {
        String stringExtra = getIntent().getStringExtra(EXTRA_PROJECT_KEY);
        Bundle bundleExtra = getIntent().getBundleExtra(EXTRA_FORMAT);
        ArrayList parcelableArrayListExtra = getIntent().getParcelableArrayListExtra(EXTRA_VIDEO_URIS, Uri.class);
        PendingIntent pendingIntent = (PendingIntent) getIntent().getParcelableExtra(EXTRA_PARENT_INTENT, PendingIntent.class);
        StorageType storageType = (StorageType) getIntent().getSerializableExtra("com.sonymobile.album.cinema.intent.extra.STORAGE_TYPE", StorageType.class);
        if (storageType == null || stringExtra == null || TextUtils.isEmpty(stringExtra) || parcelableArrayListExtra == null || parcelableArrayListExtra.size() <= 0) {
            finish();
            return;
        }
        VideoCombineService.start(getApplicationContext(), stringExtra, bundleExtra, MediaUtils.insertVideoMedia(this, storageType, ProjectPathUtils.getProjectRelativePath(""), Constants.CREATION_FILE_NAME_PREFIX + stringExtra + Constants.CINEMA_FILENAME_SEPARATOR + new SimpleDateFormat(Constants.CREATION_FILE_TIME_STAMP_FORMAT, Locale.US).format(new Date(System.currentTimeMillis())) + ".mp4"), parcelableArrayListExtra, pendingIntent, storageType);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cancelCombineService() {
        try {
            this.mService.cancel();
        } catch (RemoteException unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCombineDialog() {
        if (this.mProgressDialogHelper.isShowing()) {
            return;
        }
        this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_create_txt, new DialogInterface.OnClickListener() { // from class: com.sonymobile.album.cinema.ui.project.ClipCombineActivity.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                ClipCombineActivity.this.mIsCancelled = true;
                ClipCombineActivity.this.cancelCombineService();
                ClipCombineActivity.this.dismissProgressDialog();
                ClipCombineActivity.this.showCancelingDialog();
            }
        }, false, C0877R.string.cine_arch_dialog_button_cancel_txt, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showCancelingDialog() {
        if (this.mProgressDialogHelper.isShowing()) {
            return;
        }
        this.mProgressDialogHelper.showWithHorizontalBar(C0877R.string.cine_arch_dialog_create_txt, null, true, 0, getString(C0877R.string.cine_arch_dialog_delete_progress_txt));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismissProgressDialog() {
        if (isFinishing() || !this.mProgressDialogHelper.isShowing()) {
            return;
        }
        this.mProgressDialogHelper.dismiss();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setResult(int i, String str, Uri uri) {
        Intent intent = new Intent();
        intent.setData(uri);
        intent.putExtra(EXTRA_PROJECT_KEY, str);
        setResult(i, intent);
        MediaUtils.releasePending(this, uri);
    }
}
