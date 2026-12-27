package com.sonymobile.cinemapro.common.util.media.parameter;

import com.sonymobile.cinemapro.common.C1008R;
import java.util.HashMap;
import java.util.Map;
import java.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public enum ProjectFps {
    FPS_24(C1008R.string.cine_common_value_project_fps_23_98_txt, 24),
    FPS_25(C1008R.string.cine_common_value_project_fps_25_txt, 25),
    FPS_30(C1008R.string.cine_common_value_project_fps_29_97_txt, 30),
    FPS_60(C1008R.string.cine_common_value_project_fps_59_94_txt, 60),
    FPS_119_88(C1008R.string.cine_common_value_project_fps_119_88_txt, 120);

    private static final Map<String, ProjectFps> DICTIONARY = new HashMap();
    public static final int INVALID_INT_VALUE = -1;
    public static final int INVALID_RESOURCE_ID = -1;
    private final int mIntValue;
    private final int mStringResourceId;

    static {
        for (ProjectFps projectFps : values()) {
            DICTIONARY.put(projectFps.toString(), projectFps);
        }
    }

    ProjectFps(int i, int i2) {
        this.mStringResourceId = i;
        this.mIntValue = i2;
    }

    public static int getStringResId(String str) {
        Map<String, ProjectFps> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((ProjectFps) Objects.requireNonNull(map.get(str))).mStringResourceId;
        }
        return -1;
    }

    public static int getIntValue(String str) {
        Map<String, ProjectFps> map = DICTIONARY;
        if (map.containsKey(str)) {
            return ((ProjectFps) Objects.requireNonNull(map.get(str))).mIntValue;
        }
        return -1;
    }
}
