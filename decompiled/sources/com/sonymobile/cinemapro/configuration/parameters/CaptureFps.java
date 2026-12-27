package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public enum CaptureFps implements UserSettingValue {
    CAPTURE_FPS_24(-1, -1, 24, true),
    CAPTURE_FPS_25(-1, -1, 25, false),
    CAPTURE_FPS_30(-1, -1, 30, true),
    CAPTURE_FPS_60(-1, -1, 60, true),
    CAPTURE_FPS_119_88(-1, -1, 120, true),
    CAPTURE_FPS_120(-1, -1, 120, false);

    public static final String TAG = "CaptureFps";
    private final int mCaptureFpsIntValue;
    private final int mIconId;
    private final boolean mIsDropFrame;
    private final int mTextId;

    CaptureFps(int i, int i2, int i3, boolean z) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mCaptureFpsIntValue = i3;
        this.mIsDropFrame = z;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.CAPTURE_FPS;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return getKey().getTitleTextId();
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
        return String.valueOf(this.mCaptureFpsIntValue);
    }

    public int getCaptureFpsIntValue() {
        return this.mCaptureFpsIntValue;
    }

    public float getFpsValue() {
        return FpsUtil.INSTANCE.getConvertedFpsValue(this.mCaptureFpsIntValue, this.mIsDropFrame);
    }

    public static CaptureFps[] getOptions(VideoSize videoSize, Fps fps) {
        return getOptions(new VideoSize[]{videoSize}, fps);
    }

    public static CaptureFps[] getOptions(VideoSize[] videoSizeArr, Fps fps) {
        ArrayList arrayList = new ArrayList();
        if (!PlatformCapability.isPrepared()) {
            for (CaptureFps captureFps : values()) {
                if (fps.getFpsIntValue() == captureFps.getCaptureFpsIntValue()) {
                    arrayList.add(captureFps);
                    break;
                }
            }
            return (CaptureFps[]) arrayList.toArray(new CaptureFps[0]);
        }
        Set<CameraInfo.CameraId> setKeySet = PlatformCapability.getAvailableCameraIdsMap().keySet();
        CaptureFps captureFps2 = null;
        for (CaptureFps captureFps3 : values()) {
            boolean zIsHighSpeedFpsSupported = false;
            for (CameraInfo.CameraId cameraId : setKeySet) {
                if (FpsUtil.INSTANCE.isHighSpeedFps(captureFps3.getCaptureFpsIntValue())) {
                    if (captureFps3.getCaptureFpsIntValue() != fps.getFpsIntValue()) {
                        if (PlatformCapability.isHighSpeedFrameDurationSupported(cameraId, captureFps3.getFpsValue(), videoSizeArr) && PlatformCapability.isHighSpeedFpsSupported(cameraId, captureFps3.getCaptureFpsIntValue(), videoSizeArr) && (captureFps2 == null || captureFps3.getFpsValue() > captureFps2.getFpsValue())) {
                            captureFps2 = captureFps3;
                        }
                    } else if (captureFps3.getFpsValue() == fps.getFpsValue()) {
                        zIsHighSpeedFpsSupported = PlatformCapability.isHighSpeedFpsSupported(cameraId, captureFps3.getCaptureFpsIntValue(), videoSizeArr);
                    }
                } else if (captureFps3.getCaptureFpsIntValue() == fps.getFpsIntValue()) {
                    zIsHighSpeedFpsSupported = PlatformCapability.isFrameDurationSupported(cameraId, fps.getFpsIntValue(), videoSizeArr);
                } else {
                    continue;
                }
                if (zIsHighSpeedFpsSupported) {
                    arrayList.add(captureFps3);
                    break;
                }
            }
        }
        if (captureFps2 != null) {
            arrayList.add(captureFps2);
        }
        return (CaptureFps[]) arrayList.toArray(new CaptureFps[0]);
    }

    public static CaptureFps getDefaultValue() {
        return CAPTURE_FPS_24;
    }
}
