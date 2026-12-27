package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum WhiteBalance {
    INCANDESCENT(C1008R.string.cine_common_value_wb_tungsten_txt, C1008R.string.cine_common_value_wb_tungsten_txt),
    FLUORESCENT(C1008R.string.cine_common_value_wb_fluorescent_txt, C1008R.string.cine_common_value_wb_fluorescent_txt),
    DAYLIGHT(C1008R.string.cine_common_value_wb_daylight_txt, C1008R.string.cine_common_value_wb_daylight_txt),
    CLOUDY_DAYLIGHT(C1008R.string.cine_common_value_wb_cloudy_txt, C1008R.string.cine_common_value_wb_cloudy_txt),
    SHADE(C1008R.string.cine_common_value_wb_shade_txt, C1008R.string.cine_common_value_wb_shade_txt),
    AUTO(C1008R.string.cine_common_value_wb_auto_txt, C1008R.string.cine_common_value_wb_auto_txt),
    CUSTOM(C1008R.string.cine_common_value_wb_custom1_txt, C1008R.string.cine_common_value_wb_custom1_txt),
    CUSTOM2(C1008R.string.cine_common_value_wb_custom2_txt, C1008R.string.cine_common_value_wb_custom2_txt),
    CUSTOM3(C1008R.string.cine_common_value_wb_custom3_txt, C1008R.string.cine_common_value_wb_custom3_txt),
    TEMPERATURE1(C1008R.string.cine_common_value_wb_temperature1_txt, C1008R.string.cine_common_value_wb_accessibility_temperature_1_txt),
    TEMPERATURE2(C1008R.string.cine_common_value_wb_temperature2_txt, C1008R.string.cine_common_value_wb_accessibility_temperature_2_txt),
    TEMPERATURE3(C1008R.string.cine_common_value_wb_temperature3_txt, C1008R.string.cine_common_value_wb_accessibility_temperature_3_txt);

    private static final Map<String, WhiteBalance> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mDescriptionResourceId;
    private final int mStringResourceId;

    static {
        for (WhiteBalance whiteBalance : values()) {
            DICTIONARY.put(whiteBalance.toString(), whiteBalance);
        }
    }

    WhiteBalance(int i, int i2) {
        this.mStringResourceId = i;
        this.mDescriptionResourceId = i2;
    }

    public static int getStringResId(String str) {
        Map<String, WhiteBalance> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((WhiteBalance) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }

    public static int getDescriptionResId(String str) {
        Map<String, WhiteBalance> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((WhiteBalance) Objects.requireNonNull(map.get(str))).mDescriptionResourceId;
        }
        return -1;
    }
}
