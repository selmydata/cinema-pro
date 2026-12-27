package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class HighSpeedVideoConfigurationListCapabilityItem extends CapabilityItem<List<HighSpeedVideoConfiguration>> {
    HighSpeedVideoConfigurationListCapabilityItem(String str, List<HighSpeedVideoConfiguration> list) {
        super(str, list);
    }

    HighSpeedVideoConfigurationListCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<HighSpeedVideoConfiguration> read(SharedPreferences sharedPreferences, String str) {
        if (sharedPreferences.contains(str)) {
            return SharedPrefsTranslator.getHighSpeedVideoConfigurationList(sharedPreferences.getString(str, ""));
        }
        return Collections.emptyList();
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        List<HighSpeedVideoConfiguration> list = get();
        if (list != null) {
            editor.putString(getName(), SharedPrefsTranslator.fromHighSpeedVideoConfigurationList(list));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<HighSpeedVideoConfiguration> getDefaultValue() {
        return Collections.emptyList();
    }
}
