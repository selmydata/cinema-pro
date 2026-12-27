package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum Stabilizer {
    ON(C1008R.string.cine_common_value_stabilizer_on_txt),
    OFF(C1008R.string.cine_common_value_stabilizer_off_txt);

    private static final Map<String, Stabilizer> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mStringResourceId;

    static {
        for (Stabilizer stabilizer : values()) {
            DICTIONARY.put(stabilizer.toString(), stabilizer);
        }
    }

    Stabilizer(int i) {
        this.mStringResourceId = i;
    }

    public static int getStringResId(String str) {
        Map<String, Stabilizer> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Stabilizer) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }
}
