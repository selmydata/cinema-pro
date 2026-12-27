package com.sonyericsson.album.video.metadata.common;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class StreamData implements Parcelable {
    public static final Parcelable.Creator<StreamData> CREATOR = new Parcelable.Creator<StreamData>() { // from class: com.sonyericsson.album.video.metadata.common.StreamData.1
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public StreamData[] newArray(int i) {
            return new StreamData[i];
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public StreamData createFromParcel(Parcel parcel) {
            return new StreamData(parcel);
        }
    };
    private final int mIndex;
    private final boolean mIsEnabled;
    private final String mLanguage;

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public StreamData(String str, boolean z, int i) {
        if (str == null) {
            throw new IllegalArgumentException("lang should not be null!");
        }
        this.mLanguage = str;
        this.mIsEnabled = z;
        this.mIndex = i;
    }

    private StreamData(Parcel parcel) {
        this.mLanguage = parcel.readString();
        boolean[] zArr = new boolean[1];
        parcel.readBooleanArray(zArr);
        this.mIsEnabled = zArr[0];
        this.mIndex = parcel.readInt();
    }

    public final String getLanguage() {
        return this.mLanguage;
    }

    public final boolean isEnabled() {
        return this.mIsEnabled;
    }

    public final int getIndex() {
        return this.mIndex;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.mLanguage);
        parcel.writeBooleanArray(new boolean[]{this.mIsEnabled});
        parcel.writeInt(this.mIndex);
    }
}
