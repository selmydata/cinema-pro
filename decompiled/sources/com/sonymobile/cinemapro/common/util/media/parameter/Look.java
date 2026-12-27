package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum Look {
    LOOK_01(C1008R.string.cine_common_value_look_1_short_txt, C1008R.string.cine_common_value_look_1_txt),
    LOOK_02(C1008R.string.cine_common_value_look_2_short_txt, C1008R.string.cine_common_value_look_2_txt),
    LOOK_03(C1008R.string.cine_common_value_look_3_short_txt, C1008R.string.cine_common_value_look_3_txt),
    LOOK_04(C1008R.string.cine_common_value_look_4_short_txt, C1008R.string.cine_common_value_look_4_txt),
    LOOK_05(C1008R.string.cine_common_value_look_5_short_txt, C1008R.string.cine_common_value_look_5_txt),
    LOOK_06(C1008R.string.cine_common_value_look_6_short_txt, C1008R.string.cine_common_value_look_6_txt),
    LOOK_07(C1008R.string.cine_common_value_look_7_short_txt, C1008R.string.cine_common_value_look_7_txt),
    LOOK_08(C1008R.string.cine_common_value_look_8_short_txt, C1008R.string.cine_common_value_look_8_txt),
    OFF(C1008R.string.cine_common_value_look_off_txt, C1008R.string.cine_common_value_look_off_txt);

    private static final Map<String, Look> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mShortStringResourceId;
    private final int mStringResourceId;

    static {
        for (Look look : values()) {
            DICTIONARY.put(look.toString(), look);
        }
    }

    Look(int i, int i2) {
        this.mShortStringResourceId = i;
        this.mStringResourceId = i2;
    }

    public static int getShortStringResId(String str) {
        Map<String, Look> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Look) Objects.requireNonNull(map.get(str))).mShortStringResourceId;
        }
        return -1;
    }

    public static int getStringResId(String str) {
        Map<String, Look> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Look) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }
}
