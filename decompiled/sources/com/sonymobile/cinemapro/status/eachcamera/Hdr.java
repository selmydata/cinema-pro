package com.sonymobile.cinemapro.status.eachcamera;

import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.status.EnumValue;

/* JADX INFO: loaded from: classes.dex */
public class Hdr extends EnumValue<Value> implements EachCameraStatusValue {
    public static final String KEY = "hdr";
    public static final Value DEFAULT_VALUE = Value.OFF;
    private static int REQUIRED_PROVIDER_VERSION = 14;

    public static Value fromCameraParameter(VideoHdr videoHdr) {
        if (videoHdr == VideoHdr.HDR_ON) {
            return Value.ON;
        }
        return Value.OFF;
    }

    public Hdr(Value value) {
        super(value);
    }

    public enum Value {
        ON("on"),
        OFF("off");

        private final String mStringExpression;

        Value(String str) {
            this.mStringExpression = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.mStringExpression;
        }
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
