package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public enum Peaking implements UserSettingValue {
    ON(-1, C1007R.string.cinema_rec_common_value_on_txt, "on"),
    OFF(-1, C1007R.string.cinema_rec_common_value_off_txt, "off");

    private final int mIconId;
    private final int mTextId;
    private final String mValue;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    Peaking(int i, int i2, String str) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mValue = str;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.PEAKING;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return this.mIconId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return this.mTextId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return this.mValue;
    }

    public static Peaking[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared() && PlatformCapability.isPeakingSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            arrayList.add(ON);
        }
        arrayList.add(OFF);
        return (Peaking[]) arrayList.toArray(new Peaking[0]);
    }

    public static Peaking getDefaultValue() {
        return OFF;
    }
}
