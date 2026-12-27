package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum Iris implements UserSettingValue {
    F_1_6(-1, -1, 1.6f),
    F_1_7(-1, -1, 1.7f),
    F_2_0(-1, -1, 2.0f),
    F_2_2(-1, -1, 2.2f),
    F_2_3(-1, -1, 2.3f),
    F_2_4(-1, -1, 2.4f),
    F_2_8(-1, -1, 2.8f),
    F_4_0(-1, -1, 4.0f);

    private static final float APERTURE_COMPARE_THRESHOLD = 0.05f;
    private static final int sParameterTextId = -1;
    private final float mConfigApertureValue;
    private final int mIconId;
    private final int mTextId;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    Iris(int i, int i2, float f) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mConfigApertureValue = f;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.IRIS;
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

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public float getApertureValue(CameraInfo.CameraId cameraId) {
        List<Float> supportedApertures = PlatformCapability.getSupportedApertures(cameraId);
        Iterator<Float> it = supportedApertures.iterator();
        while (it.hasNext()) {
            float fFloatValue = it.next().floatValue();
            if (Math.abs(this.mConfigApertureValue - fFloatValue) <= 0.05f) {
                return fFloatValue;
            }
        }
        return supportedApertures.size() > 0 ? supportedApertures.get(0).floatValue() : this.mConfigApertureValue;
    }

    public static Iris[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        List<Float> apertures = CameraInfoUtil.getApertures(capturingMode);
        if (apertures != null) {
            for (Iris iris : values()) {
                Iterator<Float> it = apertures.iterator();
                while (it.hasNext()) {
                    if (Math.abs(iris.mConfigApertureValue - it.next().floatValue()) <= 0.05f) {
                        arrayList.add(iris);
                    }
                }
            }
        }
        return (Iris[]) arrayList.toArray(new Iris[0]);
    }

    public static Iris getDefaultValue(CapturingMode capturingMode) {
        Iris[] options = getOptions(capturingMode);
        if (options.length > 0) {
            return options[0];
        }
        return F_2_0;
    }
}
