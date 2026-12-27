package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public enum FocusRange implements UserSettingIntValue {
    AF(-1, -1),
    MF(-1, -1),
    DEFAULT(-1, -1);

    public static final int DIVISOR_FOR_SIDE_OF_TOUCH_AUTO_FOCUS_AREA = 6;
    private static final int INITIAL_FOCUS_RANGE = (int) getThreshold();
    public static final int NUMBER_OF_DIVISION_FOR_THE_WHOLE_RANGE = 999;
    public static final int RATIO_OF_THE_RANGE_FROM_1M_TO_INFINITY = 1;
    public static final int RATIO_OF_THE_RANGE_FROM_MACRO_TO_1M = 2;
    private final int mIconId;
    private final int mTextId;

    public static float getThreshold() {
        return 333.0f;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return 0;
    }

    FocusRange(int i, int i2) {
        this.mIconId = i;
        this.mTextId = i2;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return this.mIconId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.FOCUS_RANGE;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return this.mTextId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return toString();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingIntValue
    public int getInitialIntValue() {
        return INITIAL_FOCUS_RANGE;
    }

    public static float calculateFocusRange(CameraInfo.CameraId cameraId, int i) {
        float fFloatValue = PlatformCapability.getCameraCapability(cameraId).MACRO_FOCUS_RANGE.get().floatValue();
        float fFloatValue2 = CameraParameters.MANUAL_FOCUS_INFINITY.floatValue();
        float fFloatValue3 = CameraParameters.MANUAL_FOCUS_1M.floatValue();
        float f = i;
        float threshold = getThreshold();
        if (0.0f <= f && f < threshold) {
            return fFloatValue2 + ((Math.abs(fFloatValue3 - fFloatValue2) / threshold) * f);
        }
        if (threshold > f || f > 999.0f) {
            return 1.0f;
        }
        return fFloatValue3 + ((Math.abs(fFloatValue3 - fFloatValue) / (999.0f - threshold)) * (f - threshold));
    }

    public static boolean isInRange(int i) {
        float f = i;
        return Float.compare(f, 0.0f) >= 0 && Float.compare(999.0f, f) >= 0;
    }

    public static float getFocusRangeKnobPosition(CameraInfo.CameraId cameraId, float f) {
        float fFloatValue = PlatformCapability.getCameraCapability(cameraId).MACRO_FOCUS_RANGE.get().floatValue();
        if (Float.compare(f, fFloatValue) > 0) {
            return 999.0f;
        }
        float fFloatValue2 = CameraParameters.MANUAL_FOCUS_INFINITY.floatValue();
        float fFloatValue3 = CameraParameters.MANUAL_FOCUS_1M.floatValue();
        float threshold = getThreshold();
        float fAbs = ((f - fFloatValue3) / (Math.abs(fFloatValue3 - fFloatValue) / (999.0f - threshold))) + threshold;
        if (threshold <= fAbs && fAbs <= 999.0f) {
            return fAbs;
        }
        float fAbs2 = (f - fFloatValue2) / (Math.abs(fFloatValue3 - fFloatValue2) / threshold);
        return (0.0f > fAbs2 || fAbs2 >= threshold) ? threshold : fAbs2;
    }

    public static FocusRange[] getOptions(CameraInfo.CameraId cameraId) {
        if (PlatformCapability.isPrepared()) {
            if (PlatformCapability.isManualFocusSupported(cameraId)) {
                return values();
            }
            return new FocusRange[0];
        }
        return new FocusRange[]{DEFAULT};
    }

    public static FocusRange getDefaultValue() {
        return MF;
    }
}
