package com.sonymobile.cinemapro.device;

import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class CameraInfo {
    private String mDeviceId;
    private String mSensorName;

    public enum CameraId {
        PHYSICAL_1,
        PHYSICAL_2,
        PHYSICAL_3,
        EXTERNAL;

        public String getCameraDeviceId() {
            return PlatformCapability.getAvailableCameraIdsMap().get(this);
        }
    }

    public CameraInfo() {
    }

    public CameraInfo(String str, String str2) {
        this.mSensorName = str;
        this.mDeviceId = str2;
    }

    public String getSensorName() {
        return this.mSensorName;
    }

    public String getDeviceId() {
        return this.mDeviceId;
    }
}
