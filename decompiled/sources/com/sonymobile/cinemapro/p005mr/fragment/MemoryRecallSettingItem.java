package com.sonymobile.cinemapro.p005mr.fragment;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrSettingItemBuilder.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0003HÆ\u0003J'\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\b¨\u0006\u0015"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/fragment/MemoryRecallSettingItem;", "", "titleText", "", "valueText", "contentDescription", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V", "getContentDescription", "()Ljava/lang/String;", "getTitleText", "getValueText", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MemoryRecallSettingItem {
    private final String contentDescription;
    private final String titleText;
    private final String valueText;

    public static /* synthetic */ MemoryRecallSettingItem copy$default(MemoryRecallSettingItem memoryRecallSettingItem, String str, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            str = memoryRecallSettingItem.titleText;
        }
        if ((i & 2) != 0) {
            str2 = memoryRecallSettingItem.valueText;
        }
        if ((i & 4) != 0) {
            str3 = memoryRecallSettingItem.contentDescription;
        }
        return memoryRecallSettingItem.copy(str, str2, str3);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getTitleText() {
        return this.titleText;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getValueText() {
        return this.valueText;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getContentDescription() {
        return this.contentDescription;
    }

    public final MemoryRecallSettingItem copy(String titleText, String valueText, String contentDescription) {
        Intrinsics.checkNotNullParameter(titleText, "titleText");
        Intrinsics.checkNotNullParameter(valueText, "valueText");
        Intrinsics.checkNotNullParameter(contentDescription, "contentDescription");
        return new MemoryRecallSettingItem(titleText, valueText, contentDescription);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MemoryRecallSettingItem)) {
            return false;
        }
        MemoryRecallSettingItem memoryRecallSettingItem = (MemoryRecallSettingItem) other;
        return Intrinsics.areEqual(this.titleText, memoryRecallSettingItem.titleText) && Intrinsics.areEqual(this.valueText, memoryRecallSettingItem.valueText) && Intrinsics.areEqual(this.contentDescription, memoryRecallSettingItem.contentDescription);
    }

    public int hashCode() {
        return (((this.titleText.hashCode() * 31) + this.valueText.hashCode()) * 31) + this.contentDescription.hashCode();
    }

    public String toString() {
        return "MemoryRecallSettingItem(titleText=" + this.titleText + ", valueText=" + this.valueText + ", contentDescription=" + this.contentDescription + ")";
    }

    public MemoryRecallSettingItem(String titleText, String valueText, String contentDescription) {
        Intrinsics.checkNotNullParameter(titleText, "titleText");
        Intrinsics.checkNotNullParameter(valueText, "valueText");
        Intrinsics.checkNotNullParameter(contentDescription, "contentDescription");
        this.titleText = titleText;
        this.valueText = valueText;
        this.contentDescription = contentDescription;
    }

    public final String getTitleText() {
        return this.titleText;
    }

    public final String getValueText() {
        return this.valueText;
    }

    public /* synthetic */ MemoryRecallSettingItem(String str, String str2, String str3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, (i & 4) != 0 ? str + " " + str2 : str3);
    }

    public final String getContentDescription() {
        return this.contentDescription;
    }
}
