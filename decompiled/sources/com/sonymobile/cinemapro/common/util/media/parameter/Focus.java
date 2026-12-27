package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum Focus {
    AF(C1008R.string.cine_common_value_focus_auto_txt),
    MF(C1008R.string.cine_common_value_focus_manual_txt),
    DEFAULT(C1008R.string.cine_common_value_focus_manual_txt);

    private static final Map<String, Focus> DICTIONARY = new HashMap();
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mStringResourceId;

    static {
        for (Focus focus : values()) {
            DICTIONARY.put(focus.toString(), focus);
        }
    }

    Focus(int i) {
        this.mStringResourceId = i;
    }

    public static int getStringResId(String str) {
        Map<String, Focus> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Focus) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }
}
