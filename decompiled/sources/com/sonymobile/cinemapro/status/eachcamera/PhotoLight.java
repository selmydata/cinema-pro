package com.sonymobile.cinemapro.status.eachcamera;

import com.sonymobile.cinemapro.status.EachCameraStatusValue;
import com.sonymobile.cinemapro.status.EnumValue;

/* JADX INFO: loaded from: classes.dex */
public class PhotoLight extends EnumValue<Value> implements EachCameraStatusValue {
    public static final String KEY = "photo_light";
    public static final Value DEFAULT_VALUE = Value.OFF;
    private static int REQUIRED_PROVIDER_VERSION = 14;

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

    public PhotoLight(Value value) {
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
