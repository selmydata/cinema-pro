package com.sonymobile.cinemapro.p005mr.setting;

import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrCommonSettings.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\bB\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\b\u0086\b\u0018\u0000 _2\u00020\u0001:\u0001_B\u0095\u0001\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u0012\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0013\u0012\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u0016\u0012\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0018¢\u0006\u0002\u0010\u0019J\u0006\u0010J\u001a\u00020\u0000J\u000b\u0010K\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010L\u001a\u0004\u0018\u00010\u0013HÆ\u0003¢\u0006\u0002\u0010(J\u000b\u0010M\u001a\u0004\u0018\u00010\u0016HÆ\u0003J\u0010\u0010N\u001a\u0004\u0018\u00010\u0018HÆ\u0003¢\u0006\u0002\u0010#J\u000b\u0010O\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010P\u001a\u0004\u0018\u00010\u0007HÆ\u0003J\u000b\u0010Q\u001a\u0004\u0018\u00010\tHÆ\u0003J\u000b\u0010R\u001a\u0004\u0018\u00010\u000bHÆ\u0003J\u000b\u0010S\u001a\u0004\u0018\u00010\rHÆ\u0003J\u000b\u0010T\u001a\u0004\u0018\u00010\u000fHÆ\u0003J\u000b\u0010U\u001a\u0004\u0018\u00010\u0011HÆ\u0003J\u0010\u0010V\u001a\u0004\u0018\u00010\u0013HÆ\u0003¢\u0006\u0002\u0010(J\u009e\u0001\u0010W\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00132\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u0018HÆ\u0001¢\u0006\u0002\u0010XJ\u0013\u0010Y\u001a\u00020\u00182\b\u0010Z\u001a\u0004\u0018\u00010[HÖ\u0003J\t\u0010\\\u001a\u00020\u0013HÖ\u0001J\t\u0010]\u001a\u00020^HÖ\u0001R\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001a\u0010\u001b\"\u0004\b\u001c\u0010\u001dR\u001c\u0010\f\u001a\u0004\u0018\u00010\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u001e\u0010\u001f\"\u0004\b \u0010!R\u001e\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0086\u000e¢\u0006\u0010\n\u0002\u0010&\u001a\u0004\b\"\u0010#\"\u0004\b$\u0010%R\u001e\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0086\u000e¢\u0006\u0010\n\u0002\u0010+\u001a\u0004\b'\u0010(\"\u0004\b)\u0010*R\u001e\u0010\u0014\u001a\u0004\u0018\u00010\u0013X\u0086\u000e¢\u0006\u0010\n\u0002\u0010+\u001a\u0004\b,\u0010(\"\u0004\b-\u0010*R\u001c\u0010\u0015\u001a\u0004\u0018\u00010\u0016X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b.\u0010/\"\u0004\b0\u00101R\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u00103\"\u0004\b4\u00105R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b6\u00107\"\u0004\b8\u00109R\u001c\u0010\b\u001a\u0004\u0018\u00010\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b:\u0010;\"\u0004\b<\u0010=R\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b>\u0010?\"\u0004\b@\u0010AR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bB\u0010C\"\u0004\bD\u0010ER\u001c\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bF\u0010G\"\u0004\bH\u0010I¨\u0006`"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;", "Ljava/io/Serializable;", "frameLine", "Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;", "gridLine", "Lcom/sonymobile/cinemapro/setting/parameters/GridLine;", "remainingMemoryFormat", "Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;", "mic", "Lcom/sonymobile/cinemapro/setting/parameters/Mic;", "audioLevel", "Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;", "cameraKey", "Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;", "volumeKey", "Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;", "recordButtonPosition", "Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;", "focusLabelPosition", "", "focusLabelPosition2nd", "focusSpeed", "Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;", "focusLabelEnabled", "", "(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/setting/parameters/Mic;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;Ljava/lang/Boolean;)V", "getAudioLevel", "()Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;", "setAudioLevel", "(Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;)V", "getCameraKey", "()Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;", "setCameraKey", "(Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;)V", "getFocusLabelEnabled", "()Ljava/lang/Boolean;", "setFocusLabelEnabled", "(Ljava/lang/Boolean;)V", "Ljava/lang/Boolean;", "getFocusLabelPosition", "()Ljava/lang/Integer;", "setFocusLabelPosition", "(Ljava/lang/Integer;)V", "Ljava/lang/Integer;", "getFocusLabelPosition2nd", "setFocusLabelPosition2nd", "getFocusSpeed", "()Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;", "setFocusSpeed", "(Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;)V", "getFrameLine", "()Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;", "setFrameLine", "(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;)V", "getGridLine", "()Lcom/sonymobile/cinemapro/setting/parameters/GridLine;", "setGridLine", "(Lcom/sonymobile/cinemapro/setting/parameters/GridLine;)V", "getMic", "()Lcom/sonymobile/cinemapro/setting/parameters/Mic;", "setMic", "(Lcom/sonymobile/cinemapro/setting/parameters/Mic;)V", "getRecordButtonPosition", "()Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;", "setRecordButtonPosition", "(Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;)V", "getRemainingMemoryFormat", "()Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;", "setRemainingMemoryFormat", "(Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;)V", "getVolumeKey", "()Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;", "setVolumeKey", "(Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;)V", "checkNullToDefault", "component1", "component10", "component11", "component12", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Lcom/sonymobile/cinemapro/setting/parameters/FrameLine;Lcom/sonymobile/cinemapro/setting/parameters/GridLine;Lcom/sonymobile/cinemapro/setting/parameters/RemainingMemoryFormat;Lcom/sonymobile/cinemapro/setting/parameters/Mic;Lcom/sonymobile/cinemapro/setting/parameters/AudioLevel;Lcom/sonymobile/cinemapro/setting/parameters/CameraKey;Lcom/sonymobile/cinemapro/setting/parameters/VolumeKey;Lcom/sonymobile/cinemapro/setting/parameters/RecordButtonPosition;Ljava/lang/Integer;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/setting/parameters/FocusSpeed;Ljava/lang/Boolean;)Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;", "equals", "other", "", "hashCode", "toString", "", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MrCommonSettings implements Serializable {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private AudioLevel audioLevel;
    private CameraKey cameraKey;
    private Boolean focusLabelEnabled;
    private Integer focusLabelPosition;
    private Integer focusLabelPosition2nd;
    private FocusSpeed focusSpeed;
    private FrameLine frameLine;
    private GridLine gridLine;
    private Mic mic;
    private RecordButtonPosition recordButtonPosition;
    private RemainingMemoryFormat remainingMemoryFormat;
    private VolumeKey volumeKey;

    public MrCommonSettings() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, 4095, null);
    }

    @JvmStatic
    public static final MrCommonSettings createCurrentSettings(CinemaSettings cinemaSettings) {
        return INSTANCE.createCurrentSettings(cinemaSettings);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final FrameLine getFrameLine() {
        return this.frameLine;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final Integer getFocusLabelPosition2nd() {
        return this.focusLabelPosition2nd;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final FocusSpeed getFocusSpeed() {
        return this.focusSpeed;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final Boolean getFocusLabelEnabled() {
        return this.focusLabelEnabled;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final GridLine getGridLine() {
        return this.gridLine;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final RemainingMemoryFormat getRemainingMemoryFormat() {
        return this.remainingMemoryFormat;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final Mic getMic() {
        return this.mic;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final AudioLevel getAudioLevel() {
        return this.audioLevel;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final CameraKey getCameraKey() {
        return this.cameraKey;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final VolumeKey getVolumeKey() {
        return this.volumeKey;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final RecordButtonPosition getRecordButtonPosition() {
        return this.recordButtonPosition;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final Integer getFocusLabelPosition() {
        return this.focusLabelPosition;
    }

    public final MrCommonSettings copy(FrameLine frameLine, GridLine gridLine, RemainingMemoryFormat remainingMemoryFormat, Mic mic, AudioLevel audioLevel, CameraKey cameraKey, VolumeKey volumeKey, RecordButtonPosition recordButtonPosition, Integer focusLabelPosition, Integer focusLabelPosition2nd, FocusSpeed focusSpeed, Boolean focusLabelEnabled) {
        return new MrCommonSettings(frameLine, gridLine, remainingMemoryFormat, mic, audioLevel, cameraKey, volumeKey, recordButtonPosition, focusLabelPosition, focusLabelPosition2nd, focusSpeed, focusLabelEnabled);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MrCommonSettings)) {
            return false;
        }
        MrCommonSettings mrCommonSettings = (MrCommonSettings) other;
        return this.frameLine == mrCommonSettings.frameLine && this.gridLine == mrCommonSettings.gridLine && this.remainingMemoryFormat == mrCommonSettings.remainingMemoryFormat && this.mic == mrCommonSettings.mic && this.audioLevel == mrCommonSettings.audioLevel && this.cameraKey == mrCommonSettings.cameraKey && this.volumeKey == mrCommonSettings.volumeKey && this.recordButtonPosition == mrCommonSettings.recordButtonPosition && Intrinsics.areEqual(this.focusLabelPosition, mrCommonSettings.focusLabelPosition) && Intrinsics.areEqual(this.focusLabelPosition2nd, mrCommonSettings.focusLabelPosition2nd) && this.focusSpeed == mrCommonSettings.focusSpeed && Intrinsics.areEqual(this.focusLabelEnabled, mrCommonSettings.focusLabelEnabled);
    }

    public int hashCode() {
        FrameLine frameLine = this.frameLine;
        int iHashCode = (frameLine == null ? 0 : frameLine.hashCode()) * 31;
        GridLine gridLine = this.gridLine;
        int iHashCode2 = (iHashCode + (gridLine == null ? 0 : gridLine.hashCode())) * 31;
        RemainingMemoryFormat remainingMemoryFormat = this.remainingMemoryFormat;
        int iHashCode3 = (iHashCode2 + (remainingMemoryFormat == null ? 0 : remainingMemoryFormat.hashCode())) * 31;
        Mic mic = this.mic;
        int iHashCode4 = (iHashCode3 + (mic == null ? 0 : mic.hashCode())) * 31;
        AudioLevel audioLevel = this.audioLevel;
        int iHashCode5 = (iHashCode4 + (audioLevel == null ? 0 : audioLevel.hashCode())) * 31;
        CameraKey cameraKey = this.cameraKey;
        int iHashCode6 = (iHashCode5 + (cameraKey == null ? 0 : cameraKey.hashCode())) * 31;
        VolumeKey volumeKey = this.volumeKey;
        int iHashCode7 = (iHashCode6 + (volumeKey == null ? 0 : volumeKey.hashCode())) * 31;
        RecordButtonPosition recordButtonPosition = this.recordButtonPosition;
        int iHashCode8 = (iHashCode7 + (recordButtonPosition == null ? 0 : recordButtonPosition.hashCode())) * 31;
        Integer num = this.focusLabelPosition;
        int iHashCode9 = (iHashCode8 + (num == null ? 0 : num.hashCode())) * 31;
        Integer num2 = this.focusLabelPosition2nd;
        int iHashCode10 = (iHashCode9 + (num2 == null ? 0 : num2.hashCode())) * 31;
        FocusSpeed focusSpeed = this.focusSpeed;
        int iHashCode11 = (iHashCode10 + (focusSpeed == null ? 0 : focusSpeed.hashCode())) * 31;
        Boolean bool = this.focusLabelEnabled;
        return iHashCode11 + (bool != null ? bool.hashCode() : 0);
    }

    public String toString() {
        return "MrCommonSettings(frameLine=" + this.frameLine + ", gridLine=" + this.gridLine + ", remainingMemoryFormat=" + this.remainingMemoryFormat + ", mic=" + this.mic + ", audioLevel=" + this.audioLevel + ", cameraKey=" + this.cameraKey + ", volumeKey=" + this.volumeKey + ", recordButtonPosition=" + this.recordButtonPosition + ", focusLabelPosition=" + this.focusLabelPosition + ", focusLabelPosition2nd=" + this.focusLabelPosition2nd + ", focusSpeed=" + this.focusSpeed + ", focusLabelEnabled=" + this.focusLabelEnabled + ")";
    }

    public MrCommonSettings(FrameLine frameLine, GridLine gridLine, RemainingMemoryFormat remainingMemoryFormat, Mic mic, AudioLevel audioLevel, CameraKey cameraKey, VolumeKey volumeKey, RecordButtonPosition recordButtonPosition, Integer num, Integer num2, FocusSpeed focusSpeed, Boolean bool) {
        this.frameLine = frameLine;
        this.gridLine = gridLine;
        this.remainingMemoryFormat = remainingMemoryFormat;
        this.mic = mic;
        this.audioLevel = audioLevel;
        this.cameraKey = cameraKey;
        this.volumeKey = volumeKey;
        this.recordButtonPosition = recordButtonPosition;
        this.focusLabelPosition = num;
        this.focusLabelPosition2nd = num2;
        this.focusSpeed = focusSpeed;
        this.focusLabelEnabled = bool;
    }

    public /* synthetic */ MrCommonSettings(FrameLine frameLine, GridLine gridLine, RemainingMemoryFormat remainingMemoryFormat, Mic mic, AudioLevel audioLevel, CameraKey cameraKey, VolumeKey volumeKey, RecordButtonPosition recordButtonPosition, Integer num, Integer num2, FocusSpeed focusSpeed, Boolean bool, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : frameLine, (i & 2) != 0 ? null : gridLine, (i & 4) != 0 ? null : remainingMemoryFormat, (i & 8) != 0 ? null : mic, (i & 16) != 0 ? null : audioLevel, (i & 32) != 0 ? null : cameraKey, (i & 64) != 0 ? null : volumeKey, (i & 128) != 0 ? null : recordButtonPosition, (i & 256) != 0 ? null : num, (i & 512) != 0 ? null : num2, (i & 1024) != 0 ? null : focusSpeed, (i & 2048) != 0 ? null : bool);
    }

    public final FrameLine getFrameLine() {
        return this.frameLine;
    }

    public final void setFrameLine(FrameLine frameLine) {
        this.frameLine = frameLine;
    }

    public final GridLine getGridLine() {
        return this.gridLine;
    }

    public final void setGridLine(GridLine gridLine) {
        this.gridLine = gridLine;
    }

    public final RemainingMemoryFormat getRemainingMemoryFormat() {
        return this.remainingMemoryFormat;
    }

    public final void setRemainingMemoryFormat(RemainingMemoryFormat remainingMemoryFormat) {
        this.remainingMemoryFormat = remainingMemoryFormat;
    }

    public final Mic getMic() {
        return this.mic;
    }

    public final void setMic(Mic mic) {
        this.mic = mic;
    }

    public final AudioLevel getAudioLevel() {
        return this.audioLevel;
    }

    public final void setAudioLevel(AudioLevel audioLevel) {
        this.audioLevel = audioLevel;
    }

    public final CameraKey getCameraKey() {
        return this.cameraKey;
    }

    public final void setCameraKey(CameraKey cameraKey) {
        this.cameraKey = cameraKey;
    }

    public final VolumeKey getVolumeKey() {
        return this.volumeKey;
    }

    public final void setVolumeKey(VolumeKey volumeKey) {
        this.volumeKey = volumeKey;
    }

    public final RecordButtonPosition getRecordButtonPosition() {
        return this.recordButtonPosition;
    }

    public final void setRecordButtonPosition(RecordButtonPosition recordButtonPosition) {
        this.recordButtonPosition = recordButtonPosition;
    }

    public final Integer getFocusLabelPosition() {
        return this.focusLabelPosition;
    }

    public final void setFocusLabelPosition(Integer num) {
        this.focusLabelPosition = num;
    }

    public final Integer getFocusLabelPosition2nd() {
        return this.focusLabelPosition2nd;
    }

    public final void setFocusLabelPosition2nd(Integer num) {
        this.focusLabelPosition2nd = num;
    }

    public final FocusSpeed getFocusSpeed() {
        return this.focusSpeed;
    }

    public final void setFocusSpeed(FocusSpeed focusSpeed) {
        this.focusSpeed = focusSpeed;
    }

    public final Boolean getFocusLabelEnabled() {
        return this.focusLabelEnabled;
    }

    public final void setFocusLabelEnabled(Boolean bool) {
        this.focusLabelEnabled = bool;
    }

    /* JADX INFO: compiled from: MrCommonSettings.kt */
    @Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings$Companion;", "", "()V", "createCurrentSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrCommonSettings;", "settings", "Lcom/sonymobile/cinemapro/setting/CinemaSettings;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final MrCommonSettings createCurrentSettings(CinemaSettings settings) {
            Intrinsics.checkNotNullParameter(settings, "settings");
            MrCommonSettings mrCommonSettings = new MrCommonSettings(null, null, null, null, null, null, null, null, null, null, null, null, 4095, null);
            mrCommonSettings.setFrameLine((FrameLine) settings.get(CinemaSettingKeys.KEY_FRAME_LINE));
            mrCommonSettings.setGridLine((GridLine) settings.get(CinemaSettingKeys.KEY_GRID_LINE));
            mrCommonSettings.setRemainingMemoryFormat((RemainingMemoryFormat) settings.get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT));
            mrCommonSettings.setMic((Mic) settings.get(CinemaSettingKeys.KEY_MIC));
            mrCommonSettings.setAudioLevel((AudioLevel) settings.get(CinemaSettingKeys.KEY_AUDIO_LEVEL));
            mrCommonSettings.setCameraKey((CameraKey) settings.get(CinemaSettingKeys.KEY_CAMERA_KEY));
            mrCommonSettings.setVolumeKey((VolumeKey) settings.get(CinemaSettingKeys.KEY_VOLUME_KEY));
            mrCommonSettings.setRecordButtonPosition((RecordButtonPosition) settings.get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION));
            mrCommonSettings.setFocusLabelPosition((Integer) settings.get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST));
            mrCommonSettings.setFocusLabelPosition2nd((Integer) settings.get(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND));
            mrCommonSettings.setFocusSpeed((FocusSpeed) settings.get(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED));
            mrCommonSettings.setFocusLabelEnabled((Boolean) settings.get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED));
            return mrCommonSettings;
        }
    }

    public final MrCommonSettings checkNullToDefault() {
        if (this.frameLine == null) {
            this.frameLine = CinemaSettingKeys.KEY_FRAME_LINE.getDefault();
        }
        if (this.gridLine == null) {
            this.gridLine = CinemaSettingKeys.KEY_GRID_LINE.getDefault();
        }
        if (this.remainingMemoryFormat == null) {
            this.remainingMemoryFormat = CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT.getDefault();
        }
        if (this.mic == null) {
            this.mic = CinemaSettingKeys.KEY_MIC.getDefault();
        }
        if (this.audioLevel == null) {
            this.audioLevel = CinemaSettingKeys.KEY_AUDIO_LEVEL.getDefault();
        }
        if (this.cameraKey == null) {
            this.cameraKey = CinemaSettingKeys.KEY_CAMERA_KEY.getDefault();
        }
        if (this.volumeKey == null) {
            this.volumeKey = CinemaSettingKeys.KEY_VOLUME_KEY.getDefault();
        }
        if (this.recordButtonPosition == null) {
            this.recordButtonPosition = CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION.getDefault();
        }
        if (this.focusLabelPosition == null) {
            this.focusLabelPosition = CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST.getDefault();
        }
        if (this.focusLabelPosition2nd == null) {
            this.focusLabelPosition2nd = CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND.getDefault();
        }
        if (this.focusSpeed == null) {
            this.focusSpeed = CinemaSettingKeys.KEY_PULL_FOCUS_SPEED.getDefault();
        }
        if (this.focusLabelEnabled == null) {
            this.focusLabelEnabled = CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED.getDefault();
        }
        return this;
    }
}
