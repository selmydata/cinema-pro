package com.sonymobile.cinemapro.common.util.storage;

import android.content.DialogInterface;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.storage.StorageManager;
import android.os.storage.StorageVolume;
import android.provider.DocumentsContract;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import com.sonymobile.cinemapro.common.C1008R;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import java.io.Serializable;
import java.util.Iterator;
import java.util.List;
import java.util.Objects;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: StorageAccessPermissionActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000J\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\u0018\u0000 \u001e2\u00020\u0001:\u0001\u001eB\u0005¢\u0006\u0002\u0010\u0002J\b\u0010\u000b\u001a\u00020\fH\u0002J\u0010\u0010\r\u001a\u00020\f2\u0006\u0010\u000e\u001a\u00020\u000fH\u0002J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\u0010\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0004H\u0002J\"\u0010\u0014\u001a\u00020\f2\u0006\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u000f2\b\u0010\u0017\u001a\u0004\u0018\u00010\u0018H\u0014J\u0012\u0010\u0019\u001a\u00020\f2\b\u0010\u001a\u001a\u0004\u0018\u00010\u001bH\u0014J\b\u0010\u001c\u001a\u00020\fH\u0014J\u0010\u0010\u001d\u001a\u00020\f2\u0006\u0010\u0012\u001a\u00020\u0004H\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0006X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u001f"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity;", "Landroidx/appcompat/app/AppCompatActivity;", "()V", "currentDialogType", "Lcom/sonymobile/cinemapro/common/util/storage/DialogType;", "currentShownDialog", "Landroidx/appcompat/app/AlertDialog;", "receiver", "Lcom/sonymobile/cinemapro/common/util/storage/StorageBroadcastReceiver;", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "dismissDialog", "", "finish", "result", "", "getNegativeClickListener", "Landroid/content/DialogInterface$OnClickListener;", "dialogType", "getPositiveClickListener", "onActivityResult", "requestCode", "resultCode", "data", "Landroid/content/Intent;", "onCreate", "savedInstanceState", "Landroid/os/Bundle;", "onDestroy", "showMessageDialog", "Companion", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class StorageAccessPermissionActivity extends AppCompatActivity {
    private static final String ACTION_START_STORAGE_ACCESS_PERMISSION_ACTIVITY = "com.sonymobile.cinemapro.permission.START_STORAGE_ACCESS_PERMISSION_ACTIVITY";
    public static final String CINEMA_PRO_STORAGE_TYPE_KEY = "com.sonymobile.cinemapro.intent.extra.StorageType";

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String EXTERNAL_STORAGE_PROVIDER_AUTHORITY = "com.android.externalstorage.documents";
    private static final int REQUEST_CODE_STORAGE_ACCESS = 3;
    public static final int REQUEST_STORAGE_ACCESS_PERMISSION = 24;
    public static final int RESULT_USER_CANCEL = 2;
    private DialogType currentDialogType;
    private AlertDialog currentShownDialog;
    private StorageBroadcastReceiver receiver;
    private StorageType storageType = StorageType.INTERNAL;

    /* JADX INFO: compiled from: StorageAccessPermissionActivity.kt */
    @Metadata(m90k = 3, m91mv = {1, 9, 0}, m93xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;
        public static final /* synthetic */ int[] $EnumSwitchMapping$1;

        static {
            int[] iArr = new int[StorageType.values().length];
            try {
                iArr[StorageType.INTERNAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[StorageType.EXTERNAL_CARD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            $EnumSwitchMapping$0 = iArr;
            int[] iArr2 = new int[DialogType.values().length];
            try {
                iArr2[DialogType.ALLOW_ACCESS_INTERNAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr2[DialogType.ALLOW_ACCESS_SD_CARD.ordinal()] = 2;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr2[DialogType.NOT_AVAILABLE_STORAGE_INTERNAL.ordinal()] = 3;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                iArr2[DialogType.NOT_AVAILABLE_STORAGE_SD_CARD.ordinal()] = 4;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                iArr2[DialogType.RECOMMEND_SD_CARD.ordinal()] = 5;
            } catch (NoSuchFieldError unused7) {
            }
            $EnumSwitchMapping$1 = iArr2;
        }
    }

    @JvmStatic
    public static final Intent newIntent(String str, StorageType storageType) {
        return INSTANCE.newIntent(str, storageType);
    }

    /* JADX INFO: compiled from: StorageAccessPermissionActivity.kt */
    @Metadata(m88d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u00042\u0006\u0010\u000e\u001a\u00020\u000fH\u0007R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\bX\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\bX\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\bX\u0086T¢\u0006\u0002\n\u0000¨\u0006\u0010"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/storage/StorageAccessPermissionActivity$Companion;", "", "()V", "ACTION_START_STORAGE_ACCESS_PERMISSION_ACTIVITY", "", "CINEMA_PRO_STORAGE_TYPE_KEY", "EXTERNAL_STORAGE_PROVIDER_AUTHORITY", "REQUEST_CODE_STORAGE_ACCESS", "", "REQUEST_STORAGE_ACCESS_PERMISSION", "RESULT_USER_CANCEL", "newIntent", "Landroid/content/Intent;", "packageName", "storageType", "Lcom/sonymobile/cinemapro/common/util/storage/StorageType;", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final Intent newIntent(String packageName, StorageType storageType) {
            Intrinsics.checkNotNullParameter(packageName, "packageName");
            Intrinsics.checkNotNullParameter(storageType, "storageType");
            Intent intent = new Intent(StorageAccessPermissionActivity.ACTION_START_STORAGE_ACCESS_PERMISSION_ACTIVITY);
            intent.setFlags(536870912);
            intent.setPackage(packageName);
            intent.putExtra(StorageAccessPermissionActivity.CINEMA_PRO_STORAGE_TYPE_KEY, storageType);
            return intent;
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        DialogType dialogType;
        super.onCreate(savedInstanceState);
        setContentView(C1008R.layout.activity_empty_layout);
        StorageType storageType = (StorageType) getIntent().getSerializableExtra(CINEMA_PRO_STORAGE_TYPE_KEY, StorageType.class);
        if (storageType != null) {
            this.storageType = storageType;
        }
        StorageBroadcastReceiver storageBroadcastReceiver = new StorageBroadcastReceiver(this, new StorageBroadcastReceiver.Listener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity.onCreate.2
            @Override // com.sonymobile.cinemapro.common.util.storage.StorageBroadcastReceiver.Listener
            public void onMounted() {
            }

            @Override // com.sonymobile.cinemapro.common.util.storage.StorageBroadcastReceiver.Listener
            public void onUnmounted() {
                StorageAccessPermissionActivity.this.dismissDialog();
                StorageAccessPermissionActivity.this.finish(2);
            }
        });
        storageBroadcastReceiver.register();
        this.receiver = storageBroadcastReceiver;
        int i = WhenMappings.$EnumSwitchMapping$0[this.storageType.ordinal()];
        if (i == 1) {
            dialogType = DialogType.ALLOW_ACCESS_INTERNAL;
        } else if (i != 2) {
            return;
        } else {
            dialogType = DialogType.ALLOW_ACCESS_SD_CARD;
        }
        showMessageDialog(dialogType);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        StorageBroadcastReceiver storageBroadcastReceiver = this.receiver;
        if (storageBroadcastReceiver != null) {
            storageBroadcastReceiver.unregister();
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        DialogType dialogType;
        Uri data2;
        super.onActivityResult(requestCode, resultCode, data);
        if (CamLog.DEBUG) {
            CamLog.m77d("onActivityResult :[request code=" + requestCode + ", result code=" + resultCode + "]");
        }
        if (requestCode == 3) {
            if (resultCode == -1) {
                if (data == null || (data2 = data.getData()) == null) {
                    return;
                }
                if (Objects.equals(DocumentsContract.getTreeDocumentId(data2), StorageUtil.getCinemaStorageRootId(this, this.storageType))) {
                    getContentResolver().takePersistableUriPermission(data2, 3);
                    CamLog.m77d("Persistent URI =" + data2);
                    if (this.storageType == StorageType.EXTERNAL_CARD) {
                        showMessageDialog(DialogType.RECOMMEND_SD_CARD);
                        return;
                    } else {
                        finish(-1);
                        return;
                    }
                }
            }
            int i = WhenMappings.$EnumSwitchMapping$0[this.storageType.ordinal()];
            if (i == 1) {
                dialogType = DialogType.NOT_AVAILABLE_STORAGE_INTERNAL;
            } else if (i != 2) {
                return;
            } else {
                dialogType = DialogType.NOT_AVAILABLE_STORAGE_SD_CARD;
            }
            showMessageDialog(dialogType);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void finish(int result) {
        setResult(result, new Intent());
        finishAndRemoveTask();
        this.currentShownDialog = null;
    }

    private final void showMessageDialog(DialogType dialogType) {
        if (CamLog.DEBUG) {
            CamLog.m77d("Show storage access permission dialog : " + dialogType);
        }
        StorageAccessPermissionActivity storageAccessPermissionActivity = this;
        View viewInflate = LayoutInflater.from(storageAccessPermissionActivity).inflate(C1008R.layout.dialog_access_permission, (ViewGroup) null);
        if (viewInflate == null) {
            return;
        }
        View viewFindViewById = viewInflate.findViewById(C1008R.id.alert_dialog_header_txt);
        Intrinsics.checkNotNull(viewFindViewById, "null cannot be cast to non-null type android.widget.TextView");
        TextView textView = (TextView) viewFindViewById;
        String string = viewInflate.getResources().getString(ArraysKt.first(dialogType.getMessageIds()));
        Intrinsics.checkNotNullExpressionValue(string, "getString(...)");
        if (dialogType.getMessageIds().length > 1) {
            int length = dialogType.getMessageIds().length;
            for (int i = 1; i < length; i++) {
                string = (string + "\n") + viewInflate.getResources().getString(dialogType.getMessageIds()[i]);
            }
        }
        textView.setText(string);
        AlertDialog.Builder builder = new AlertDialog.Builder(storageAccessPermissionActivity, C1008R.style.Theme_SomcCamera_AlertDialog);
        builder.setView(viewInflate);
        builder.setCancelable(false);
        if (dialogType.getTitleId() != -1) {
            builder.setTitle(dialogType.getTitleId());
        }
        if (dialogType.getPositiveButtonId() != -1) {
            builder.setPositiveButton(dialogType.getPositiveButtonId(), getPositiveClickListener(dialogType));
        }
        if (dialogType.getNegativeButtonId() != -1) {
            builder.setNegativeButton(dialogType.getNegativeButtonId(), getNegativeClickListener(dialogType));
        }
        builder.create();
        this.currentShownDialog = builder.show();
        this.currentDialogType = dialogType;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void dismissDialog() {
        AlertDialog alertDialog = this.currentShownDialog;
        if (alertDialog != null) {
            if (alertDialog != null) {
                alertDialog.dismiss();
            }
            this.currentShownDialog = null;
            DialogType dialogType = this.currentDialogType;
            Intrinsics.checkNotNull(dialogType);
            int errorDialogNumber = IddUtilCommon.getErrorDialogNumber(dialogType);
            if (errorDialogNumber != Integer.MAX_VALUE) {
                IddUtilCommon.sendDialogClosedEvent(errorDialogNumber);
            }
        }
    }

    private final DialogInterface.OnClickListener getPositiveClickListener(DialogType dialogType) {
        int i = WhenMappings.$EnumSwitchMapping$1[dialogType.ordinal()];
        if (i == 1 || i == 2 || i == 3 || i == 4) {
            return new DialogInterface.OnClickListener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity$$ExternalSyntheticLambda0
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    StorageAccessPermissionActivity.getPositiveClickListener$lambda$6(this.f$0, dialogInterface, i2);
                }
            };
        }
        if (i == 5) {
            return new DialogInterface.OnClickListener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity$$ExternalSyntheticLambda1
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    StorageAccessPermissionActivity.getPositiveClickListener$lambda$7(this.f$0, dialogInterface, i2);
                }
            };
        }
        throw new NoWhenBranchMatchedException();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getPositiveClickListener$lambda$6(StorageAccessPermissionActivity this$0, DialogInterface dialogInterface, int i) {
        String cinemaStorageRootId;
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        Object systemService = this$0.getSystemService("storage");
        Intrinsics.checkNotNull(systemService, "null cannot be cast to non-null type android.os.storage.StorageManager");
        Serializable serializableExtra = this$0.getIntent().getSerializableExtra(CINEMA_PRO_STORAGE_TYPE_KEY, StorageType.class);
        Intrinsics.checkNotNull(serializableExtra);
        StorageType storageType = (StorageType) serializableExtra;
        List<StorageVolume> storageVolumes = ((StorageManager) systemService).getStorageVolumes();
        Intrinsics.checkNotNullExpressionValue(storageVolumes, "getStorageVolumes(...)");
        Iterator it = CollectionsKt.filterNotNull(storageVolumes).iterator();
        while (it.hasNext()) {
            if (storageType == StorageUtil.getVolumeType((StorageVolume) it.next()) && (cinemaStorageRootId = StorageUtil.getCinemaStorageRootId(this$0.getApplicationContext(), storageType)) != null) {
                Uri uriBuildDocumentUri = DocumentsContract.buildDocumentUri(EXTERNAL_STORAGE_PROVIDER_AUTHORITY, cinemaStorageRootId);
                Intent intent = new Intent("android.intent.action.OPEN_DOCUMENT_TREE");
                intent.putExtra("android.provider.extra.INITIAL_URI", uriBuildDocumentUri);
                this$0.startActivityForResult(intent, 3);
            }
        }
        this$0.dismissDialog();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getPositiveClickListener$lambda$7(StorageAccessPermissionActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.dismissDialog();
        this$0.finish(-1);
    }

    private final DialogInterface.OnClickListener getNegativeClickListener(DialogType dialogType) {
        int i = WhenMappings.$EnumSwitchMapping$1[dialogType.ordinal()];
        if (i == 1) {
            return new DialogInterface.OnClickListener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity$$ExternalSyntheticLambda2
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    StorageAccessPermissionActivity.getNegativeClickListener$lambda$8(this.f$0, dialogInterface, i2);
                }
            };
        }
        if (i == 2) {
            return new DialogInterface.OnClickListener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity$$ExternalSyntheticLambda3
                @Override // android.content.DialogInterface.OnClickListener
                public final void onClick(DialogInterface dialogInterface, int i2) {
                    StorageAccessPermissionActivity.getNegativeClickListener$lambda$9(this.f$0, dialogInterface, i2);
                }
            };
        }
        return new DialogInterface.OnClickListener() { // from class: com.sonymobile.cinemapro.common.util.storage.StorageAccessPermissionActivity$$ExternalSyntheticLambda4
            @Override // android.content.DialogInterface.OnClickListener
            public final void onClick(DialogInterface dialogInterface, int i2) {
                StorageAccessPermissionActivity.getNegativeClickListener$lambda$10(this.f$0, dialogInterface, i2);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getNegativeClickListener$lambda$8(StorageAccessPermissionActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.dismissDialog();
        this$0.showMessageDialog(DialogType.NOT_AVAILABLE_STORAGE_INTERNAL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getNegativeClickListener$lambda$9(StorageAccessPermissionActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.dismissDialog();
        this$0.showMessageDialog(DialogType.NOT_AVAILABLE_STORAGE_SD_CARD);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void getNegativeClickListener$lambda$10(StorageAccessPermissionActivity this$0, DialogInterface dialogInterface, int i) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.dismissDialog();
        this$0.finish(2);
    }
}
