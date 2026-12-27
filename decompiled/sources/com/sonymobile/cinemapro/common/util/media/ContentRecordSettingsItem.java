package com.sonymobile.cinemapro.common.util.media;

import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: ContentRecordSettingsItem.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b5\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\b\u0086\b\u0018\u00002\u00020\u0001B\u0089\u0001\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u000b\u001a\u00020\f\u0012\u0006\u0010\r\u001a\u00020\f\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u0012\u0006\u0010\u0010\u001a\u00020\f\u0012\b\u0010\u0011\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0012\u001a\u0004\u0018\u00010\u0003¢\u0006\u0002\u0010\u0013J\u000b\u00105\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u00106\u001a\u00020\fHÆ\u0003J\t\u00107\u001a\u00020\u000fHÆ\u0003J\t\u00108\u001a\u00020\fHÆ\u0003J\u000b\u00109\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010:\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010;\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010<\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010=\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010>\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010?\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010@\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010A\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010B\u001a\u00020\fHÆ\u0003J©\u0001\u0010C\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\f2\n\b\u0002\u0010\u0011\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010D\u001a\u00020E2\b\u0010F\u001a\u0004\u0018\u00010GHÖ\u0003J\t\u0010H\u001a\u00020\u000fHÖ\u0001J\t\u0010I\u001a\u00020\u0003HÖ\u0001R\u001a\u0010\u000b\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0014\u0010\u0015\"\u0004\b\u0016\u0010\u0017R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0018\u0010\u0019\"\u0004\b\u001a\u0010\u001bR\u001c\u0010\u0011\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001c\u0010\u0019\"\u0004\b\u001d\u0010\u001bR\u001c\u0010\u0005\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u0019\"\u0004\b\u001f\u0010\u001bR\u001a\u0010\r\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b \u0010\u0015\"\u0004\b!\u0010\u0017R\u001a\u0010\u000e\u001a\u00020\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R\u001c\u0010\u0007\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b&\u0010\u0019\"\u0004\b'\u0010\u001bR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b(\u0010\u0019\"\u0004\b)\u0010\u001bR\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b*\u0010\u0019\"\u0004\b+\u0010\u001bR\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b,\u0010\u0019R\u001a\u0010\u0010\u001a\u00020\fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b-\u0010\u0015\"\u0004\b.\u0010\u0017R\u001c\u0010\b\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b/\u0010\u0019\"\u0004\b0\u0010\u001bR\u001c\u0010\n\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b1\u0010\u0019\"\u0004\b2\u0010\u001bR\u001c\u0010\t\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b3\u0010\u0019\"\u0004\b4\u0010\u001b¨\u0006J"}, m89d2 = {"Lcom/sonymobile/cinemapro/common/util/media/ContentRecordSettingsItem;", "Ljava/io/Serializable;", ProjectDataStore.ContentMetadata.RESOLUTION, "", "projectFps", ProjectDataStore.ContentMetadata.FPS, ProjectDataStore.ContentMetadata.LOOK, ProjectDataStore.ContentMetadata.LENS, ProjectDataStore.ContentMetadata.STABILIZER, "whiteBalance", ProjectDataStore.ContentMetadata.TEMPERATURE, ProjectDataStore.ContentMetadata.f231AB, "", ProjectDataStore.ContentMetadata.f232GM, "iso", "", "shutterAngle", ProjectDataStore.ContentMetadata.FOCUS, "audioLevel", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;FFIFLjava/lang/String;Ljava/lang/String;)V", "getAb", "()F", "setAb", "(F)V", "getAudioLevel", "()Ljava/lang/String;", "setAudioLevel", "(Ljava/lang/String;)V", "getFocus", "setFocus", "getFps", "setFps", "getGm", "setGm", "getIso", "()I", "setIso", "(I)V", "getLens", "setLens", "getLook", "setLook", "getProjectFps", "setProjectFps", "getResolution", "getShutterAngle", "setShutterAngle", "getStabilizer", "setStabilizer", "getTemperature", "setTemperature", "getWhiteBalance", "setWhiteBalance", "component1", "component10", "component11", "component12", "component13", "component14", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "", "other", "", "hashCode", "toString", "common_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class ContentRecordSettingsItem implements Serializable {
    private float ab;
    private String audioLevel;
    private String focus;
    private String fps;
    private float gm;
    private int iso;
    private String lens;
    private String look;
    private String projectFps;
    private final String resolution;
    private float shutterAngle;
    private String stabilizer;
    private String temperature;
    private String whiteBalance;

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final String getResolution() {
        return this.resolution;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final float getGm() {
        return this.gm;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final int getIso() {
        return this.iso;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final float getShutterAngle() {
        return this.shutterAngle;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final String getFocus() {
        return this.focus;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final String getAudioLevel() {
        return this.audioLevel;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final String getProjectFps() {
        return this.projectFps;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final String getFps() {
        return this.fps;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final String getLook() {
        return this.look;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final String getLens() {
        return this.lens;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final String getStabilizer() {
        return this.stabilizer;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final String getWhiteBalance() {
        return this.whiteBalance;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final String getTemperature() {
        return this.temperature;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final float getAb() {
        return this.ab;
    }

    public final ContentRecordSettingsItem copy(String resolution, String projectFps, String fps, String look, String lens, String stabilizer, String whiteBalance, String temperature, float ab, float gm, int iso, float shutterAngle, String focus, String audioLevel) {
        return new ContentRecordSettingsItem(resolution, projectFps, fps, look, lens, stabilizer, whiteBalance, temperature, ab, gm, iso, shutterAngle, focus, audioLevel);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof ContentRecordSettingsItem)) {
            return false;
        }
        ContentRecordSettingsItem contentRecordSettingsItem = (ContentRecordSettingsItem) other;
        return Intrinsics.areEqual(this.resolution, contentRecordSettingsItem.resolution) && Intrinsics.areEqual(this.projectFps, contentRecordSettingsItem.projectFps) && Intrinsics.areEqual(this.fps, contentRecordSettingsItem.fps) && Intrinsics.areEqual(this.look, contentRecordSettingsItem.look) && Intrinsics.areEqual(this.lens, contentRecordSettingsItem.lens) && Intrinsics.areEqual(this.stabilizer, contentRecordSettingsItem.stabilizer) && Intrinsics.areEqual(this.whiteBalance, contentRecordSettingsItem.whiteBalance) && Intrinsics.areEqual(this.temperature, contentRecordSettingsItem.temperature) && Float.compare(this.ab, contentRecordSettingsItem.ab) == 0 && Float.compare(this.gm, contentRecordSettingsItem.gm) == 0 && this.iso == contentRecordSettingsItem.iso && Float.compare(this.shutterAngle, contentRecordSettingsItem.shutterAngle) == 0 && Intrinsics.areEqual(this.focus, contentRecordSettingsItem.focus) && Intrinsics.areEqual(this.audioLevel, contentRecordSettingsItem.audioLevel);
    }

    public int hashCode() {
        String str = this.resolution;
        int iHashCode = (str == null ? 0 : str.hashCode()) * 31;
        String str2 = this.projectFps;
        int iHashCode2 = (iHashCode + (str2 == null ? 0 : str2.hashCode())) * 31;
        String str3 = this.fps;
        int iHashCode3 = (iHashCode2 + (str3 == null ? 0 : str3.hashCode())) * 31;
        String str4 = this.look;
        int iHashCode4 = (iHashCode3 + (str4 == null ? 0 : str4.hashCode())) * 31;
        String str5 = this.lens;
        int iHashCode5 = (iHashCode4 + (str5 == null ? 0 : str5.hashCode())) * 31;
        String str6 = this.stabilizer;
        int iHashCode6 = (iHashCode5 + (str6 == null ? 0 : str6.hashCode())) * 31;
        String str7 = this.whiteBalance;
        int iHashCode7 = (iHashCode6 + (str7 == null ? 0 : str7.hashCode())) * 31;
        String str8 = this.temperature;
        int iHashCode8 = (((((((((iHashCode7 + (str8 == null ? 0 : str8.hashCode())) * 31) + Float.hashCode(this.ab)) * 31) + Float.hashCode(this.gm)) * 31) + Integer.hashCode(this.iso)) * 31) + Float.hashCode(this.shutterAngle)) * 31;
        String str9 = this.focus;
        int iHashCode9 = (iHashCode8 + (str9 == null ? 0 : str9.hashCode())) * 31;
        String str10 = this.audioLevel;
        return iHashCode9 + (str10 != null ? str10.hashCode() : 0);
    }

    public String toString() {
        return "ContentRecordSettingsItem(resolution=" + this.resolution + ", projectFps=" + this.projectFps + ", fps=" + this.fps + ", look=" + this.look + ", lens=" + this.lens + ", stabilizer=" + this.stabilizer + ", whiteBalance=" + this.whiteBalance + ", temperature=" + this.temperature + ", ab=" + this.ab + ", gm=" + this.gm + ", iso=" + this.iso + ", shutterAngle=" + this.shutterAngle + ", focus=" + this.focus + ", audioLevel=" + this.audioLevel + ")";
    }

    public ContentRecordSettingsItem(String str, String str2, String str3, String str4, String str5, String str6, String str7, String str8, float f, float f2, int i, float f3, String str9, String str10) {
        this.resolution = str;
        this.projectFps = str2;
        this.fps = str3;
        this.look = str4;
        this.lens = str5;
        this.stabilizer = str6;
        this.whiteBalance = str7;
        this.temperature = str8;
        this.ab = f;
        this.gm = f2;
        this.iso = i;
        this.shutterAngle = f3;
        this.focus = str9;
        this.audioLevel = str10;
    }

    public final String getResolution() {
        return this.resolution;
    }

    public final String getProjectFps() {
        return this.projectFps;
    }

    public final void setProjectFps(String str) {
        this.projectFps = str;
    }

    public final String getFps() {
        return this.fps;
    }

    public final void setFps(String str) {
        this.fps = str;
    }

    public final String getLook() {
        return this.look;
    }

    public final void setLook(String str) {
        this.look = str;
    }

    public final String getLens() {
        return this.lens;
    }

    public final void setLens(String str) {
        this.lens = str;
    }

    public final String getStabilizer() {
        return this.stabilizer;
    }

    public final void setStabilizer(String str) {
        this.stabilizer = str;
    }

    public final String getWhiteBalance() {
        return this.whiteBalance;
    }

    public final void setWhiteBalance(String str) {
        this.whiteBalance = str;
    }

    public final String getTemperature() {
        return this.temperature;
    }

    public final void setTemperature(String str) {
        this.temperature = str;
    }

    public final float getAb() {
        return this.ab;
    }

    public final void setAb(float f) {
        this.ab = f;
    }

    public final float getGm() {
        return this.gm;
    }

    public final void setGm(float f) {
        this.gm = f;
    }

    public final int getIso() {
        return this.iso;
    }

    public final void setIso(int i) {
        this.iso = i;
    }

    public final float getShutterAngle() {
        return this.shutterAngle;
    }

    public final void setShutterAngle(float f) {
        this.shutterAngle = f;
    }

    public final String getFocus() {
        return this.focus;
    }

    public final void setFocus(String str) {
        this.focus = str;
    }

    public final String getAudioLevel() {
        return this.audioLevel;
    }

    public final void setAudioLevel(String str) {
        this.audioLevel = str;
    }
}
