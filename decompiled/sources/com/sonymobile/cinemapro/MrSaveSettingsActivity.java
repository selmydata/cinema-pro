package com.sonymobile.cinemapro;

import android.os.Bundle;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.p005mr.setting.MrCameraSettings;
import com.sonymobile.cinemapro.p005mr.setting.MrCommonSettings;
import com.sonymobile.cinemapro.p005mr.setting.MrManager;
import com.sonymobile.cinemapro.p005mr.setting.MrSettings;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.io.Serializable;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSaveSettingsActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\u0005\u001a\u00020\u00062\b\u0010\u0007\u001a\u0004\u0018\u00010\bH\u0014J\b\u0010\t\u001a\u00020\u0006H\u0016J\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\u000b\u001a\u00020\fH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\r"}, m89d2 = {"Lcom/sonymobile/cinemapro/MrSaveSettingsActivity;", "Lcom/sonymobile/cinemapro/MrBaseActivity;", "()V", "mrSettingsToSave", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onOverWriteSettings", "onSlotItemSelected", "slotItem", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrSaveSettingsActivity extends MrBaseActivity {
    private MrSettings mrSettingsToSave;

    @Override // com.sonymobile.cinemapro.MrBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (PlatformCapability.isPrepared() && PermissionsUtil.arePermissionsGranted(this)) {
            Bundle extras = getIntent().getExtras();
            Serializable serializable = extras != null ? extras.getSerializable(MrBaseActivity.EXTRA_KEY_CAMERA_SETTINGS) : null;
            Intrinsics.checkNotNull(serializable, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrCameraSettings");
            MrCameraSettings mrCameraSettings = (MrCameraSettings) serializable;
            Bundle extras2 = getIntent().getExtras();
            Serializable serializable2 = extras2 != null ? extras2.getSerializable(MrBaseActivity.EXTRA_KEY_COMMON_SETTINGS) : null;
            Intrinsics.checkNotNull(serializable2, "null cannot be cast to non-null type com.sonymobile.cinemapro.mr.setting.MrCommonSettings");
            this.mrSettingsToSave = new MrSettings(mrCameraSettings, (MrCommonSettings) serializable2);
        }
    }

    @Override // com.sonymobile.cinemapro.MrBaseActivity, com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onOverWriteSettings() {
        MrManager mrManager = this.mMrManager;
        SlotItem mLastSelectedSlotItem = this.mLastSelectedSlotItem;
        Intrinsics.checkNotNullExpressionValue(mLastSelectedSlotItem, "mLastSelectedSlotItem");
        MrSettings mrSettings = this.mrSettingsToSave;
        if (mrSettings == null) {
            throw new IllegalStateException("Required value was null.".toString());
        }
        mrManager.setMrSettings(mLastSelectedSlotItem, mrSettings);
        MrManager mrManager2 = this.mMrManager;
        SlotItem mLastSelectedSlotItem2 = this.mLastSelectedSlotItem;
        Intrinsics.checkNotNullExpressionValue(mLastSelectedSlotItem2, "mLastSelectedSlotItem");
        mrManager2.setSavedTime(mLastSelectedSlotItem2, LocalDateTime.now().toEpochSecond(ZoneOffset.UTC));
        this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_SLOT_NUM, this.mLastSelectedSlotItem.getSlotNumber());
        this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 1);
        setResult(-1, this.resultIntent);
        finish();
    }

    @Override // com.sonymobile.cinemapro.MrBaseActivity, com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onSlotItemSelected(SlotItem slotItem) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        super.onSlotItemSelected(slotItem);
        launchMrSettingDetailFragment(slotItem.getDefaultSlotName(this), this.mrSettingsToSave);
    }
}
