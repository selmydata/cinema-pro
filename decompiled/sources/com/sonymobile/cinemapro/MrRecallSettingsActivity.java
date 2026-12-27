package com.sonymobile.cinemapro;

import android.os.Bundle;
import com.sonyericsson.cameracommon.utility.PermissionsUtil;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.p005mr.setting.MrManager;
import com.sonymobile.cinemapro.p005mr.setting.MrSettings;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrRecallSettingsActivity.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0002J\u0012\u0010\b\u001a\u00020\t2\b\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0014J\b\u0010\f\u001a\u00020\tH\u0016J\u0010\u0010\r\u001a\u00020\t2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0005\u001a\u0004\u0018\u00010\u0004X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\u0010"}, m89d2 = {"Lcom/sonymobile/cinemapro/MrRecallSettingsActivity;", "Lcom/sonymobile/cinemapro/MrBaseActivity;", "()V", "currentProjectFps", "", "currentResolution", "isProjectInfoExists", "", "onCreate", "", "savedInstanceState", "Landroid/os/Bundle;", "onLoadSettings", "onSlotItemSelected", "slotItem", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrRecallSettingsActivity extends MrBaseActivity {
    private String currentProjectFps;
    private String currentResolution;
    private boolean isProjectInfoExists;

    @Override // com.sonymobile.cinemapro.MrBaseActivity, androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        if (PlatformCapability.isPrepared() && PermissionsUtil.arePermissionsGranted(this)) {
            Bundle extras = getIntent().getExtras();
            this.currentProjectFps = extras != null ? extras.getString(MrBaseActivity.EXTRA_CURRENT_PROJECT_FPS) : null;
            Bundle extras2 = getIntent().getExtras();
            this.currentResolution = extras2 != null ? extras2.getString(MrBaseActivity.EXTRA_CURRENT_RESOLUTION) : null;
            Bundle extras3 = getIntent().getExtras();
            Boolean boolValueOf = extras3 != null ? Boolean.valueOf(extras3.getBoolean(MrBaseActivity.EXTRA_IS_PROJECT_INFO_EXISTS)) : null;
            Intrinsics.checkNotNull(boolValueOf);
            this.isProjectInfoExists = boolValueOf.booleanValue();
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x006d  */
    @Override // com.sonymobile.cinemapro.MrBaseActivity, com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onLoadSettings() {
        super.onLoadSettings();
        MrManager mrManager = this.mMrManager;
        SlotItem mLastSelectedSlotItem = this.mLastSelectedSlotItem;
        Intrinsics.checkNotNullExpressionValue(mLastSelectedSlotItem, "mLastSelectedSlotItem");
        MrSettings mrSettings = mrManager.getMrSettings(mLastSelectedSlotItem);
        Fps fps = mrSettings.getCameraSettings().getFps();
        VideoSize videoSize = mrSettings.getCameraSettings().getVideoSize();
        if (this.isProjectInfoExists) {
            String str = this.currentProjectFps;
            if (str == null) {
                throw new IllegalStateException("Required value was null.".toString());
            }
            if (Intrinsics.areEqual(str, fps != null ? fps.name() : null)) {
                String str2 = this.currentResolution;
                if (str2 == null) {
                    throw new IllegalStateException("Required value was null.".toString());
                }
                if (Intrinsics.areEqual(str2, videoSize != null ? videoSize.name() : null)) {
                    this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_CAMERA_SETTINGS, mrSettings.getCameraSettings());
                    this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_COMMON_SETTINGS, mrSettings.getCommonSettings());
                    this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_SLOT_NUM, this.mLastSelectedSlotItem.getSlotNumber());
                    this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 2);
                    setResult(-1, this.resultIntent);
                }
            }
            this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 3);
            setResult(-1, this.resultIntent);
        } else {
            this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_CAMERA_SETTINGS, mrSettings.getCameraSettings());
            this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_COMMON_SETTINGS, mrSettings.getCommonSettings());
            this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_SLOT_NUM, this.mLastSelectedSlotItem.getSlotNumber());
            this.resultIntent.putExtra(MrBaseActivity.EXTRA_KEY_RESULT_TYPE, 2);
            setResult(-1, this.resultIntent);
        }
        finish();
    }

    @Override // com.sonymobile.cinemapro.MrBaseActivity, com.sonymobile.cinemapro.p005mr.MrUserOperationListener
    public void onSlotItemSelected(SlotItem slotItem) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        super.onSlotItemSelected(slotItem);
        launchMrSettingDetailFragment(slotItem.getDefaultSlotName(this), this.mMrManager.getMrSettings(slotItem));
    }
}
