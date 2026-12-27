package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class VideoConfigurationMapListCapabilityItem extends CapabilityItem<List<VideoConfigurationMap>> {
    VideoConfigurationMapListCapabilityItem(String str, List<VideoConfigurationMap> list) {
        super(str, list);
    }

    VideoConfigurationMapListCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<VideoConfigurationMap> read(SharedPreferences sharedPreferences, String str) {
        if (sharedPreferences.contains(str)) {
            return SharedPrefsTranslator.getVideoConfigurationMapList(sharedPreferences.getString(str, ""));
        }
        return Collections.emptyList();
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        List<VideoConfigurationMap> list = get();
        if (list != null) {
            editor.putString(getName(), SharedPrefsTranslator.fromVideoConfigurationMapList(list));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public List<VideoConfigurationMap> getDefaultValue() {
        return Collections.emptyList();
    }
}
