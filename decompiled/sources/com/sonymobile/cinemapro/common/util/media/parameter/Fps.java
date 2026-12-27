package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum Fps {
    CAPTURE_FPS_24(C1008R.string.cine_common_value_fps_23_98_txt, 24, true),
    CAPTURE_FPS_25(C1008R.string.cine_common_value_project_fps_25_txt, 25, false),
    CAPTURE_FPS_30(C1008R.string.cine_common_value_project_fps_29_97_txt, 30, true),
    CAPTURE_FPS_60(C1008R.string.cine_common_value_project_fps_59_94_txt, 60, true),
    CAPTURE_FPS_119_88(C1008R.string.cine_common_value_project_fps_119_88_txt, 120, true),
    CAPTURE_FPS_120(C1008R.string.cine_common_value_project_fps_120_txt, 120, false);

    private static final Map<String, Fps> DICTIONARY = new HashMap();
    public static final int INVALID_INT_VALUE = -1;
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mIntValue;
    private final boolean mIsDropFrame;
    private final int mStringResourceId;

    static {
        for (Fps fps : values()) {
            DICTIONARY.put(fps.toString(), fps);
        }
    }

    Fps(int i, int i2, boolean z) {
        this.mStringResourceId = i;
        this.mIntValue = i2;
        this.mIsDropFrame = z;
    }

    public static int getStringResId(String str) {
        Map<String, Fps> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Fps) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }

    public static int getIntValue(String str) {
        Map<String, Fps> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((Fps) Objects.requireNonNull(map.get(str))).mIntValue;
        }
        return -1;
    }

    public static boolean isDropFrame(String str) {
        Map<String, Fps> map = DICTIONARY;
        return map.containsKey(str) && ((Fps) Objects.requireNonNull(map.get(str))).mIsDropFrame;
    }

    public static float getFpsValue(String str) {
        int intValue = getIntValue(str);
        return isDropFrame(str) ? (intValue * 1000.0f) / 1001.0f : intValue;
    }
}
