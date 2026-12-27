package com.sonyericsson.cameracommon.activity;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.content.ActivityNotFoundException;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.pm.PackageManager;
import android.content.pm.PermissionGroupInfo;
import android.database.DataSetObserver;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.TextView;
import androidx.core.view.InputDeviceCompat;
import com.sonyericsson.cameracommon.intent.IntentConstants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.CamLog;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class RequestPermissionActivity extends Activity {
    private static int HIGHEST_PRIORITY = 0;
    private static int INVALID_ID = -1;
    private static int LOWEST_PRIORITY = 2147483646;
    public static final String TAG = "RequestPermissionActivity";
    private BroadcastReceiver mScreenOffReceiver;
    private final int REQUEST_CODE_FOR_PERMISSION = 256;
    private final int ID_FOR_PRE_DIALOG = InputDeviceCompat.SOURCE_DPAD;
    private final int ID_FOR_POST_DIALOG = 514;
    private List<PermissionState> mPermissionStateList = null;
    private PermissionState mCurrentPermissionState = null;
    private AlertDialog mCurrentShownDialog = null;

    enum PermissionAction {
        UPDATE_STATE,
        DO_NOTHING,
        REQUEST_PERMISSIONS,
        SHOW_POST_DIALOG,
        FINISH
    }

    enum PermissionGroup {
        CAMERA("android.permission-group.CAMERA", Arrays.asList("android.permission.CAMERA"), RequestPermissionActivity.INVALID_ID, C1007R.string.cinema_rec_runtime_permission_rationale_camera_txt),
        MIC("android.permission-group.MICROPHONE", Arrays.asList("android.permission.RECORD_AUDIO"), RequestPermissionActivity.INVALID_ID, C1007R.string.cinema_rec_runtime_permission_rationale_microphone_txt),
        STORAGE("android.permission-group.STORAGE", RequestPermissionActivity.getStoragePermissionList(), RequestPermissionActivity.INVALID_ID, C1007R.string.cinema_rec_runtime_permission_rationale_storage_long_cta_txt),
        NOTIFICATION("android.permission-group.NOTIFICATIONS", Arrays.asList("android.permission.POST_NOTIFICATIONS"), RequestPermissionActivity.INVALID_ID, C1007R.string.cinema_rec_runtime_pemission_rationale_notification_txt),
        LOCATION("android.permission-group.LOCATION", Arrays.asList("android.permission.ACCESS_FINE_LOCATION", "android.permission.ACCESS_COARSE_LOCATION"), -1, -1);

        private String mPermissionGroupName;
        private List<String> mPermissionList;
        private int mPostDialogMessageId;
        private int mPreDialogMessageId;

        PermissionGroup(String str, List list, int i, int i2) {
            this.mPermissionGroupName = str;
            this.mPermissionList = list;
            this.mPreDialogMessageId = i;
            this.mPostDialogMessageId = i2;
        }

        public String getGroupName() {
            return this.mPermissionGroupName;
        }

        public List<String> getPermissionList() {
            return this.mPermissionList;
        }

        public boolean contains(String str) {
            return this.mPermissionList.contains(str);
        }

        public int getPreDialogMessageId() {
            return this.mPreDialogMessageId;
        }

        public int getPostDialogMessageId() {
            return this.mPostDialogMessageId;
        }
    }

    enum PermissionCategory {
        MANDATORY(RequestPermissionActivity.getMandatoryPermissionGroupList(), RequestPermissionActivity.HIGHEST_PRIORITY),
        OPTIONAL(RequestPermissionActivity.getOptionalPermissionGroupList(), RequestPermissionActivity.HIGHEST_PRIORITY + 1);

        private List<PermissionGroup> mGroupList;
        private int mPriority;

        PermissionCategory(List list, int i) {
            this.mGroupList = list;
            this.mPriority = i;
        }

        public List<PermissionGroup> getGroupList() {
            return this.mGroupList;
        }

        public int getPriority() {
            return this.mPriority;
        }
    }

    class PermissionState {
        private final PermissionCategory mCategory;
        private final List<PermissionGroup> mRequestGroupList;
        private boolean mRequested = false;

        PermissionState(PermissionCategory permissionCategory, List<PermissionGroup> list) {
            this.mCategory = permissionCategory;
            this.mRequestGroupList = list;
        }

        public PermissionCategory getCategory() {
            return this.mCategory;
        }

        public List<PermissionGroup> getRequestGroupList() {
            return this.mRequestGroupList;
        }

        public boolean isRequested() {
            return this.mRequested;
        }

        public void setRequested() {
            this.mRequested = true;
        }

        public String[] getRequestPermissionList() {
            ArrayList arrayList = new ArrayList();
            List<PermissionGroup> list = this.mRequestGroupList;
            if (list != null) {
                Iterator<PermissionGroup> it = list.iterator();
                while (it.hasNext()) {
                    Iterator<String> it2 = it.next().getPermissionList().iterator();
                    while (it2.hasNext()) {
                        arrayList.add(it2.next());
                    }
                }
                return (String[]) arrayList.toArray(new String[0]);
            }
            return new String[0];
        }

        public boolean areAllPermissionsGranted() {
            for (String str : getRequestPermissionList()) {
                if (RequestPermissionActivity.this.checkSelfPermission(str) != 0) {
                    return false;
                }
            }
            return true;
        }

        public String toString() {
            return this.mCategory.name() + ": Group num=" + this.mRequestGroupList.size() + ", requested=" + this.mRequested;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<PermissionGroup> getMandatoryPermissionGroupList() {
        return Arrays.asList(PermissionGroup.CAMERA, PermissionGroup.MIC, PermissionGroup.STORAGE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<PermissionGroup> getOptionalPermissionGroupList() {
        return Arrays.asList(PermissionGroup.NOTIFICATION);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static List<String> getStoragePermissionList() {
        return Arrays.asList("android.permission.READ_MEDIA_IMAGES", "android.permission.READ_MEDIA_VIDEO");
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        int intExtra;
        if (CamLog.VERBOSE) {
            CamLog.m77d("onCreate() start");
        }
        Intent intent = getIntent();
        if (intent != null && (intExtra = intent.getIntExtra(IntentConstants.EXTRA_PERMISSIONS_THEME_RES_ID, 0)) > 0) {
            setTheme(intExtra);
        }
        super.onCreate(bundle);
        setContentView(C1007R.layout.activity_request_permission);
        if (intent == null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("onCreate() finish():intent = null");
            }
            finishActivity();
            return;
        }
        this.mPermissionStateList = createPermissionStateList(intent.getStringArrayListExtra(IntentConstants.EXTRA_PERMISSIONS_LIST));
        updateCurrentState();
        if (this.mCurrentPermissionState == null) {
            finishActivity();
            if (CamLog.VERBOSE) {
                CamLog.m77d("onCreate() finish()");
                return;
            }
            return;
        }
        registerScreenOffReceiver();
        if (CamLog.VERBOSE) {
            CamLog.m77d("onCreate() end");
        }
    }

    private synchronized void registerScreenOffReceiver() {
        if (this.mScreenOffReceiver == null) {
            this.mScreenOffReceiver = new BroadcastReceiver() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.1
                @Override // android.content.BroadcastReceiver
                public void onReceive(Context context, Intent intent) {
                    if ("android.intent.action.SCREEN_OFF".equals(intent.getAction())) {
                        RequestPermissionActivity.this.setShowWhenLocked(false);
                        RequestPermissionActivity.this.setTurnScreenOn(false);
                    }
                }
            };
            IntentFilter intentFilter = new IntentFilter();
            intentFilter.addAction("android.intent.action.SCREEN_OFF");
            registerReceiver(this.mScreenOffReceiver, intentFilter);
        }
    }

    private synchronized void unregisterScreenOffReceiver() {
        BroadcastReceiver broadcastReceiver = this.mScreenOffReceiver;
        if (broadcastReceiver != null) {
            unregisterReceiver(broadcastReceiver);
            this.mScreenOffReceiver = null;
        }
    }

    private void finishActivity() {
        setResult(-1, new Intent());
        finish();
    }

    private List<PermissionState> createPermissionStateList(List<String> list) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("createPermissionStateList() start");
        }
        ArrayList arrayList = new ArrayList();
        for (PermissionCategory permissionCategory : PermissionCategory.values()) {
            ArrayList arrayList2 = new ArrayList();
            for (PermissionGroup permissionGroup : permissionCategory.getGroupList()) {
                if (list != null) {
                    for (String str : list) {
                        if (permissionGroup.contains(str) && checkSelfPermission(str) != 0) {
                            arrayList2.add(permissionGroup);
                            break;
                        }
                    }
                }
            }
            if (arrayList2.size() != 0) {
                arrayList.add(new PermissionState(permissionCategory, arrayList2));
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("createPermissionStateList() end:PermissionState num:" + arrayList.size() + ", " + arrayList.toString());
        }
        return arrayList;
    }

    private void updateCurrentState() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("updateCurrentState() start");
        }
        int priority = HIGHEST_PRIORITY - 1;
        PermissionState permissionState = this.mCurrentPermissionState;
        if (permissionState != null) {
            priority = permissionState.getCategory().getPriority();
            if (CamLog.VERBOSE) {
                CamLog.m77d("updateCurrentState() before state=" + this.mCurrentPermissionState.getCategory().name());
            }
        } else if (CamLog.VERBOSE) {
            CamLog.m77d("updateCurrentState() before state=null");
        }
        int i = LOWEST_PRIORITY + 1;
        PermissionState permissionState2 = null;
        for (PermissionState permissionState3 : this.mPermissionStateList) {
            int priority2 = permissionState3.getCategory().getPriority();
            boolean zIsRequested = permissionState3.isRequested();
            if (priority < priority2 && priority2 < i && !zIsRequested) {
                permissionState2 = permissionState3;
                i = priority2;
            }
        }
        if (this.mCurrentPermissionState == permissionState2) {
            this.mCurrentPermissionState = null;
        } else {
            this.mCurrentPermissionState = permissionState2;
        }
        if (CamLog.VERBOSE) {
            if (this.mCurrentPermissionState != null) {
                CamLog.m77d("updateCurrentState() after state=" + this.mCurrentPermissionState.getCategory().name());
            } else {
                CamLog.m77d("updateCurrentState() after state=null");
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("updateCurrentState() end");
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onResume() start");
        }
        super.onResume();
        if (CamLog.VERBOSE) {
            if (this.mCurrentPermissionState != null) {
                CamLog.m77d("onResume() state=" + this.mCurrentPermissionState.getCategory().name());
            } else {
                CamLog.m77d("onResume() state=null");
            }
        }
        doNextAction();
        if (CamLog.VERBOSE) {
            CamLog.m77d("onResume() end");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doNextAction() {
        PermissionAction permissionActionDecideNextAction = decideNextAction();
        while (permissionActionDecideNextAction == PermissionAction.UPDATE_STATE) {
            updateCurrentState();
            permissionActionDecideNextAction = decideNextAction();
        }
        boolean zDoAction = doAction(permissionActionDecideNextAction);
        if (permissionActionDecideNextAction == PermissionAction.SHOW_POST_DIALOG) {
            updateCurrentState();
        }
        if (zDoAction) {
            return;
        }
        doNextAction();
    }

    private PermissionAction decideNextAction() {
        PermissionAction permissionAction;
        if (CamLog.VERBOSE) {
            CamLog.m77d("decideNextAction() start");
        }
        if (this.mCurrentShownDialog != null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("decideNextAction() end:DO_NOTHING");
            }
            return PermissionAction.DO_NOTHING;
        }
        PermissionState permissionState = this.mCurrentPermissionState;
        if (permissionState == null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("decideNextAction() end:FINISH");
            }
            return PermissionAction.FINISH;
        }
        if (permissionState.isRequested()) {
            if (this.mCurrentPermissionState.areAllPermissionsGranted()) {
                permissionAction = PermissionAction.UPDATE_STATE;
            } else {
                permissionAction = PermissionAction.SHOW_POST_DIALOG;
            }
        } else if (isSecure() && isRestrictedMode()) {
            permissionAction = PermissionAction.SHOW_POST_DIALOG;
        } else {
            permissionAction = PermissionAction.REQUEST_PERMISSIONS;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("decideNextAction() end:" + permissionAction.name());
        }
        return permissionAction;
    }

    private boolean doAction(PermissionAction permissionAction) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("doAction() start:" + permissionAction.name());
        }
        String[] strArr = new String[0];
        PermissionState permissionState = this.mCurrentPermissionState;
        if (permissionState != null) {
            String[] requestPermissionList = permissionState.getRequestPermissionList();
            int i = C08117.f142xe8e8e8f1[permissionAction.ordinal()];
            if (i == 1) {
                ArrayList arrayList = new ArrayList();
                for (String str : requestPermissionList) {
                    if (shouldShowRequestPermissionRationale(str)) {
                        for (PermissionGroup permissionGroup : this.mCurrentPermissionState.getRequestGroupList()) {
                            if (permissionGroup.contains(str) && permissionGroup.getPreDialogMessageId() != INVALID_ID && !arrayList.contains(permissionGroup)) {
                                arrayList.add(permissionGroup);
                                break;
                            }
                        }
                    }
                }
                if (arrayList.size() == 0) {
                    requestPermissions(requestPermissionList);
                } else {
                    showPermissionPreDialog(arrayList);
                }
            } else if (i == 2) {
                ArrayList arrayList2 = new ArrayList();
                for (String str2 : requestPermissionList) {
                    if (checkSelfPermission(str2) != 0) {
                        for (PermissionGroup permissionGroup2 : this.mCurrentPermissionState.getRequestGroupList()) {
                            if (permissionGroup2.contains(str2) && permissionGroup2.getPostDialogMessageId() != INVALID_ID && !arrayList2.contains(permissionGroup2)) {
                                arrayList2.add(permissionGroup2);
                                break;
                            }
                        }
                    }
                }
                if (arrayList2.size() == 0) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("doAction() end:not done");
                    }
                    return false;
                }
                showPermissionPostDialog(arrayList2);
            } else if (i == 3) {
                finishActivity();
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("doAction() end:done");
            }
            return true;
        }
        finishActivity();
        if (CamLog.VERBOSE) {
            CamLog.m77d("doAction() end:DONE");
        }
        return true;
    }

    /* JADX INFO: renamed from: com.sonyericsson.cameracommon.activity.RequestPermissionActivity$7 */
    static /* synthetic */ class C08117 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonyericsson$cameracommon$activity$RequestPermissionActivity$PermissionAction */
        static final /* synthetic */ int[] f142xe8e8e8f1;

        static {
            int[] iArr = new int[PermissionAction.values().length];
            f142xe8e8e8f1 = iArr;
            try {
                iArr[PermissionAction.REQUEST_PERMISSIONS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f142xe8e8e8f1[PermissionAction.SHOW_POST_DIALOG.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f142xe8e8e8f1[PermissionAction.FINISH.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void requestPermissions(String[] strArr) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("requestPermissions() start");
        }
        requestPermissions(strArr, 256);
        this.mCurrentPermissionState.setRequested();
        if (CamLog.VERBOSE) {
            CamLog.m77d("requestPermissions() end");
        }
    }

    private void showPermissionPreDialog(List<PermissionGroup> list) {
        showPermissionDialog(InputDeviceCompat.SOURCE_DPAD, list);
    }

    private void showPermissionPostDialog(List<PermissionGroup> list) {
        showPermissionDialog(514, list);
    }

    private void showPermissionDialog(int i, List<PermissionGroup> list) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("showPermissionDialog() start");
        }
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(this);
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        getResources().getString(getApplicationInfo().labelRes);
        if (i == 513) {
            ViewGroup viewGroup = (ViewGroup) layoutInflaterFrom.inflate(C1007R.layout.permission_pre_dialog, (ViewGroup) null);
            ((TextView) viewGroup.findViewById(C1007R.id.alert_dialog_header_txt)).setText(getResources().getString(C1007R.string.cinema_rec_runtime_permission_dialog_message1_txt));
            ListView listView = (ListView) viewGroup.findViewById(C1007R.id.permission_list);
            if (listView != null) {
                listView.setAdapter((ListAdapter) new PermissionAdapter(this, i, list));
            }
            builder.setTitle(getResources().getString(C1007R.string.cinema_rec_runtime_permission_dialog_title_txt));
            builder.setView(viewGroup);
            builder.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.2
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    RequestPermissionActivity requestPermissionActivity = RequestPermissionActivity.this;
                    requestPermissionActivity.requestPermissions(requestPermissionActivity.mCurrentPermissionState.getRequestPermissionList());
                    RequestPermissionActivity.this.dismissDialog();
                }
            });
            builder.setPositiveButton(C1007R.string.cinema_rec_dialog_button_ok_txt, new DialogInterface.OnClickListener() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                }
            });
            AlertDialog alertDialogCreate = builder.create();
            this.mCurrentShownDialog = alertDialogCreate;
            alertDialogCreate.show();
        } else if (i == 514) {
            ViewGroup viewGroup2 = (ViewGroup) layoutInflaterFrom.inflate(C1007R.layout.permission_post_dialog, (ViewGroup) null);
            ((TextView) viewGroup2.findViewById(C1007R.id.alert_dialog_header_txt)).setText(C1007R.string.cinema_rec_runtime_permission_dialog_message1_txt);
            ListView listView2 = (ListView) viewGroup2.findViewById(C1007R.id.permission_list);
            if (listView2 != null) {
                listView2.setAdapter((ListAdapter) new PermissionAdapter(this, i, list));
            }
            ((TextView) viewGroup2.findViewById(C1007R.id.alert_dialog_footer_txt)).setText(C1007R.string.cinema_rec_runtime_permission_dialog_message2_txt);
            builder.setTitle(getResources().getString(C1007R.string.cinema_rec_runtime_permission_dialog_title_txt));
            builder.setView(viewGroup2);
            builder.setCancelable(false);
            builder.setPositiveButton(C1007R.string.cinema_rec_dialog_button_continue_txt, new DialogInterface.OnClickListener() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.4
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    Intent intent = new Intent("android.settings.APPLICATION_DETAILS_SETTINGS", Uri.parse("package:" + RequestPermissionActivity.this.getPackageName()));
                    try {
                        RequestPermissionActivity.this.startActivity(intent);
                        if (CamLog.VERBOSE) {
                            CamLog.m77d("showPermissionDialog() launchApplicationSettings: " + intent);
                        }
                    } catch (ActivityNotFoundException e) {
                        CamLog.m78e("showPermissionDialog() launchApplicationSettings: failed.", e);
                    }
                    RequestPermissionActivity.this.dismissDialog();
                }
            });
            builder.setNegativeButton(C1007R.string.cinema_rec_dialog_button_cancel_txt, new DialogInterface.OnClickListener() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.5
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i2) {
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("showPermissionDialog() don't show global settings dialog");
                    }
                    RequestPermissionActivity.this.dismissDialog();
                    RequestPermissionActivity.this.doNextAction();
                }
            });
            builder.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: com.sonyericsson.cameracommon.activity.RequestPermissionActivity.6
                @Override // android.content.DialogInterface.OnDismissListener
                public void onDismiss(DialogInterface dialogInterface) {
                    RequestPermissionActivity.this.dismissDialog();
                }
            });
            AlertDialog alertDialogCreate2 = builder.create();
            this.mCurrentShownDialog = alertDialogCreate2;
            alertDialogCreate2.show();
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("showPermissionDialog() end");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String getPermissionGroupLabel(PermissionGroup permissionGroup) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("getPermissionGroupLabel() start");
        }
        String string = "";
        String groupName = permissionGroup.getGroupName();
        try {
            PermissionGroupInfo permissionGroupInfo = getPackageManager().getPermissionGroupInfo(groupName, 128);
            if (permissionGroupInfo != null) {
                CharSequence charSequenceLoadLabel = permissionGroupInfo.loadLabel(getPackageManager());
                if (!TextUtils.isEmpty(charSequenceLoadLabel)) {
                    string = charSequenceLoadLabel.toString();
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("getPermissionGroupLabel label :" + groupName);
                    }
                }
            }
        } catch (PackageManager.NameNotFoundException e) {
            CamLog.m79e("getPermissionGroupLabel(): " + e);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getPermissionGroupLabel() end");
        }
        return string;
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("onDestroy() start");
        }
        super.onDestroy();
        unregisterScreenOffReceiver();
        this.mCurrentPermissionState = null;
        this.mPermissionStateList = null;
        dismissDialog();
        if (CamLog.VERBOSE) {
            CamLog.m77d("onDestroy() end");
        }
    }

    private boolean isRestrictedMode() {
        KeyguardManager keyguardManager = (KeyguardManager) getSystemService("keyguard");
        return keyguardManager != null && keyguardManager.isKeyguardLocked();
    }

    private boolean isSecure() {
        KeyguardManager keyguardManager = (KeyguardManager) getSystemService("keyguard");
        return keyguardManager != null && keyguardManager.isKeyguardSecure();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismissDialog() {
        AlertDialog alertDialog = this.mCurrentShownDialog;
        if (alertDialog != null) {
            alertDialog.dismiss();
            this.mCurrentShownDialog = null;
        }
    }

    private class PermissionAdapter implements ListAdapter {
        private final Context mContext;
        private List<PermissionGroup> mGroupList;
        private final int mId;

        @Override // android.widget.ListAdapter
        public boolean areAllItemsEnabled() {
            return false;
        }

        @Override // android.widget.Adapter
        public long getItemId(int i) {
            return i;
        }

        @Override // android.widget.Adapter
        public int getItemViewType(int i) {
            return 0;
        }

        @Override // android.widget.Adapter
        public int getViewTypeCount() {
            return 1;
        }

        @Override // android.widget.Adapter
        public boolean hasStableIds() {
            return false;
        }

        @Override // android.widget.ListAdapter
        public boolean isEnabled(int i) {
            return false;
        }

        @Override // android.widget.Adapter
        public void registerDataSetObserver(DataSetObserver dataSetObserver) {
        }

        @Override // android.widget.Adapter
        public void unregisterDataSetObserver(DataSetObserver dataSetObserver) {
        }

        public PermissionAdapter(Context context, int i, List<PermissionGroup> list) {
            this.mContext = context;
            this.mId = i;
            this.mGroupList = list;
        }

        @Override // android.widget.Adapter
        public int getCount() {
            List<PermissionGroup> list = this.mGroupList;
            if (list == null) {
                return 0;
            }
            return list.size();
        }

        @Override // android.widget.Adapter
        public Object getItem(int i) {
            List<PermissionGroup> list = this.mGroupList;
            if (list == null) {
                return null;
            }
            return list.get(i);
        }

        @Override // android.widget.Adapter
        public View getView(int i, View view, ViewGroup viewGroup) {
            if (view == null) {
                view = LayoutInflater.from(this.mContext).inflate(C1007R.layout.list_item_permission, (ViewGroup) null);
            }
            PermissionGroup permissionGroup = (PermissionGroup) getItem(i);
            TextView textView = (TextView) view.findViewById(C1007R.id.name);
            TextView textView2 = (TextView) view.findViewById(C1007R.id.description);
            if (this.mId == 513 && permissionGroup != null && permissionGroup.getPreDialogMessageId() != RequestPermissionActivity.INVALID_ID) {
                textView.setText(RequestPermissionActivity.this.getPermissionGroupLabel(permissionGroup));
                textView2.setText(RequestPermissionActivity.this.getResources().getString(permissionGroup.getPreDialogMessageId()));
            } else if (this.mId == 514 && permissionGroup != null && permissionGroup.getPostDialogMessageId() != RequestPermissionActivity.INVALID_ID) {
                textView.setText(RequestPermissionActivity.this.getPermissionGroupLabel(permissionGroup));
                textView2.setText(RequestPermissionActivity.this.getResources().getString(permissionGroup.getPostDialogMessageId()));
            }
            return view;
        }

        @Override // android.widget.Adapter
        public boolean isEmpty() {
            return getCount() < 1;
        }
    }
}
