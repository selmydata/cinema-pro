package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import android.util.Range;

/* JADX INFO: loaded from: classes.dex */
public class FloatRangeCapabilityItem extends CapabilityItem<Range<Float>> {
    FloatRangeCapabilityItem(String str, Range<Float> range) {
        super(str, range);
    }

    FloatRangeCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public Range<Float> read(SharedPreferences sharedPreferences, String str) {
        if (sharedPreferences.contains(str)) {
            return SharedPrefsTranslator.getFloatRange(sharedPreferences.getString(str, ""));
        }
        return new Range<>(Float.valueOf(0.0f), Float.valueOf(0.0f));
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        Range<Float> range = get();
        if (range != null) {
            editor.putString(getName(), SharedPrefsTranslator.fromFloatRange(range));
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public Range<Float> getDefaultValue() {
        Float fValueOf = Float.valueOf(0.0f);
        return new Range<>(fValueOf, fValueOf);
    }
}
