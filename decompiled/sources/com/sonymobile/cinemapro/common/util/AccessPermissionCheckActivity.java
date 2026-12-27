package com.sonymobile.cinemapro.common.util;

import android.app.ActivityManager;
import android.content.Intent;
import android.os.Bundle;
import androidx.appcompat.app.AppCompatActivity;
import com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: AccessPermissionCheckActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0016\u0018\u0000 \u00122\u00020\u0001:\u0001\u0012B\u0005¢\u0006\u0002\u0010\u0002J\u0006\u0010\b\u001a\u00020\u0004J\u0012\u0010\t\u001a\u00020\n2\b\u0010\u000b\u001a\u0004\u0018\u00010\fH\u0014J\u0010\u0010\r\u001a\u00020\n2\u0006\u0010\u000e\u001a\u00020\fH\u0014J\b\u0010\u000f\u001a\u00020\nH\u0014J\u0006\u0010\u0010\u001a\u00020\nJ\u0006\u0010\u0011\u001a\u00020\nR\u001a\u0010\u0003\u001a\u00020\u0004X\u0084\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0003\u0010\u0005\"\u0004\b\u0006\u0010\u0007¨\u0006\u0013"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/AccessPermissionCheckActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "()V", "isAccessPermissionRequesting", "", "()Z", "setAccessPermissionRequesting", "(Z)V", "needRequestStorageAccessPermission", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onSaveInstanceState", "outState", "onStart", "startCinemaProActivity", "startStorageAccessPermissionActivity", "Companion", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public class AccessPermissionCheckActivity extends AppCompatActivity {
    public static final String KEY_ACCESS_PERMISSION_REQUESTING = "ACCESS_PERMISSION_REQUESTING";
    public static final String KEY_STORAGE_TYPE = "STORAGE_TYPE";
    private boolean isAccessPermissionRequesting;
    protected static StorageType currentStorageType = StorageType.INTERNAL;

    /* JADX INFO: renamed from: isAccessPermissionRequesting, reason: from getter */
    protected final boolean getIsAccessPermissionRequesting() {
        return this.isAccessPermissionRequesting;
    }

    protected final void setAccessPermissionRequesting(boolean z) {
        this.isAccessPermissionRequesting = z;
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (savedInstanceState != null) {
            this.isAccessPermissionRequesting = savedInstanceState.getBoolean(KEY_ACCESS_PERMISSION_REQUESTING, false);
            StorageType storageType = (StorageType) savedInstanceState.getSerializable(KEY_STORAGE_TYPE, StorageType.class);
            if (storageType != null) {
                Intrinsics.checkNotNull(storageType);
                currentStorageType = storageType;
            }
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        AccessPermissionCheckActivity accessPermissionCheckActivity = this;
        if (StorageUtil.isStorageAccessGranted(accessPermissionCheckActivity, StorageType.INTERNAL)) {
            return;
        }
        CinemaProPreferences.setLastStorageType(accessPermissionCheckActivity, StorageType.INTERNAL);
        startCinemaProActivity();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle outState) {
        Intrinsics.checkNotNullParameter(outState, "outState");
        super.onSaveInstanceState(outState);
        outState.putBoolean(KEY_ACCESS_PERMISSION_REQUESTING, this.isAccessPermissionRequesting);
        outState.putSerializable(KEY_STORAGE_TYPE, currentStorageType);
    }

    public final boolean needRequestStorageAccessPermission() {
        if (!this.isAccessPermissionRequesting) {
            AccessPermissionCheckActivity accessPermissionCheckActivity = this;
            if (StorageUtil.isStorageMounted(accessPermissionCheckActivity, currentStorageType) && !StorageUtil.isStorageAccessGranted(accessPermissionCheckActivity, currentStorageType)) {
                return true;
            }
        }
        return false;
    }

    public final void startStorageAccessPermissionActivity() {
        StorageAccessPermissionActivity.Companion companion = StorageAccessPermissionActivity.INSTANCE;
        String packageName = getPackageName();
        Intrinsics.checkNotNullExpressionValue(packageName, "getPackageName(...)");
        startActivityForResult(companion.newIntent(packageName, currentStorageType), 24);
        this.isAccessPermissionRequesting = true;
    }

    public final void startCinemaProActivity() {
        Intent launchIntentForPackage = getPackageManager().getLaunchIntentForPackage(getPackageName());
        if (launchIntentForPackage == null) {
            return;
        }
        Object systemService = getSystemService(ActivityManager.class);
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
        List<ActivityManager.AppTask> appTasks = ((ActivityManager) systemService).getAppTasks();
        int taskId = getTaskId();
        Iterator<ActivityManager.AppTask> it = appTasks.iterator();
        while (it.hasNext()) {
            ActivityManager.RecentTaskInfo taskInfo = it.next().getTaskInfo();
            if (taskInfo.taskId == taskId) {
                if (!Intrinsics.areEqual(taskInfo.baseActivity, launchIntentForPackage.getComponent())) {
                    launchIntentForPackage.addFlags(32768);
                    break;
                }
                break;
            }
        }
        startActivity(launchIntentForPackage);
        finish();
    }
}
