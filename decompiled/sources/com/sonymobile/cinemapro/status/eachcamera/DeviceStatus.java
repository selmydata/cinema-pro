package com.sonymobile.cinemapro.status.eachcamera;

import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.status.EnumValue;

/* JADX INFO: loaded from: classes.dex */
public class DeviceStatus extends EnumValue<Value> implements EachCameraStatusValue {
    public static final String KEY = "device_status";
    public static final Value DEFAULT_VALUE = Value.POWER_OFF;
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public enum Value {
        POWER_ON("power_on"),
        POWER_OFF("power_off"),
        VIDEO_PREVIEW("video_preview"),
        VIDEO_RECORDING("video_recording");

        private final String mStringExpression;

        Value(String str) {
            this.mStringExpression = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.mStringExpression;
        }
    }

    public DeviceStatus(Value value) {
        super(value);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getKey() {
        return KEY;
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public int minRequiredVersion() {
        return REQUIRED_PROVIDER_VERSION;
    }
}
