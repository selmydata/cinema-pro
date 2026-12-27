package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum CapturingMode implements UserSettingValue {
    LENS_MODE_1(-1, -1, 2),
    LENS_MODE_2(-1, -1, 2),
    LENS_MODE_3(-1, -1, 2),
    LENS_MODE_4(-1, -1, 2);

    public static final String TAG = "CapturingMode";
    private static final int sParameterTextId = -1;
    private final int mIconId;
    private final int mTextId;
    private final int mType;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    CapturingMode(int i, int i2, int i3) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mType = i3;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.CAPTURING_MODE;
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

    public int getType() {
        return this.mType;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public static List<CapturingMode> getValidOptions() {
        ArrayList arrayList = new ArrayList();
        CapturingMode capturingMode = LENS_MODE_1;
        if (PlatformCapability.isCameraIdSupported(CameraInfoUtil.getCameraId(capturingMode))) {
            arrayList.add(capturingMode);
        }
        CapturingMode capturingMode2 = LENS_MODE_2;
        if (PlatformCapability.isCameraIdSupported(CameraInfoUtil.getCameraId(capturingMode2))) {
            arrayList.add(capturingMode2);
        }
        CapturingMode capturingMode3 = LENS_MODE_3;
        if (PlatformCapability.isCameraIdSupported(CameraInfoUtil.getCameraId(capturingMode3))) {
            arrayList.add(capturingMode3);
        }
        CapturingMode capturingMode4 = LENS_MODE_4;
        if (PlatformCapability.isCameraIdSupported(CameraInfoUtil.getCameraId(capturingMode4))) {
            arrayList.add(capturingMode4);
        }
        return arrayList;
    }

    public boolean isVideo() {
        return this.mType == 2;
    }
}
