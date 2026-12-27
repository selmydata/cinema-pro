package com.sonymobile.cinemapro.configuration.parameters;

import android.text.TextUtils;
import androidx.collection.ArraySet;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public enum Fps implements UserSettingValue {
    FPS_24(-1, -1, 24, true),
    FPS_25(-1, -1, 25, false),
    FPS_30(-1, -1, 30, true),
    FPS_60(-1, -1, 60, true),
    FPS_119_88(-1, -1, 120, true);

    public static final String TAG = "Fps";
    private final int mFpsIntValue;
    private final int mIconId;
    private final boolean mIsDropFrame;
    private final int mTextId;

    Fps(int i, int i2, int i3, boolean z) {
        this.mIconId = i;
        this.mTextId = i2;
        this.mFpsIntValue = i3;
        this.mIsDropFrame = z;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.FPS;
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
        return String.valueOf(this.mFpsIntValue);
    }

    public int getFpsIntValue() {
        return this.mFpsIntValue;
    }

    public float getFpsValue() {
        return FpsUtil.INSTANCE.getConvertedFpsValue(this.mFpsIntValue, this.mIsDropFrame);
    }

    public static Fps valueOf(CapturingMode capturingMode, String str) {
        if (TextUtils.isEmpty(str)) {
            if (CamLog.DEBUG) {
                CamLog.m77d("value is empty.");
            }
            return null;
        }
        try {
            for (Fps fps : getOptions(VideoSize.getOptions(capturingMode))) {
                if (fps == valueOf(str)) {
                    return fps;
                }
            }
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("Argument value does not exist in enum. value = [ " + str + " ]");
        }
        return null;
    }

    public static Fps[] getOptions(VideoSize videoSize) {
        return getOptions(new VideoSize[]{videoSize});
    }

    public static Fps[] getOptions(VideoSize[] videoSizeArr) {
        if (!PlatformCapability.isPrepared()) {
            return new Fps[]{getDefaultValue()};
        }
        return getOptions(PlatformCapability.getAvailableCameraIdsMap().keySet(), videoSizeArr);
    }

    public static Fps getMaxSupportedFps(CameraInfo.CameraId cameraId, VideoSize videoSize) {
        if (!PlatformCapability.isPrepared()) {
            return getDefaultValue();
        }
        Fps defaultValue = getDefaultValue();
        ArraySet arraySet = new ArraySet();
        arraySet.add(cameraId);
        Fps[] options = getOptions(arraySet, new VideoSize[]{videoSize});
        for (Fps fps : options) {
            if (defaultValue.getFpsIntValue() < fps.getFpsIntValue()) {
                defaultValue = fps;
            }
        }
        return defaultValue;
    }

    public static Fps getDefaultValue() {
        return FPS_24;
    }

    private static Fps[] getOptions(Set<CameraInfo.CameraId> set, VideoSize[] videoSizeArr) {
        boolean zIsFrameDurationSupported;
        ArrayList arrayList = new ArrayList();
        for (Fps fps : values()) {
            for (CameraInfo.CameraId cameraId : set) {
                if (FpsUtil.INSTANCE.isHighSpeedFps(fps.getFpsIntValue())) {
                    zIsFrameDurationSupported = PlatformCapability.isHighSpeedVideoSupported(videoSizeArr);
                } else {
                    zIsFrameDurationSupported = PlatformCapability.isFrameDurationSupported(cameraId, fps.getFpsIntValue(), videoSizeArr);
                }
                if (zIsFrameDurationSupported) {
                    arrayList.add(fps);
                    break;
                }
            }
        }
        return (Fps[]) arrayList.toArray(new Fps[0]);
    }
}
