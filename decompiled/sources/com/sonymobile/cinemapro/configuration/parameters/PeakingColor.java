package com.sonymobile.cinemapro.configuration.parameters;

import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public enum PeakingColor implements UserSettingValue {
    WHITE(-1, C1007R.string.cinema_rec_1st_peaking_color_white_txt, CameraParameters.PEAKING_COLOR_WHITE),
    RED(-1, C1007R.string.cinema_rec_1st_peaking_color_red_txt, CameraParameters.PEAKING_COLOR_RED),
    YELLOW(-1, C1007R.string.cinema_rec_1st_peaking_color_yellow_txt, CameraParameters.PEAKING_COLOR_YELLOW),
    BLUE(-1, C1007R.string.cinema_rec_1st_peaking_color_blue_txt, CameraParameters.PEAKING_COLOR_BLUE);

    private final int mIconId;
    private final int mTextId;
    private final String mValue;

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    PeakingColor(int i, int i2, String str) {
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
        return UserSettingKey.PEAKING_COLOR;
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
        return this.mValue;
    }

    public static PeakingColor[] getOptions(CapturingMode capturingMode) {
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            List<String> peakingColors = PlatformCapability.getPeakingColors(CameraInfoUtil.getCameraId(capturingMode));
            for (PeakingColor peakingColor : values()) {
                if (peakingColors.contains(peakingColor.getValue())) {
                    arrayList.add(peakingColor);
                }
            }
        }
        return (PeakingColor[]) arrayList.toArray(new PeakingColor[0]);
    }

    public static PeakingColor getDefaultValue() {
        return WHITE;
    }
}
