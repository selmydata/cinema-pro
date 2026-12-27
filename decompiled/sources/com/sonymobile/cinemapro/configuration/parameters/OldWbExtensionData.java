package com.sonymobile.cinemapro.configuration.parameters;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.annotations.Expose;
import com.google.gson.annotations.SerializedName;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class OldWbExtensionData extends ExtensionData {
    public static final Parcelable.Creator<OldWbExtensionData> CREATOR = new Parcelable.Creator<OldWbExtensionData>() { // from class: com.sonymobile.cinemapro.configuration.parameters.OldWbExtensionData.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public OldWbExtensionData createFromParcel(Parcel parcel) {
            return new OldWbExtensionData(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public OldWbExtensionData[] newArray(int i) {
            return new OldWbExtensionData[i];
        }
    };

    @SerializedName("AbGmValue")
    @Expose
    private HashMap<String, String> mAbGmValue;

    @SerializedName("CustomRatio")
    @Expose
    private int[] mCustomRatio;

    OldWbExtensionData(int[] iArr, HashMap<String, String> map) {
        this.mCustomRatio = iArr;
        this.mAbGmValue = map;
    }

    private OldWbExtensionData(Parcel parcel) {
        this.mCustomRatio = parcel.createIntArray();
        this.mAbGmValue = parcel.readHashMap(HashMap.class.getClassLoader(), String.class, String.class);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeIntArray(this.mCustomRatio);
        parcel.writeMap(this.mAbGmValue);
    }

    public int[] getCustomRatio() {
        return this.mCustomRatio;
    }

    public HashMap<String, String> getAbGmValue() {
        return this.mAbGmValue;
    }
}
