package com.sonymobile.cinemapro.p005mr.fragment;

import android.os.Parcel;
import android.os.Parcelable;
import androidx.exifinterface.media.ExifInterface;
import com.sonymobile.cinemapro.p005mr.setting.SlotItem;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSettingItemBuilder.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\n\u0002\u0010\u0002\n\u0002\b\u0003\b\u0086\b\u0018\u0000  2\u00020\u0001:\u0001 B\u000f\b\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004B\u001f\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\b¢\u0006\u0002\u0010\nJ\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010\u0011\u001a\u00020\bHÆ\u0003J\t\u0010\u0012\u001a\u00020\bHÆ\u0003J)\u0010\u0013\u001a\u00020\u00002\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\bHÆ\u0001J\b\u0010\u0014\u001a\u00020\u0015H\u0016J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0019HÖ\u0003J\u0006\u0010\u001a\u001a\u00020\bJ\t\u0010\u001b\u001a\u00020\u0015HÖ\u0001J\t\u0010\u001c\u001a\u00020\bHÖ\u0001J\u0018\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u001f\u001a\u00020\u0015H\u0016R\u0011\u0010\t\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\f¨\u0006!"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "Landroid/os/Parcelable;", "parcel", "Landroid/os/Parcel;", "(Landroid/os/Parcel;)V", "slotItem", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "slotName", "", "savedTime", "(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;Ljava/lang/String;Ljava/lang/String;)V", "getSavedTime", "()Ljava/lang/String;", "getSlotItem", "()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "getSlotName", "component1", "component2", "component3", "copy", "describeContents", "", "equals", "", "other", "", "getTextForAccessibility", "hashCode", "toString", "writeToParcel", "", "flags", "CREATOR", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MemoryRecallSlotItem implements Parcelable {

    /* JADX INFO: renamed from: CREATOR, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private final String savedTime;
    private final SlotItem slotItem;
    private final String slotName;

    public static /* synthetic */ MemoryRecallSlotItem copy$default(MemoryRecallSlotItem memoryRecallSlotItem, SlotItem slotItem, String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            slotItem = memoryRecallSlotItem.slotItem;
        }
        if ((i & 2) != 0) {
            str = memoryRecallSlotItem.slotName;
        }
        if ((i & 4) != 0) {
            str2 = memoryRecallSlotItem.savedTime;
        }
        return memoryRecallSlotItem.copy(slotItem, str, str2);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final SlotItem getSlotItem() {
        return this.slotItem;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getSlotName() {
        return this.slotName;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getSavedTime() {
        return this.savedTime;
    }

    public final MemoryRecallSlotItem copy(SlotItem slotItem, String slotName, String savedTime) {
        Intrinsics.checkNotNullParameter(slotName, "slotName");
        Intrinsics.checkNotNullParameter(savedTime, "savedTime");
        return new MemoryRecallSlotItem(slotItem, slotName, savedTime);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MemoryRecallSlotItem)) {
            return false;
        }
        MemoryRecallSlotItem memoryRecallSlotItem = (MemoryRecallSlotItem) other;
        return this.slotItem == memoryRecallSlotItem.slotItem && Intrinsics.areEqual(this.slotName, memoryRecallSlotItem.slotName) && Intrinsics.areEqual(this.savedTime, memoryRecallSlotItem.savedTime);
    }

    public int hashCode() {
        SlotItem slotItem = this.slotItem;
        return ((((slotItem == null ? 0 : slotItem.hashCode()) * 31) + this.slotName.hashCode()) * 31) + this.savedTime.hashCode();
    }

    public String toString() {
        return "MemoryRecallSlotItem(slotItem=" + this.slotItem + ", slotName=" + this.slotName + ", savedTime=" + this.savedTime + ")";
    }

    public MemoryRecallSlotItem(SlotItem slotItem, String slotName, String savedTime) {
        Intrinsics.checkNotNullParameter(slotName, "slotName");
        Intrinsics.checkNotNullParameter(savedTime, "savedTime");
        this.slotItem = slotItem;
        this.slotName = slotName;
        this.savedTime = savedTime;
    }

    public final SlotItem getSlotItem() {
        return this.slotItem;
    }

    public final String getSlotName() {
        return this.slotName;
    }

    public final String getSavedTime() {
        return this.savedTime;
    }

    public final String getTextForAccessibility() {
        return this.slotName + ", " + this.savedTime;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int flags) {
        Intrinsics.checkNotNullParameter(parcel, "parcel");
        parcel.writeSerializable(this.slotItem);
        parcel.writeString(this.slotName);
        parcel.writeString(this.savedTime);
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.mr.fragment.MemoryRecallSlotItem$CREATOR, reason: from kotlin metadata */
    /* JADX INFO: compiled from: MrSettingItemBuilder.kt */
    @Metadata(m88d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0011\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0086\u0003\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0006H\u0016J\u001d\u0010\u0007\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0016¢\u0006\u0002\u0010\u000bJ$\u0010\f\u001a\u0004\u0018\u0001H\r\"\n\b\u0000\u0010\r\u0018\u0001*\u00020\u000e2\u0006\u0010\u0005\u001a\u00020\u0006H\u0082\b¢\u0006\u0002\u0010\u000f¨\u0006\u0010"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem$CREATOR;", "Landroid/os/Parcelable$Creator;", "Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "()V", "createFromParcel", "parcel", "Landroid/os/Parcel;", "newArray", "", "size", "", "(I)[Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSlotItem;", "readSerializable", ExifInterface.GPS_DIRECTION_TRUE, "Ljava/io/Serializable;", "(Landroid/os/Parcel;)Ljava/io/Serializable;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion implements Parcelable.Creator<MemoryRecallSlotItem> {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MemoryRecallSlotItem createFromParcel(Parcel parcel) {
            Intrinsics.checkNotNullParameter(parcel, "parcel");
            return new MemoryRecallSlotItem(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public MemoryRecallSlotItem[] newArray(int size) {
            return new MemoryRecallSlotItem[size];
        }

        private final /* synthetic */ <T extends Serializable> T readSerializable(Parcel parcel) {
            Intrinsics.reifiedOperationMarker(4, ExifInterface.GPS_DIRECTION_TRUE);
            return (T) parcel.readSerializable(null, Serializable.class);
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public MemoryRecallSlotItem(Parcel parcel) {
        Intrinsics.checkNotNullParameter(parcel, "parcel");
        SlotItem slotItem = (SlotItem) ((Serializable) parcel.readSerializable(null, SlotItem.class));
        String string = parcel.readString();
        string = string == null ? "" : string;
        String string2 = parcel.readString();
        this(slotItem, string, string2 != null ? string2 : "");
    }
}
