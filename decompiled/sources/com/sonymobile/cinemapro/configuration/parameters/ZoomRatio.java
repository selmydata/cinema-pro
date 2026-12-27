package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public enum ZoomRatio implements UserSettingFloatValue {
    DUMMY_VALUE(-1, -1);

    private static final float INITIAL_ZOOM_RATIO = 1.0f;
    private final int mIconId;
    private final int mTextId;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingFloatValue
    public float getInitialFloatValue() {
        return 1.0f;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return 0;
    }

    ZoomRatio(int i, int i2) {
        this.mIconId = i;
        this.mTextId = i2;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.ZOOM_RATIO;
    }

    public static ZoomRatio[] getOptions() {
        return values();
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
        return toString();
    }

    public static boolean isOpticalZoomSupported() {
        for (CapturingMode capturingMode : CapturingMode.values()) {
            if (CameraInfoUtil.isCapturingModeSupported(capturingMode) && PlatformCapability.isOpticalZoomSupported(CameraInfoUtil.getCameraId(capturingMode))) {
                return true;
            }
        }
        return false;
    }

    public static ZoomRatio getDefaultValue() {
        return DUMMY_VALUE;
    }
}
