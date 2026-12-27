package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.CameraCapabilityList;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public enum VideoStabilizer implements UserSettingBooleanValue {
    ON(-1, -1, "on"),
    OFF(-1, -1, "off");

    public static final String TAG = "VideoStabilizer";
    private static final int TEXT_ID_SS = -1;
    private static final int TEXT_ID_VS = -1;
    private final int mIconId;
    private final int mTextId;
    private final String mValue;

    public static int getParameterKeyTitleText() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    VideoStabilizer(int i, int i2, String str) {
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
        return UserSettingKey.VIDEO_STABILIZER;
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

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingBooleanValue
    public boolean getBooleanValue() {
        return this == ON;
    }

    public static VideoStabilizer[] getOptions(CapturingMode capturingMode) {
        return getVideoStabilizerOptions(capturingMode);
    }

    public static VideoStabilizer[] getVideoStabilizerOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            CameraCapabilityList cameraCapability = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode));
            if (cameraCapability.VIDEO_STABILIZATION_MODE.get().contains(CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE) || cameraCapability.VIDEO_STABILIZATION_MODE.get().contains("on") || cameraCapability.OPTICAL_STABILIZATION.get().contains("on")) {
                arrayList.add(ON);
            }
            arrayList.add(OFF);
        } else {
            arrayList.add(OFF);
        }
        return (VideoStabilizer[]) arrayList.toArray(new VideoStabilizer[0]);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public static VideoStabilizer getDefaultValue(CapturingMode capturingMode, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        if (PlatformCapability.isPrepared() && isStabilizerSupported(capturingMode, videoSize, videoHdr, i, mfHdrMode)) {
            return ON;
        }
        return OFF;
    }

    public static boolean isStabilizerSupported(CapturingMode capturingMode, VideoSize videoSize, VideoHdr videoHdr, int i, MfHdrMode mfHdrMode) {
        if (!PlatformCapability.isMultiFrameHdrModeSupported(CameraInfoUtil.getCameraId(capturingMode), videoSize, i, CameraInfoUtil.isHybridZoomSupported(capturingMode).booleanValue())) {
            mfHdrMode = MfHdrMode.OFF;
        }
        return PlatformCapability.isOpticalStabilizationSupported(CameraInfoUtil.getCameraId(capturingMode)) || PlatformCapability.isVideoStabilizerSupported(CameraInfoUtil.getCameraId(capturingMode), videoSize, videoHdr, i, mfHdrMode);
    }
}
