package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;

/* JADX INFO: loaded from: classes.dex */
public class StringCapabilityItem extends CapabilityItem<String> {
    StringCapabilityItem(String str, String str2) {
        super(str, str2);
    }

    StringCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public String read(SharedPreferences sharedPreferences, String str) {
        return sharedPreferences.contains(str) ? sharedPreferences.getString(str, "") : "";
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        String str = get();
        if (str != null) {
            editor.putString(getName(), str);
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public String getDefaultValue() {
        return "";
    }
}
