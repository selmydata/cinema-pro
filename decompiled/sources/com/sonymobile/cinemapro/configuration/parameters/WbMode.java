package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public enum WbMode implements UserSettingStringValue {
    TEMPERATURE,
    PRESET;

    public static final String TAG = "WbMode";

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.WB_MODE;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return toString();
    }

    public static WbMode[] getOptions() {
        return values();
    }

    public static WbMode getDefaultValue() {
        return PRESET;
    }

    public static String getDefaultWbModeExtensionValue() {
        HashMap map = new HashMap();
        CapturingMode capturingMode = Lens.getDefaultValue().getCapturingMode();
        WbMode wbMode = PRESET;
        map.put(wbMode, WhiteBalance.getDefaultValue(capturingMode, wbMode));
        WbMode wbMode2 = TEMPERATURE;
        map.put(wbMode2, WhiteBalance.getDefaultValue(capturingMode, wbMode2));
        return new WbModeExtensionData((HashMap<WbMode, WhiteBalance>) map).serialize();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingStringValue
    public String getInitialStringValue() {
        return getDefaultWbModeExtensionValue();
    }
}
