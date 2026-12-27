package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum Resolution {
    _3840_2160(C1008R.string.cine_common_value_1st_value_resolution_4k_txt),
    _3840_1644(C1008R.string.cine_common_value_2nd_value_resolution_4k_txt),
    _2520_1080(C1008R.string.cine_common_value_2nd_value_resolution_2k_txt),
    _1920_1080(C1008R.string.cine_common_value_resolution_full_hd_txt),
    UHD(C1008R.string.cine_common_value_2nd_value_resolution_4k_txt),
    QUHD(C1008R.string.cine_common_value_2nd_value_resolution_2k_txt);

    private static final Map<String, Resolution> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mStringResourceId;

    static {
        for (Resolution resolution : values()) {
            DICTIONARY.put(resolution.toString(), resolution);
        }
    }

    Resolution(int i) {
        this.mStringResourceId = i;
    }

    public static int getStringResId(String str) {
        Map<String, Resolution> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Resolution) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }
}
