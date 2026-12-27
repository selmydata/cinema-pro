package com.sonymobile.cinemapro.status.eachcamera;

import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.status.EnumValue;

/* JADX INFO: loaded from: classes.dex */
public class VideoStabilizerStatus extends EnumValue<Value> implements EachCameraStatusValue {
    public static final String KEY = "video_stabilizer";
    public static final Value DEFAULT_VALUE = Value.OFF;
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public enum Value {
        ON("on"),
        OFF("off"),
        INTELLIGENT_ACTIVE(CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE);

        private final String mStringExpression;

        Value(String str) {
            this.mStringExpression = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.mStringExpression;
        }
    }

    public VideoStabilizerStatus(Value value) {
        super(value);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public String getKey() {
        return KEY;
    }

    public static VideoStabilizerStatus fromCameraParameter(String str) {
        if ("on".equals(str)) {
            return new VideoStabilizerStatus(Value.ON);
        }
        if (CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE.equals(str)) {
            return new VideoStabilizerStatus(Value.INTELLIGENT_ACTIVE);
        }
        return new VideoStabilizerStatus(Value.OFF);
    }

    @Override // com.sonymobile.cinemapro.status.CameraStatusValue
    public int minRequiredVersion() {
        return REQUIRED_PROVIDER_VERSION;
    }
}
