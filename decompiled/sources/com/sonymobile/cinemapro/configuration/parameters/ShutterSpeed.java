package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.CameraCapabilityList;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum ShutterSpeed implements UserSettingValue {
    AUTO(-1, -1, "auto", -1.0f),
    D360_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 360.0f),
    D300_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 300.0f),
    D225_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 225.0f),
    D180_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 180.0f),
    D172_8(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 172.8f),
    D150_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 150.0f),
    D144_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 144.0f),
    D112_5(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 112.5f),
    D90_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 90.0f),
    D72_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 72.0f),
    D56_3(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 56.3f),
    D45_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 45.0f),
    D36_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 36.0f),
    D28_1(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 28.1f),
    D22_5(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 22.5f),
    D18_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 18.0f),
    D14_1(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 14.1f),
    D11_2(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 11.2f),
    D9_0(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 9.0f),
    D7_2(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 7.2f),
    D5_6(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 5.6f),
    D4_5(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 4.5f),
    D3_6(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 3.6f),
    D2_8(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 2.8f),
    D2_3(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 2.3f),
    D1_8(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 1.8f),
    D1_4(-1, -1, CameraParameters.AE_MODE_SHUTTER_PRIO, 1.4f);

    public static final float INVALID_VALUE = -1.0f;
    private final String mAeMode;
    private final int mIconId;
    private final int mTextId;
    private final float mValue;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return 0;
    }

    ShutterSpeed(int i, int i2, String str, float f) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mAeMode = str;
        this.mValue = f;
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
        return UserSettingKey.SHUTTER_SPEED;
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
        return this.mAeMode;
    }

    public float getShutterSpeedValue() {
        return this.mValue;
    }

    public long getShutterSpeedInNanos(float f) {
        return (long) (((this.mValue * 1.0E9f) / 360.0f) / f);
    }

    public static ShutterSpeed[] getOptions(CapturingMode capturingMode, int i, VideoHdr videoHdr, MfHdrMode mfHdrMode, VideoSize videoSize) {
        long jLongValue;
        long jLongValue2;
        ArrayList arrayList = new ArrayList();
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode);
        if (PlatformCapability.isPrepared()) {
            CameraCapabilityList cameraCapability = PlatformCapability.getCameraCapability(cameraId);
            List<String> list = cameraCapability.f288AE.get();
            if (list.isEmpty()) {
                return (ShutterSpeed[]) arrayList.toArray(new ShutterSpeed[0]);
            }
            ShutterSpeed shutterSpeed = AUTO;
            if (list.contains(shutterSpeed.getValue())) {
                arrayList.add(shutterSpeed);
            }
            if (videoHdr.getBooleanValue()) {
                jLongValue = cameraCapability.MIN_HDR_SHUTTER_SPEED.get().longValue();
                jLongValue2 = cameraCapability.MAX_HDR_SHUTTER_SPEED.get().longValue();
            } else {
                jLongValue = cameraCapability.MIN_SHUTTER_SPEED.get().longValue();
                jLongValue2 = cameraCapability.MAX_SHUTTER_SPEED.get().longValue();
            }
            if (mfHdrMode.getBooleanValue() && PlatformCapability.isMultiFrameHdrModeSupported(cameraId, videoSize, i, CameraInfoUtil.isHybridZoomSupported(capturingMode).booleanValue())) {
                jLongValue2 = D180_0.getShutterSpeedInNanos(i);
            }
            for (ShutterSpeed shutterSpeed2 : values()) {
                float f = i;
                if (shutterSpeed2.getShutterSpeedInNanos(f) >= jLongValue && shutterSpeed2.getShutterSpeedInNanos(f) <= jLongValue2) {
                    arrayList.add(shutterSpeed2);
                }
            }
        } else {
            arrayList.add(D180_0);
        }
        return (ShutterSpeed[]) arrayList.toArray(new ShutterSpeed[0]);
    }

    public static ShutterSpeed adjustToSupportedValue(ShutterSpeed shutterSpeed, ShutterSpeed[] shutterSpeedArr) {
        ShutterSpeed shutterSpeed2 = AUTO;
        if ((shutterSpeed == shutterSpeed2 || shutterSpeedArr.length == 1) && shutterSpeedArr[0] == shutterSpeed2) {
            return shutterSpeed2;
        }
        char c = shutterSpeedArr[0] == shutterSpeed2 ? (char) 1 : (char) 0;
        if (shutterSpeed.getShutterSpeedValue() > shutterSpeedArr[c].getShutterSpeedValue()) {
            return shutterSpeedArr[c];
        }
        return shutterSpeed.getShutterSpeedValue() < shutterSpeedArr[shutterSpeedArr.length - 1].getShutterSpeedValue() ? shutterSpeedArr[shutterSpeedArr.length - 1] : shutterSpeed;
    }

    public static ShutterSpeed getDefaultValue() {
        return D180_0;
    }
}
