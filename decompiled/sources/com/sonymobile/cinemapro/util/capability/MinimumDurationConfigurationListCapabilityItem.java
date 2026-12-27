package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class MinimumDurationConfigurationListCapabilityItem extends CapabilityItem<List<MinimumDurationConfiguration>> {
    MinimumDurationConfigurationListCapabilityItem(String str, List<MinimumDurationConfiguration> list) {
        super(str, list);
    }

    MinimumDurationConfigurationListCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<MinimumDurationConfiguration> read(SharedPreferences sharedPreferences, String str) {
        if (sharedPreferences.contains(str)) {
            return SharedPrefsTranslator.getMinimumDurationConfigurationList(sharedPreferences.getString(str, ""));
        }
        return Collections.emptyList();
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        List<MinimumDurationConfiguration> list = get();
        if (list != null) {
            editor.putString(getName(), SharedPrefsTranslator.fromMinimumDurationConfigurationList(list));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<MinimumDurationConfiguration> getDefaultValue() {
        return Collections.emptyList();
    }
}
