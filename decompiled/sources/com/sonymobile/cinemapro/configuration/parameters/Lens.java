package com.sonymobile.cinemapro.configuration.parameters;

import android.content.Context;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.FpsUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum Lens implements UserSettingValue {
    LENS_1(CapturingMode.LENS_MODE_1),
    LENS_2(CapturingMode.LENS_MODE_2),
    LENS_3(CapturingMode.LENS_MODE_3),
    LENS_4(CapturingMode.LENS_MODE_4);

    public static final String TAG = "Lens";
    private final CapturingMode mCapturingMode;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return -1;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return null;
    }

    Lens(CapturingMode capturingMode) {
        this.mCapturingMode = capturingMode;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.LENS;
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
    public int getTextId() {
        if (isApertureSettingSupported()) {
            return CameraInfoUtil.getFocalLengthResId(this.mCapturingMode).intValue();
        }
        return CameraInfoUtil.getLensResId(this.mCapturingMode).intValue();
    }

    public CapturingMode getCapturingMode() {
        return this.mCapturingMode;
    }

    public int getFocalLengthResId() {
        return CameraInfoUtil.getFocalLengthResId(this.mCapturingMode).intValue();
    }

    public String getFocalLengthContentDescription(Context context) {
        if (PlatformCapability.isOpticalZoomSupported(CameraInfoUtil.getCameraId(this.mCapturingMode))) {
            return context.getString(C1007R.string.cinema_rec_accessibility_lens_txt, CameraInfoUtil.getMinFocalLength(this.mCapturingMode).toString(), CameraInfoUtil.getMaxFocalLength(this.mCapturingMode).toString());
        }
        return context.getString(CameraInfoUtil.getFocalLengthResId(this.mCapturingMode).intValue());
    }

    public static Lens[] getOptions() {
        ArrayList arrayList = new ArrayList();
        for (Lens lens : values()) {
            if (CameraInfoUtil.isCapturingModeSupported(lens.mCapturingMode)) {
                arrayList.add(lens);
            }
        }
        return sort(arrayList);
    }

    public static Lens getDefaultValue() {
        return LENS_1;
    }

    public static Lens[] getFpsSupportedOptions(int i, VideoSize[] videoSizeArr) {
        boolean zIsFrameDurationSupported;
        ArrayList arrayList = new ArrayList();
        for (Lens lens : getOptions()) {
            if (!CameraInfoUtil.isHybridZoomSupported(lens.getCapturingMode()).booleanValue() || FpsUtil.INSTANCE.getFrameDuration(i) >= PlatformCapability.getHybridZoomMinFrameDuration(CameraInfoUtil.getCameraId(lens.getCapturingMode()))) {
                if (FpsUtil.INSTANCE.isHighSpeedFps(i)) {
                    zIsFrameDurationSupported = PlatformCapability.isHighSpeedFpsSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()), i, videoSizeArr);
                } else {
                    zIsFrameDurationSupported = PlatformCapability.isFrameDurationSupported(CameraInfoUtil.getCameraId(lens.getCapturingMode()), i, videoSizeArr);
                }
                if (zIsFrameDurationSupported) {
                    arrayList.add(lens);
                }
            }
        }
        return (Lens[]) arrayList.toArray(new Lens[0]);
    }

    private static Lens[] sort(List<Lens> list) {
        Collections.sort(list, new Comparator<Lens>() { // from class: com.sonymobile.cinemapro.configuration.parameters.Lens.1
            @Override // java.util.Comparator
            public int compare(Lens lens, Lens lens2) {
                return CameraInfoUtil.getPriorityNum(lens.mCapturingMode).intValue() - CameraInfoUtil.getPriorityNum(lens2.mCapturingMode).intValue();
            }
        });
        return (Lens[]) list.toArray(new Lens[0]);
    }

    public static boolean isApertureSettingSupported() {
        List<Float> supportedApertures;
        for (CapturingMode capturingMode : CapturingMode.values()) {
            if (CameraInfoUtil.isCapturingModeSupported(capturingMode) && (supportedApertures = PlatformCapability.getSupportedApertures(CameraInfoUtil.getCameraId(capturingMode))) != null && supportedApertures.size() > 1) {
                return true;
            }
        }
        return false;
    }
}
