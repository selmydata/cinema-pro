package com.sonymobile.cinemapro.p005mr.setting;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrManager.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u001d\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0002\u0010\bJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0007HÆ\u0003J'\u0010\u0016\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\b\u0010\u0019\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\t\u0010\n\"\u0004\b\u000b\u0010\fR\u001a\u0010\u0006\u001a\u00020\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\r\u0010\u000e\"\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\u001e"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrInfo;", "", "slotItem", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "savedTime", "", "settings", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "(Lcom/sonymobile/cinemapro/mr/setting/SlotItem;JLcom/sonymobile/cinemapro/mr/setting/MrSettings;)V", "getSavedTime", "()J", "setSavedTime", "(J)V", "getSettings", "()Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "setSettings", "(Lcom/sonymobile/cinemapro/mr/setting/MrSettings;)V", "getSlotItem", "()Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MrInfo {
    private long savedTime;
    private MrSettings settings;
    private final SlotItem slotItem;

    public static /* synthetic */ MrInfo copy$default(MrInfo mrInfo, SlotItem slotItem, long j, MrSettings mrSettings, int i, Object obj) {
        if ((i & 1) != 0) {
            slotItem = mrInfo.slotItem;
        }
        if ((i & 2) != 0) {
            j = mrInfo.savedTime;
        }
        if ((i & 4) != 0) {
            mrSettings = mrInfo.settings;
        }
        return mrInfo.copy(slotItem, j, mrSettings);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final SlotItem getSlotItem() {
        return this.slotItem;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final long getSavedTime() {
        return this.savedTime;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final MrSettings getSettings() {
        return this.settings;
    }

    public final MrInfo copy(SlotItem slotItem, long savedTime, MrSettings settings) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        Intrinsics.checkNotNullParameter(settings, "settings");
        return new MrInfo(slotItem, savedTime, settings);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MrInfo)) {
            return false;
        }
        MrInfo mrInfo = (MrInfo) other;
        return this.slotItem == mrInfo.slotItem && this.savedTime == mrInfo.savedTime && Intrinsics.areEqual(this.settings, mrInfo.settings);
    }

    public int hashCode() {
        return (((this.slotItem.hashCode() * 31) + Long.hashCode(this.savedTime)) * 31) + this.settings.hashCode();
    }

    public String toString() {
        return "MrInfo(slotItem=" + this.slotItem + ", savedTime=" + this.savedTime + ", settings=" + this.settings + ")";
    }

    public MrInfo(SlotItem slotItem, long j, MrSettings settings) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        Intrinsics.checkNotNullParameter(settings, "settings");
        this.slotItem = slotItem;
        this.savedTime = j;
        this.settings = settings;
    }

    public final SlotItem getSlotItem() {
        return this.slotItem;
    }

    public final long getSavedTime() {
        return this.savedTime;
    }

    public final void setSavedTime(long j) {
        this.savedTime = j;
    }

    public final MrSettings getSettings() {
        return this.settings;
    }

    public final void setSettings(MrSettings mrSettings) {
        Intrinsics.checkNotNullParameter(mrSettings, "<set-?>");
        this.settings = mrSettings;
    }
}
