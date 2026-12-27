package com.sonymobile.cinemapro.util.capability;

import android.content.SharedPreferences;
import com.sonymobile.cinemapro.device.CameraInfo;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CameraIdMapCapabilityItem extends CapabilityItem<Map<CameraInfo.CameraId, String>> {
    CameraIdMapCapabilityItem(String str, Map<CameraInfo.CameraId, String> map) {
        super(str, map);
    }

    CameraIdMapCapabilityItem(String str, SharedPreferences sharedPreferences) {
        super(str, sharedPreferences);
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public Map<CameraInfo.CameraId, String> read(SharedPreferences sharedPreferences, String str) {
        HashMap map = new HashMap();
        for (CameraInfo.CameraId cameraId : CameraInfo.CameraId.values()) {
            if (sharedPreferences.contains(str.concat(cameraId.name()))) {
                map.put(cameraId, sharedPreferences.getString(str.concat(cameraId.name()), ""));
            }
        }
        return map;
    }

    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public void write(SharedPreferences.Editor editor) {
        for (Map.Entry<CameraInfo.CameraId, String> entry : get().entrySet()) {
            if (!entry.getKey().name().equals("")) {
                editor.putString(getName().concat(entry.getKey().name()), entry.getValue());
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // com.sonymobile.cinemapro.util.capability.CapabilityItem
    public Map<CameraInfo.CameraId, String> getDefaultValue() {
        return Collections.emptyMap();
    }
}
