package com.sonymobile.cinemapro.configuration.parameters;

import android.os.Parcel;
import android.os.Parcelable;
import com.google.gson.annotations.Expose;
import com.google.gson.annotations.SerializedName;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public class WbModeExtensionData extends ExtensionData {
    public static final Parcelable.Creator<WbModeExtensionData> CREATOR = new Parcelable.Creator<WbModeExtensionData>() { // from class: com.sonymobile.cinemapro.configuration.parameters.WbModeExtensionData.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WbModeExtensionData createFromParcel(Parcel parcel) {
            return new WbModeExtensionData(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public WbModeExtensionData[] newArray(int i) {
            return new WbModeExtensionData[i];
        }
    };

    @SerializedName("WbModeWhiteBalance")
    @Expose
    private HashMap<WbMode, WhiteBalance> mWbModeWhiteBalance;

    WbModeExtensionData(HashMap<WbMode, WhiteBalance> map) {
        this.mWbModeWhiteBalance = map;
    }

    private WbModeExtensionData(Parcel parcel) {
        this.mWbModeWhiteBalance = parcel.readHashMap(HashMap.class.getClassLoader(), WbMode.class, WhiteBalance.class);
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeMap(this.mWbModeWhiteBalance);
    }

    public WhiteBalance getWhiteBalance(WbMode wbMode) {
        return this.mWbModeWhiteBalance.get(wbMode);
    }

    public void setWhiteBalance(WbMode wbMode, WhiteBalance whiteBalance) {
        this.mWbModeWhiteBalance.put(wbMode, whiteBalance);
    }
}
