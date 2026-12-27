package com.sonymobile.cinemapro.configuration.parameters;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.annotations.Expose;
import com.google.gson.annotations.SerializedName;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class WbExtensionData extends ExtensionData {
    public static final Parcelable.Creator<WbExtensionData> CREATOR = new Parcelable.Creator<WbExtensionData>() { // from class: com.sonymobile.cinemapro.configuration.parameters.WbExtensionData.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WbExtensionData createFromParcel(Parcel parcel) {
            return new WbExtensionData(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WbExtensionData[] newArray(int i) {
            return new WbExtensionData[i];
        }
    };

    @SerializedName("AbGmValue")
    @Expose
    private HashMap<String, String> mAbGmValue;

    @SerializedName("CustomGm")
    @Expose
    private HashMap<String, Float> mCustomGm;

    @SerializedName("CustomRatio")
    @Expose
    private HashMap<String, int[]> mCustomRatio;

    @SerializedName("Temperature")
    @Expose
    private HashMap<String, Float> mTemperature;

    WbExtensionData(HashMap<String, int[]> map, HashMap<String, String> map2, HashMap<String, Float> map3, HashMap<String, Float> map4) {
        this.mCustomRatio = map;
        this.mAbGmValue = map2;
        this.mTemperature = map3;
        this.mCustomGm = map4;
    }

    public WbExtensionData(OldWbExtensionData oldWbExtensionData) {
        HashMap<String, int[]> map = new HashMap<>();
        this.mCustomRatio = map;
        map.put(WhiteBalance.CUSTOM.getValue(), oldWbExtensionData.getCustomRatio());
        this.mAbGmValue = new HashMap<>(oldWbExtensionData.getAbGmValue());
        this.mTemperature = new HashMap<>();
        this.mCustomGm = new HashMap<>();
    }

    private WbExtensionData(Parcel parcel) {
        ClassLoader classLoader = HashMap.class.getClassLoader();
        this.mCustomRatio = parcel.readHashMap(classLoader, String.class, int[].class);
        this.mAbGmValue = parcel.readHashMap(classLoader, String.class, String.class);
        this.mTemperature = parcel.readHashMap(classLoader, String.class, Float.class);
        this.mCustomGm = parcel.readHashMap(classLoader, String.class, Float.class);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeMap(this.mCustomRatio);
        parcel.writeMap(this.mAbGmValue);
        parcel.writeMap(this.mTemperature);
        parcel.writeMap(this.mCustomGm);
    }

    public float[] getAbGmValue(String str) {
        String str2 = this.mAbGmValue.get(str);
        return new float[]{WhiteBalance.convertAbGmValuesToAbValue(str2), WhiteBalance.convertAbGmValuesToGmValue(str2)};
    }

    public void setAbGmValue(String str, float[] fArr) {
        this.mAbGmValue.put(str, Arrays.toString(fArr));
    }

    public int[] getCustomRatio(String str) {
        if (this.mCustomRatio.get(str) == null) {
            if (PlatformCapability.isWbTemperatureSupported(CameraInfoUtil.getCameraId(Lens.getDefaultValue().getCapturingMode()))) {
                this.mCustomRatio.put(str, WhiteBalance.INITIAL_TEMPERATURE_WB_RATIO);
            } else {
                this.mCustomRatio.put(str, WhiteBalance.INITIAL_WB_RATIO);
            }
        }
        return this.mCustomRatio.get(str);
    }

    public void setCustomRatio(String str, int[] iArr) {
        this.mCustomRatio.put(str, iArr);
    }

    public float getTemperature(String str) {
        if (this.mTemperature == null) {
            this.mTemperature = new HashMap<>();
        }
        Float f = this.mTemperature.get(str);
        if (f != null) {
            return f.floatValue();
        }
        return 5500.0f;
    }

    public void setTemperature(String str, float f) {
        if (this.mTemperature == null) {
            this.mTemperature = new HashMap<>();
        }
        this.mTemperature.put(str, Float.valueOf(f));
    }

    public float getCustomGm(String str) {
        if (this.mCustomGm == null) {
            this.mCustomGm = new HashMap<>();
        }
        Float f = this.mCustomGm.get(str);
        if (f != null) {
            return f.floatValue();
        }
        return 0.0f;
    }

    public void setCustomGm(String str, float f) {
        if (this.mCustomGm == null) {
            this.mCustomGm = new HashMap<>();
        }
        this.mCustomGm.put(str, Float.valueOf(f));
    }
}
