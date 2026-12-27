package com.sonymobile.cinemapro.debug;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.widget.Toast;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.SwitchPreference;
import com.sonyericsson.cameracommon.constants.CommonConstants;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.setting.SharedPreferencesAccessor;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: DebugMenuFragment.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u00012\u00020\u0002B\u0005¢\u0006\u0002\u0010\u0003J\b\u0010\u0004\u001a\u00020\u0005H\u0003J\b\u0010\u0006\u001a\u00020\u0005H\u0002J\b\u0010\u0007\u001a\u00020\u0005H\u0002J\b\u0010\b\u001a\u00020\u0005H\u0002J\b\u0010\t\u001a\u00020\u0005H\u0002J\b\u0010\n\u001a\u00020\u0005H\u0002J\b\u0010\u000b\u001a\u00020\u0005H\u0002J\b\u0010\f\u001a\u00020\u0005H\u0002J\u0012\u0010\r\u001a\u00020\u00052\b\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0018\u0010\u0010\u001a\u00020\u00052\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u001c\u0010\u0015\u001a\u00020\u00052\b\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\u0010\u0016\u001a\u0004\u0018\u00010\u0017H\u0016J\u0010\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001bH\u0016J\b\u0010\u001c\u001a\u00020\u0005H\u0016J\b\u0010\u001d\u001a\u00020\u0005H\u0016J\u001a\u0010\u001e\u001a\u00020\u00052\u0006\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\u0017H\u0016J\u0010\u0010\"\u001a\u00020\u00052\u0006\u0010#\u001a\u00020$H\u0002J\b\u0010%\u001a\u00020\u0005H\u0002¨\u0006&"}, m89d2 = {"Lcom/sonymobile/cinemapro/debug/DebugMenuFragment;", "Landroidx/preference/PreferenceFragmentCompat;", "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;", "()V", "clearFingerPrint", "", "initialize", "initializeAutoPowerOff", "initializeChangeProjectSetting", "initializeExecutorException", "initializeForceSettingMigration", "initializeLowPowerMode", "initializeShowSpiritLevelInDegrees", "onActivityCreated", "savedInstanceState", "Landroid/os/Bundle;", "onCreateOptionsMenu", "menu", "Landroid/view/Menu;", "inflater", "Landroid/view/MenuInflater;", "onCreatePreferences", "rootKey", "", "onOptionsItemSelected", "", "item", "Landroid/view/MenuItem;", "onPause", "onResume", "onSharedPreferenceChanged", "sharedPreferences", "Landroid/content/SharedPreferences;", ProjectDataStore.DatabaseMetadata.KEY, "reset", "context", "Landroid/content/Context;", "showKillProcessToast", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class DebugMenuFragment extends PreferenceFragmentCompat implements SharedPreferences.OnSharedPreferenceChangeListener {
    @Override // androidx.preference.PreferenceFragmentCompat
    public void onCreatePreferences(Bundle savedInstanceState, String rootKey) {
        getPreferenceManager().setSharedPreferencesName(DebugParameterUtils.SHARED_PREFERENCES_CINEMAPRO_DEBUG);
        setPreferencesFromResource(C1007R.xml.debug_preferences, rootKey);
        initialize();
    }

    @Override // androidx.fragment.app.Fragment
    public void onActivityCreated(Bundle savedInstanceState) {
        super.onActivityCreated(savedInstanceState);
        setHasOptionsMenu(true);
    }

    @Override // androidx.fragment.app.Fragment
    public void onCreateOptionsMenu(Menu menu, MenuInflater inflater) {
        Intrinsics.checkNotNullParameter(menu, "menu");
        Intrinsics.checkNotNullParameter(inflater, "inflater");
        super.onCreateOptionsMenu(menu, inflater);
        inflater.inflate(C1007R.menu.debug_fragment_actionbar, menu);
    }

    @Override // androidx.fragment.app.Fragment
    public boolean onOptionsItemSelected(MenuItem item) {
        Intrinsics.checkNotNullParameter(item, "item");
        Context context = getContext();
        if (context == null || item.getItemId() != C1007R.id.debug_fragment_actionbar_reset) {
            return true;
        }
        reset(context);
        return true;
    }

    @Override // androidx.fragment.app.Fragment
    public void onResume() {
        super.onResume();
        SharedPreferences sharedPreferences = getPreferenceScreen().getSharedPreferences();
        if (sharedPreferences != null) {
            sharedPreferences.registerOnSharedPreferenceChangeListener(this);
        }
    }

    @Override // androidx.fragment.app.Fragment
    public void onPause() {
        super.onPause();
        SharedPreferences sharedPreferences = getPreferenceScreen().getSharedPreferences();
        if (sharedPreferences != null) {
            sharedPreferences.unregisterOnSharedPreferenceChangeListener(this);
        }
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String key) {
        Intrinsics.checkNotNullParameter(sharedPreferences, "sharedPreferences");
        if (key != null) {
            switch (key.hashCode()) {
                case -1204311718:
                    if (key.equals(DebugParameterUtils.KEY_DEBUG_DEVICE_STATE_TRANSITION_RESTRICTED)) {
                        Preference preferenceFindPreference = findPreference(key);
                        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
                        ((SwitchPreference) preferenceFindPreference).setChecked(sharedPreferences.getBoolean(key, false));
                        break;
                    }
                    break;
                case 765107083:
                    if (key.equals(DebugParameterUtils.KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING)) {
                        Preference preferenceFindPreference2 = findPreference(key);
                        Intrinsics.checkNotNull(preferenceFindPreference2, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
                        ((SwitchPreference) preferenceFindPreference2).setChecked(sharedPreferences.getBoolean(key, false));
                        break;
                    }
                    break;
                case 1006054472:
                    if (key.equals(DebugParameterUtils.KEY_DEBUG_DISABLE_AUTO_POWER_OFF)) {
                        Preference preferenceFindPreference3 = findPreference(key);
                        Intrinsics.checkNotNull(preferenceFindPreference3, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
                        ((SwitchPreference) preferenceFindPreference3).setChecked(sharedPreferences.getBoolean(key, false));
                    }
                    break;
                case 1042136819:
                    if (key.equals(DebugParameterUtils.KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION)) {
                        Preference preferenceFindPreference4 = findPreference(key);
                        Intrinsics.checkNotNull(preferenceFindPreference4, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
                        ((SwitchPreference) preferenceFindPreference4).setChecked(sharedPreferences.getBoolean(key, false));
                        break;
                    }
                    break;
                case 2012347019:
                    if (key.equals(DebugParameterUtils.KEY_DEBUG_DISABLE_LOW_POWER_MODE)) {
                        Preference preferenceFindPreference5 = findPreference(key);
                        Intrinsics.checkNotNull(preferenceFindPreference5, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
                        ((SwitchPreference) preferenceFindPreference5).setChecked(sharedPreferences.getBoolean(key, false));
                        showKillProcessToast();
                        break;
                    }
                    break;
            }
        }
    }

    private final void initialize() {
        initializeAutoPowerOff();
        initializeLowPowerMode();
        initializeForceSettingMigration();
        initializeShowSpiritLevelInDegrees();
        initializeChangeProjectSetting();
        initializeExecutorException();
    }

    private final void initializeAutoPowerOff() {
        Preference preferenceFindPreference = findPreference(DebugParameterUtils.KEY_DEBUG_DISABLE_AUTO_POWER_OFF);
        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
        ((SwitchPreference) preferenceFindPreference).setChecked(getPreferenceScreen().getSharedPreferences().getBoolean(DebugParameterUtils.KEY_DEBUG_DISABLE_AUTO_POWER_OFF, false));
    }

    private final void initializeLowPowerMode() {
        Preference preferenceFindPreference = findPreference(DebugParameterUtils.KEY_DEBUG_DISABLE_LOW_POWER_MODE);
        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
        ((SwitchPreference) preferenceFindPreference).setChecked(getPreferenceScreen().getSharedPreferences().getBoolean(DebugParameterUtils.KEY_DEBUG_DISABLE_LOW_POWER_MODE, false));
    }

    private final void initializeForceSettingMigration() {
        findPreference(DebugParameterUtils.KEY_DEBUG_FORCE_MIGRATE_SETTINGS).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: com.sonymobile.cinemapro.debug.DebugMenuFragment$$ExternalSyntheticLambda0
            @Override // androidx.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return DebugMenuFragment.initializeForceSettingMigration$lambda$0(this.f$0, preference);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean initializeForceSettingMigration$lambda$0(DebugMenuFragment this$0, Preference preference) {
        Intrinsics.checkNotNullParameter(this$0, "this$0");
        this$0.clearFingerPrint();
        return true;
    }

    private final void initializeShowSpiritLevelInDegrees() {
        Preference preferenceFindPreference = findPreference(DebugParameterUtils.KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES);
        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
        ((SwitchPreference) preferenceFindPreference).setChecked(getPreferenceScreen().getSharedPreferences().getBoolean(DebugParameterUtils.KEY_DEBUG_SHOW_SPIRIT_LEVEL_IN_DEGREES, false));
    }

    private final void initializeChangeProjectSetting() {
        Preference preferenceFindPreference = findPreference(DebugParameterUtils.KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING);
        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
        ((SwitchPreference) preferenceFindPreference).setChecked(getPreferenceScreen().getSharedPreferences().getBoolean(DebugParameterUtils.KEY_DEBUG_ENABLE_CHANGE_PROJECT_SETTING, false));
    }

    private final void initializeExecutorException() {
        Preference preferenceFindPreference = findPreference(DebugParameterUtils.KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION);
        Intrinsics.checkNotNull(preferenceFindPreference, "null cannot be cast to non-null type androidx.preference.SwitchPreference");
        ((SwitchPreference) preferenceFindPreference).setChecked(getPreferenceScreen().getSharedPreferences().getBoolean(DebugParameterUtils.KEY_DEBUG_ENABLE_EXECUTOR_EXCEPTION, false));
    }

    private final void reset(Context context) {
        DebugParameterUtils.INSTANCE.reset(context);
        initialize();
    }

    private final void showKillProcessToast() {
        Toast.makeText(getContext(), C1007R.string.debug_preference_toast_kill_process, 0).show();
    }

    private final void clearFingerPrint() {
        for (CameraInfo.CameraId cameraId : CameraInfo.CameraId.values()) {
            if (PlatformCapability.isCameraIdSupported(cameraId)) {
                SharedPreferences sharedPreferences = SharedPreferencesAccessor.getSharedPreferences(getContext(), PlatformCapability.getFileNameForCameraCapability(cameraId), 0);
                if (sharedPreferences == null) {
                    return;
                } else {
                    sharedPreferences.edit().remove(CommonConstants.FINGERPRINT).commit();
                }
            }
        }
        Toast.makeText(getContext(), C1007R.string.debug_preference_toast_execute_settings_migration, 0).show();
    }
}
