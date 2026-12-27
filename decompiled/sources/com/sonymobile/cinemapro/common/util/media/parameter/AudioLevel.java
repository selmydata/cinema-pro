package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum AudioLevel {
    LEVEL_0(C1008R.string.cine_common_value_audio_level_0_txt),
    LEVEL_1(C1008R.string.cine_common_value_audio_level_1_txt),
    LEVEL_2(C1008R.string.cine_common_value_audio_level_2_txt),
    LEVEL_3(C1008R.string.cine_common_value_audio_level_3_txt),
    LEVEL_4(C1008R.string.cine_common_value_audio_level_4_txt),
    LEVEL_5(C1008R.string.cine_common_value_audio_level_5_txt),
    LEVEL_6(C1008R.string.cine_common_value_audio_level_6_txt),
    LEVEL_7(C1008R.string.cine_common_value_audio_level_7_txt),
    LEVEL_8(C1008R.string.cine_common_value_audio_level_8_txt),
    LEVEL_9(C1008R.string.cine_common_value_audio_level_9_txt),
    LEVEL_10(C1008R.string.cine_common_value_audio_level_10_txt);

    private static final Map<String, AudioLevel> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mStringResourceId;

    static {
        for (AudioLevel audioLevel : values()) {
            DICTIONARY.put(audioLevel.toString(), audioLevel);
        }
    }

    AudioLevel(int i) {
        this.mStringResourceId = i;
    }

    public static int getStringResId(String str) {
        Map<String, AudioLevel> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((AudioLevel) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }
}
