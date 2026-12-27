package com.sonymobile.cinemapro.p005mr.setting;

import android.content.Context;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrManager.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0006\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0002\u0010\u0004J\u0006\u0010\r\u001a\u00020\u000eJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tJ\u000e\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0011\u001a\u00020\tJ\u0010\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\tH\u0002J\u0016\u0010\u0015\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0016\u001a\u00020\u0010J\u0016\u0010\u0017\u001a\u00020\u000e2\u0006\u0010\u0011\u001a\u00020\t2\u0006\u0010\u0018\u001a\u00020\u0013R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0005\u0010\u0006R\u001a\u0010\u0007\u001a\u000e\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\n0\bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0019"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrManager;", "", "context", "Landroid/content/Context;", "(Landroid/content/Context;)V", "getContext", "()Landroid/content/Context;", "mrInfoMap", "", "Lcom/sonymobile/cinemapro/mr/setting/SlotItem;", "Lcom/sonymobile/cinemapro/mr/setting/MrInfo;", "mrPreferences", "Lcom/sonymobile/cinemapro/mr/setting/CinemaMrPreferences;", "apply", "", "getMrSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "slotItem", "getSavedTime", "", "getSettingsFromShare", "setMrSettings", "mrSettings", "setSavedTime", "time", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class MrManager {
    private final Context context;
    private final Map<SlotItem, MrInfo> mrInfoMap;
    private final CinemaMrPreferences mrPreferences;

    public MrManager(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.mrPreferences = new CinemaMrPreferences(context, true);
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        this.mrInfoMap = linkedHashMap;
        for (SlotItem slotItem : SlotItem.values()) {
            linkedHashMap.put(slotItem, new MrInfo(slotItem, this.mrPreferences.getSavedTime(slotItem), getSettingsFromShare(slotItem)));
        }
    }

    public final Context getContext() {
        return this.context;
    }

    public final void setMrSettings(SlotItem slotItem, MrSettings mrSettings) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        Intrinsics.checkNotNullParameter(mrSettings, "mrSettings");
        MrInfo mrInfo = this.mrInfoMap.get(slotItem);
        Intrinsics.checkNotNull(mrInfo);
        mrInfo.setSettings(mrSettings);
        this.mrPreferences.setMrCameraSettings(slotItem, mrSettings.getCameraSettings());
        this.mrPreferences.setMrCommonSettings(slotItem, mrSettings.getCommonSettings());
    }

    public final MrSettings getMrSettings(SlotItem slotItem) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        MrInfo mrInfo = this.mrInfoMap.get(slotItem);
        Intrinsics.checkNotNull(mrInfo);
        return mrInfo.getSettings();
    }

    public final void setSavedTime(SlotItem slotItem, long time) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        MrInfo mrInfo = this.mrInfoMap.get(slotItem);
        Intrinsics.checkNotNull(mrInfo);
        mrInfo.setSavedTime(time);
        this.mrPreferences.setSavedTime(slotItem, Long.valueOf(time));
    }

    public final long getSavedTime(SlotItem slotItem) {
        Intrinsics.checkNotNullParameter(slotItem, "slotItem");
        MrInfo mrInfo = this.mrInfoMap.get(slotItem);
        Intrinsics.checkNotNull(mrInfo);
        return mrInfo.getSavedTime();
    }

    private final MrSettings getSettingsFromShare(SlotItem slotItem) {
        MrCameraSettings mrCameraSettings = this.mrPreferences.getMrCameraSettings(slotItem);
        Intrinsics.checkNotNullExpressionValue(mrCameraSettings, "getMrCameraSettings(...)");
        MrCommonSettings mrCommonSettings = this.mrPreferences.getMrCommonSettings(slotItem);
        Intrinsics.checkNotNullExpressionValue(mrCommonSettings, "getMrCommonSettings(...)");
        return new MrSettings(mrCameraSettings, mrCommonSettings);
    }

    public final void apply() {
        this.mrPreferences.apply();
    }
}
