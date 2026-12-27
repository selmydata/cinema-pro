package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public enum AwbLock implements UserSettingBooleanValue {
    ON,
    OFF;

    public static final String TAG = "AwbLock";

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
        return UserSettingKey.AWB_LOCK;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return toString();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingBooleanValue
    public boolean getBooleanValue() {
        return this == ON;
    }

    public static AwbLock[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        arrayList.add(OFF);
        if (PlatformCapability.isPrepared() && PlatformCapability.isAwbLockSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            arrayList.add(ON);
        }
        return (AwbLock[]) arrayList.toArray(new AwbLock[0]);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public static AwbLock getDefaultValue() {
        return OFF;
    }
}
