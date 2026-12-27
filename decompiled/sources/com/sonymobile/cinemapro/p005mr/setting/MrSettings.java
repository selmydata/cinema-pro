package com.sonymobile.cinemapro.p005mr.setting;

import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrManager.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0002\u0010\u0006J\t\u0010\u000b\u001a\u00020\u0003HÆ\u0003J\t\u0010\f\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\r\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000e\u001a\u00020\u000f2\b\u0010\u0010\u001a\u0004\u0018\u00010\u0011HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0007\u0010\bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\n¨\u0006\u0016"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrSettings;", "Ljava/io/Serializable;", "cameraSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;", "commonSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;", "(Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;)V", "getCameraSettings", "()Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;", "getCommonSettings", "()Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;", "component1", "component2", "copy", "equals", "", "other", "", "hashCode", "", "toString", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MrSettings implements Serializable {
    private final MrCameraSettings cameraSettings;
    private final MrCommonSettings commonSettings;

    public static /* synthetic */ MrSettings copy$default(MrSettings mrSettings, MrCameraSettings mrCameraSettings, MrCommonSettings mrCommonSettings, int i, Object obj) {
        if ((i & 1) != 0) {
            mrCameraSettings = mrSettings.cameraSettings;
        }
        if ((i & 2) != 0) {
            mrCommonSettings = mrSettings.commonSettings;
        }
        return mrSettings.copy(mrCameraSettings, mrCommonSettings);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final MrCameraSettings getCameraSettings() {
        return this.cameraSettings;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final MrCommonSettings getCommonSettings() {
        return this.commonSettings;
    }

    public final MrSettings copy(MrCameraSettings cameraSettings, MrCommonSettings commonSettings) {
        Intrinsics.checkNotNullParameter(cameraSettings, "cameraSettings");
        Intrinsics.checkNotNullParameter(commonSettings, "commonSettings");
        return new MrSettings(cameraSettings, commonSettings);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MrSettings)) {
            return false;
        }
        MrSettings mrSettings = (MrSettings) other;
        return Intrinsics.areEqual(this.cameraSettings, mrSettings.cameraSettings) && Intrinsics.areEqual(this.commonSettings, mrSettings.commonSettings);
    }

    public int hashCode() {
        return (this.cameraSettings.hashCode() * 31) + this.commonSettings.hashCode();
    }

    public String toString() {
        return "MrSettings(cameraSettings=" + this.cameraSettings + ", commonSettings=" + this.commonSettings + ")";
    }

    public MrSettings(MrCameraSettings cameraSettings, MrCommonSettings commonSettings) {
        Intrinsics.checkNotNullParameter(cameraSettings, "cameraSettings");
        Intrinsics.checkNotNullParameter(commonSettings, "commonSettings");
        this.cameraSettings = cameraSettings;
        this.commonSettings = commonSettings;
    }

    public final MrCameraSettings getCameraSettings() {
        return this.cameraSettings;
    }

    public final MrCommonSettings getCommonSettings() {
        return this.commonSettings;
    }
}
