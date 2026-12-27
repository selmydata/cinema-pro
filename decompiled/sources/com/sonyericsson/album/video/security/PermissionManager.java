package com.sonyericsson.album.video.security;

import android.app.Activity;
import android.content.pm.PackageManager;
import androidx.appcompat.app.AppCompatActivity;
import com.sonyericsson.album.video.C0686R;
import com.sonyericsson.album.video.common.DeviceProperty;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.MAPIWrapper;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class PermissionManager {
    public static final int REQUEST_ID_EXTERNAL_STORAGE = 3;
    public static final int REQUEST_ID_READ_EXTERNAL_STORAGE = 2;
    public static final int REQUEST_ID_WRITE_EXTERNAL_STORAGE = 1;
    private static final HashMap<Integer, String[]> sInfoMap;
    private final Activity mActivity;
    private final HashMap<Integer, IPermissionListener> mPermissionListener = new HashMap<>();

    static {
        HashMap<Integer, String[]> map = new HashMap<>();
        sInfoMap = map;
        map.put(1, new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"});
        map.put(2, getPermissionList(2));
        map.put(3, getPermissionList(3));
    }

    public PermissionManager(Activity activity) {
        if (activity == null) {
            throw new IllegalArgumentException("args be null");
        }
        this.mActivity = activity;
    }

    private static String[] getPermissionList(int i) {
        if (i == 2) {
            return new String[]{"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
        }
        return new String[]{"android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO"};
    }

    public ResultList checkPermissions(int i) {
        ArrayList arrayList = new ArrayList();
        if (!DeviceProperty.isMOrLater()) {
            arrayList.add(new Result(null, true, false));
            return new ResultList(arrayList);
        }
        for (String str : sInfoMap.get(Integer.valueOf(i))) {
            arrayList.add(new Result(str, MAPIWrapper.checkSelfPermission(this.mActivity, str), MAPIWrapper.shouldShowRequestPermissionRationale(this.mActivity, str)));
        }
        return new ResultList(arrayList);
    }

    public void requestPermissions(int i, IPermissionListener iPermissionListener) {
        if (iPermissionListener == null) {
            throw new IllegalArgumentException("args be null");
        }
        if (DeviceProperty.isMOrLater()) {
            MAPIWrapper.requestPermissions(this.mActivity, sInfoMap.get(Integer.valueOf(i)), i);
            this.mPermissionListener.put(Integer.valueOf(i), iPermissionListener);
        }
    }

    public IPermissionListener getPermissionListener(int i) {
        IPermissionListener iPermissionListener = this.mPermissionListener.get(Integer.valueOf(i));
        this.mPermissionListener.remove(Integer.valueOf(i));
        return iPermissionListener;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void showDenyRequiredDialog(int i, PermissionDenyRequiredDialog.DenyRequiredDialogResultCallback denyRequiredDialogResultCallback) {
        StorageDialogInfo storageDialogInfo = null;
        Object[] objArr = 0;
        if (i == 1 || i == 2 || i == 3) {
            storageDialogInfo = new StorageDialogInfo(this.mActivity);
        }
        if (storageDialogInfo != null) {
            PermissionDenyRequiredDialog.newInstance(storageDialogInfo.mTitle, storageDialogInfo.mItemName, storageDialogInfo.mBody2, storageDialogInfo.mBody3, storageDialogInfo.mPositiveButton, storageDialogInfo.mNegativeButton, denyRequiredDialogResultCallback).show(((AppCompatActivity) this.mActivity).getSupportFragmentManager(), PermissionDenyRequiredDialog.TAG_PERMISSION_DENY_REQUIRED_DIALOG);
        }
    }

    public boolean onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (strArr.length <= 0 && iArr.length <= 0) {
            this.mPermissionListener.remove(Integer.valueOf(i));
            return false;
        }
        IPermissionListener permissionListener = getPermissionListener(i);
        if (permissionListener == null) {
            return false;
        }
        ArrayList arrayList = new ArrayList();
        int i2 = 0;
        while (true) {
            if (i2 < strArr.length) {
                if (strArr[i2] != null) {
                    String str = strArr[i2];
                    arrayList.add(new Result(str, iArr[i2] == 0, MAPIWrapper.shouldShowRequestPermissionRationale(this.mActivity, str)));
                }
                i2++;
            } else {
                permissionListener.onPermissionResult(new ResultList(arrayList));
                return true;
            }
        }
    }

    public static class ResultList {
        List<Result> mResultList;

        public ResultList(List<Result> list) {
            if (list == null) {
                throw new IllegalArgumentException("args be null");
            }
            this.mResultList = list;
        }

        public List<Result> getResults() {
            return this.mResultList;
        }

        public boolean isAllDeny() {
            Iterator<Result> it = this.mResultList.iterator();
            while (it.hasNext()) {
                if (it.next().isGranted()) {
                    return false;
                }
            }
            return true;
        }

        public boolean isAllGranted() {
            Iterator<Result> it = this.mResultList.iterator();
            while (it.hasNext()) {
                if (!it.next().isGranted()) {
                    return false;
                }
            }
            return true;
        }
    }

    public static class Result {
        private final boolean mIsGranted;
        private final boolean mIsNeverDenyShow;
        private final String mPermission;

        public Result(String str, boolean z, boolean z2) {
            this.mPermission = str;
            this.mIsGranted = z;
            this.mIsNeverDenyShow = z2;
        }

        public String getPermission() {
            return this.mPermission;
        }

        public boolean isGranted() {
            return this.mIsGranted;
        }

        public boolean isNeverDenyShow() {
            return this.mIsNeverDenyShow;
        }
    }

    private static class DialogInfoBase {
        protected String mBody2;
        protected String mBody3;
        protected String mItemName;
        protected String mNegativeButton;
        protected String mPositiveButton;
        protected String mTitle;

        private DialogInfoBase() {
        }

        protected String getAppName(Activity activity) {
            CharSequence applicationLabel;
            PackageManager packageManager = activity.getPackageManager();
            if (packageManager == null || (applicationLabel = packageManager.getApplicationLabel(activity.getApplicationInfo())) == null) {
                return "";
            }
            return applicationLabel.toString();
        }

        protected String getPermissionLabel(Activity activity, String str) {
            PackageManager packageManager = activity.getPackageManager();
            CharSequence charSequenceLoadLabel = "";
            if (packageManager == null) {
                return "";
            }
            try {
                if (packageManager.getPermissionInfo(str, 128) != null) {
                    charSequenceLoadLabel = packageManager.getPermissionGroupInfo("android.permission-group.STORAGE", 128).loadLabel(packageManager);
                }
            } catch (PackageManager.NameNotFoundException e) {
                Logger.m66e("Permission Not Found : " + e.toString());
            }
            return charSequenceLoadLabel.toString();
        }
    }

    private static class StorageDialogInfo extends DialogInfoBase {
        private StorageDialogInfo(Activity activity) {
            super();
            this.mTitle = activity.getString(C0686R.string.mv_permission_dialog_essential_title);
            this.mItemName = getPermissionLabel(activity, "android.permission.READ_EXTERNAL_STORAGE");
            this.mBody2 = activity.getString(C0686R.string.mv_permission_dialog_storage_description);
            this.mBody3 = activity.getString(C0686R.string.mv_permission_dialog_essential_body_2_txt);
            this.mPositiveButton = activity.getString(C0686R.string.mv_permission_dialog_button_go_to_app_info_txt);
            this.mNegativeButton = activity.getString(C0686R.string.option_cancel);
        }
    }
}
