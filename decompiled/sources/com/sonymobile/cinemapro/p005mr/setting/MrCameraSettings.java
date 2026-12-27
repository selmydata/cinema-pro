package com.sonymobile.cinemapro.p005mr.setting;

import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.ExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Histogram;
import com.sonymobile.cinemapro.configuration.parameters.Iris;
import com.sonymobile.cinemapro.configuration.parameters.Iso;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.Look;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.Peaking;
import com.sonymobile.cinemapro.configuration.parameters.PeakingColor;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WbMode;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.setting.UserSettings;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import java.io.Serializable;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: MrCameraSettings.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u008c\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\be\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0004\b\u0086\b\u0018\u0000 \u0092\u00012\u00020\u0001:\u0002\u0092\u0001Bé\u0001\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r\u0012\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u0012\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u0012\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u0013\u0012\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u0015\u0012\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u0017\u0012\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0019\u0012\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b\u0012\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d\u0012\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001f\u0012\n\b\u0002\u0010 \u001a\u0004\u0018\u00010!\u0012\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010#\u0012\n\b\u0002\u0010$\u001a\u0004\u0018\u00010%\u0012\n\b\u0002\u0010&\u001a\u0004\u0018\u00010'¢\u0006\u0002\u0010(J\u0006\u0010v\u001a\u00020\u0000J\u000b\u0010w\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010x\u001a\u0004\u0018\u00010\u0015HÆ\u0003¢\u0006\u0002\u0010.J\u000b\u0010y\u001a\u0004\u0018\u00010\u0017HÆ\u0003J\u000b\u0010z\u001a\u0004\u0018\u00010\u0019HÆ\u0003J\u000b\u0010{\u001a\u0004\u0018\u00010\u001bHÆ\u0003J\u000b\u0010|\u001a\u0004\u0018\u00010\u001dHÆ\u0003J\u000b\u0010}\u001a\u0004\u0018\u00010\u001fHÆ\u0003J\u000b\u0010~\u001a\u0004\u0018\u00010!HÆ\u0003J\u000b\u0010\u007f\u001a\u0004\u0018\u00010#HÆ\u0003J\f\u0010\u0080\u0001\u001a\u0004\u0018\u00010%HÆ\u0003J\f\u0010\u0081\u0001\u001a\u0004\u0018\u00010'HÆ\u0003J\f\u0010\u0082\u0001\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\f\u0010\u0083\u0001\u001a\u0004\u0018\u00010\u0007HÆ\u0003J\f\u0010\u0084\u0001\u001a\u0004\u0018\u00010\tHÆ\u0003J\f\u0010\u0085\u0001\u001a\u0004\u0018\u00010\u000bHÆ\u0003J\f\u0010\u0086\u0001\u001a\u0004\u0018\u00010\rHÆ\u0003J\f\u0010\u0087\u0001\u001a\u0004\u0018\u00010\u000fHÆ\u0003J\f\u0010\u0088\u0001\u001a\u0004\u0018\u00010\u0011HÆ\u0003J\f\u0010\u0089\u0001\u001a\u0004\u0018\u00010\u0013HÆ\u0003Jô\u0001\u0010\u008a\u0001\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\n\b\u0002\u0010\u0012\u001a\u0004\u0018\u00010\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u00172\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00192\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u001f2\n\b\u0002\u0010 \u001a\u0004\u0018\u00010!2\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010#2\n\b\u0002\u0010$\u001a\u0004\u0018\u00010%2\n\b\u0002\u0010&\u001a\u0004\u0018\u00010'HÆ\u0001¢\u0006\u0003\u0010\u008b\u0001J\u0017\u0010\u008c\u0001\u001a\u00030\u008d\u00012\n\u0010\u008e\u0001\u001a\u0005\u0018\u00010\u008f\u0001HÖ\u0003J\n\u0010\u0090\u0001\u001a\u00020\u0015HÖ\u0001J\n\u0010\u0091\u0001\u001a\u00020\u001fHÖ\u0001R\u001c\u0010\b\u001a\u0004\u0018\u00010\tX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b)\u0010*\"\u0004\b+\u0010,R\u001e\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0086\u000e¢\u0006\u0010\n\u0002\u00101\u001a\u0004\b-\u0010.\"\u0004\b/\u00100R\u001c\u0010\u0012\u001a\u0004\u0018\u00010\u0013X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b2\u00103\"\u0004\b4\u00105R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b6\u00107\"\u0004\b8\u00109R\u001c\u0010\u0018\u001a\u0004\u0018\u00010\u0019X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b:\u0010;\"\u0004\b<\u0010=R\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b>\u0010?\"\u0004\b@\u0010AR\u001c\u0010\f\u001a\u0004\u0018\u00010\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bB\u0010C\"\u0004\bD\u0010ER\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bF\u0010G\"\u0004\bH\u0010IR\u001c\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bJ\u0010K\"\u0004\bL\u0010MR\u001c\u0010\u001a\u001a\u0004\u0018\u00010\u001bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bN\u0010O\"\u0004\bP\u0010QR\u001c\u0010\"\u001a\u0004\u0018\u00010#X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bR\u0010S\"\u0004\bT\u0010UR\u001c\u0010$\u001a\u0004\u0018\u00010%X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bV\u0010W\"\u0004\bX\u0010YR\u001c\u0010&\u001a\u0004\u0018\u00010'X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bZ\u0010[\"\u0004\b\\\u0010]R\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b^\u0010_\"\u0004\b`\u0010aR\u001c\u0010\u0002\u001a\u0004\u0018\u00010\u0003X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bb\u0010c\"\u0004\bd\u0010eR\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bf\u0010g\"\u0004\bh\u0010iR\u001c\u0010\u001e\u001a\u0004\u0018\u00010\u001fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bj\u0010k\"\u0004\bl\u0010mR\u001c\u0010 \u001a\u0004\u0018\u00010!X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\bn\u0010o\"\u0004\bp\u0010qR\u001c\u0010\u000e\u001a\u0004\u0018\u00010\u000fX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\br\u0010s\"\u0004\bt\u0010u¨\u0006\u0093\u0001"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;", "Ljava/io/Serializable;", "videoSize", "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;", ProjectDataStore.ContentMetadata.FPS, "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;", ProjectDataStore.ContentMetadata.LOOK, "Lcom/sonymobile/cinemapro/configuration/parameters/Look;", "captureFps", "Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;", ProjectDataStore.ContentMetadata.LENS, "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", "iso", "Lcom/sonymobile/cinemapro/configuration/parameters/Iso;", "whiteBalance", "Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;", "shutterSpeed", "Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;", "focusRange", "Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;", "focusProgress", "", "videoStabilizer", "Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;", "histogram", "Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;", "meteredManual", "Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;", "iris", "Lcom/sonymobile/cinemapro/configuration/parameters/Iris;", "wbExtensionData", "", "wbMode", "Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;", "mfHdrMode", "Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;", "peaking", "Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;", "peakingColor", "Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;", "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V", "getCaptureFps", "()Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;", "setCaptureFps", "(Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;)V", "getFocusProgress", "()Ljava/lang/Integer;", "setFocusProgress", "(Ljava/lang/Integer;)V", "Ljava/lang/Integer;", "getFocusRange", "()Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;", "setFocusRange", "(Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;)V", "getFps", "()Lcom/sonymobile/cinemapro/configuration/parameters/Fps;", "setFps", "(Lcom/sonymobile/cinemapro/configuration/parameters/Fps;)V", "getHistogram", "()Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;", "setHistogram", "(Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;)V", "getIris", "()Lcom/sonymobile/cinemapro/configuration/parameters/Iris;", "setIris", "(Lcom/sonymobile/cinemapro/configuration/parameters/Iris;)V", "getIso", "()Lcom/sonymobile/cinemapro/configuration/parameters/Iso;", "setIso", "(Lcom/sonymobile/cinemapro/configuration/parameters/Iso;)V", "getLens", "()Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", "setLens", "(Lcom/sonymobile/cinemapro/configuration/parameters/Lens;)V", "getLook", "()Lcom/sonymobile/cinemapro/configuration/parameters/Look;", "setLook", "(Lcom/sonymobile/cinemapro/configuration/parameters/Look;)V", "getMeteredManual", "()Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;", "setMeteredManual", "(Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;)V", "getMfHdrMode", "()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;", "setMfHdrMode", "(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V", "getPeaking", "()Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;", "setPeaking", "(Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;)V", "getPeakingColor", "()Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;", "setPeakingColor", "(Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)V", "getShutterSpeed", "()Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;", "setShutterSpeed", "(Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;)V", "getVideoSize", "()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;", "setVideoSize", "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V", "getVideoStabilizer", "()Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;", "setVideoStabilizer", "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;)V", "getWbExtensionData", "()Ljava/lang/String;", "setWbExtensionData", "(Ljava/lang/String;)V", "getWbMode", "()Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;", "setWbMode", "(Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;)V", "getWhiteBalance", "()Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;", "setWhiteBalance", "(Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;)V", "checkNullToDefault", "component1", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;Lcom/sonymobile/cinemapro/configuration/parameters/Fps;Lcom/sonymobile/cinemapro/configuration/parameters/Look;Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;Lcom/sonymobile/cinemapro/configuration/parameters/Lens;Lcom/sonymobile/cinemapro/configuration/parameters/Iso;Lcom/sonymobile/cinemapro/configuration/parameters/WhiteBalance;Lcom/sonymobile/cinemapro/configuration/parameters/ShutterSpeed;Lcom/sonymobile/cinemapro/configuration/parameters/FocusRange;Ljava/lang/Integer;Lcom/sonymobile/cinemapro/configuration/parameters/VideoStabilizer;Lcom/sonymobile/cinemapro/configuration/parameters/Histogram;Lcom/sonymobile/cinemapro/configuration/parameters/MeteredManual;Lcom/sonymobile/cinemapro/configuration/parameters/Iris;Ljava/lang/String;Lcom/sonymobile/cinemapro/configuration/parameters/WbMode;Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;Lcom/sonymobile/cinemapro/configuration/parameters/Peaking;Lcom/sonymobile/cinemapro/configuration/parameters/PeakingColor;)Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;", "equals", "", "other", "", "hashCode", "toString", "Companion", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final /* data */ class MrCameraSettings implements Serializable {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private CaptureFps captureFps;
    private Integer focusProgress;
    private FocusRange focusRange;
    private Fps fps;
    private Histogram histogram;
    private Iris iris;
    private Iso iso;
    private Lens lens;
    private Look look;
    private MeteredManual meteredManual;
    private MfHdrMode mfHdrMode;
    private Peaking peaking;
    private PeakingColor peakingColor;
    private ShutterSpeed shutterSpeed;
    private VideoSize videoSize;
    private VideoStabilizer videoStabilizer;
    private String wbExtensionData;
    private WbMode wbMode;
    private WhiteBalance whiteBalance;

    public MrCameraSettings() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 524287, null);
    }

    @JvmStatic
    public static final MrCameraSettings createCurrentSettings(UserSettings userSettings) {
        return INSTANCE.createCurrentSettings(userSettings);
    }

    /* JADX INFO: renamed from: component1, reason: from getter */
    public final VideoSize getVideoSize() {
        return this.videoSize;
    }

    /* JADX INFO: renamed from: component10, reason: from getter */
    public final Integer getFocusProgress() {
        return this.focusProgress;
    }

    /* JADX INFO: renamed from: component11, reason: from getter */
    public final VideoStabilizer getVideoStabilizer() {
        return this.videoStabilizer;
    }

    /* JADX INFO: renamed from: component12, reason: from getter */
    public final Histogram getHistogram() {
        return this.histogram;
    }

    /* JADX INFO: renamed from: component13, reason: from getter */
    public final MeteredManual getMeteredManual() {
        return this.meteredManual;
    }

    /* JADX INFO: renamed from: component14, reason: from getter */
    public final Iris getIris() {
        return this.iris;
    }

    /* JADX INFO: renamed from: component15, reason: from getter */
    public final String getWbExtensionData() {
        return this.wbExtensionData;
    }

    /* JADX INFO: renamed from: component16, reason: from getter */
    public final WbMode getWbMode() {
        return this.wbMode;
    }

    /* JADX INFO: renamed from: component17, reason: from getter */
    public final MfHdrMode getMfHdrMode() {
        return this.mfHdrMode;
    }

    /* JADX INFO: renamed from: component18, reason: from getter */
    public final Peaking getPeaking() {
        return this.peaking;
    }

    /* JADX INFO: renamed from: component19, reason: from getter */
    public final PeakingColor getPeakingColor() {
        return this.peakingColor;
    }

    /* JADX INFO: renamed from: component2, reason: from getter */
    public final Fps getFps() {
        return this.fps;
    }

    /* JADX INFO: renamed from: component3, reason: from getter */
    public final Look getLook() {
        return this.look;
    }

    /* JADX INFO: renamed from: component4, reason: from getter */
    public final CaptureFps getCaptureFps() {
        return this.captureFps;
    }

    /* JADX INFO: renamed from: component5, reason: from getter */
    public final Lens getLens() {
        return this.lens;
    }

    /* JADX INFO: renamed from: component6, reason: from getter */
    public final Iso getIso() {
        return this.iso;
    }

    /* JADX INFO: renamed from: component7, reason: from getter */
    public final WhiteBalance getWhiteBalance() {
        return this.whiteBalance;
    }

    /* JADX INFO: renamed from: component8, reason: from getter */
    public final ShutterSpeed getShutterSpeed() {
        return this.shutterSpeed;
    }

    /* JADX INFO: renamed from: component9, reason: from getter */
    public final FocusRange getFocusRange() {
        return this.focusRange;
    }

    public final MrCameraSettings copy(VideoSize videoSize, Fps fps, Look look, CaptureFps captureFps, Lens lens, Iso iso, WhiteBalance whiteBalance, ShutterSpeed shutterSpeed, FocusRange focusRange, Integer focusProgress, VideoStabilizer videoStabilizer, Histogram histogram, MeteredManual meteredManual, Iris iris, String wbExtensionData, WbMode wbMode, MfHdrMode mfHdrMode, Peaking peaking, PeakingColor peakingColor) {
        return new MrCameraSettings(videoSize, fps, look, captureFps, lens, iso, whiteBalance, shutterSpeed, focusRange, focusProgress, videoStabilizer, histogram, meteredManual, iris, wbExtensionData, wbMode, mfHdrMode, peaking, peakingColor);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MrCameraSettings)) {
            return false;
        }
        MrCameraSettings mrCameraSettings = (MrCameraSettings) other;
        return this.videoSize == mrCameraSettings.videoSize && this.fps == mrCameraSettings.fps && this.look == mrCameraSettings.look && this.captureFps == mrCameraSettings.captureFps && this.lens == mrCameraSettings.lens && this.iso == mrCameraSettings.iso && this.whiteBalance == mrCameraSettings.whiteBalance && this.shutterSpeed == mrCameraSettings.shutterSpeed && this.focusRange == mrCameraSettings.focusRange && Intrinsics.areEqual(this.focusProgress, mrCameraSettings.focusProgress) && this.videoStabilizer == mrCameraSettings.videoStabilizer && this.histogram == mrCameraSettings.histogram && this.meteredManual == mrCameraSettings.meteredManual && this.iris == mrCameraSettings.iris && Intrinsics.areEqual(this.wbExtensionData, mrCameraSettings.wbExtensionData) && this.wbMode == mrCameraSettings.wbMode && this.mfHdrMode == mrCameraSettings.mfHdrMode && this.peaking == mrCameraSettings.peaking && this.peakingColor == mrCameraSettings.peakingColor;
    }

    public int hashCode() {
        VideoSize videoSize = this.videoSize;
        int iHashCode = (videoSize == null ? 0 : videoSize.hashCode()) * 31;
        Fps fps = this.fps;
        int iHashCode2 = (iHashCode + (fps == null ? 0 : fps.hashCode())) * 31;
        Look look = this.look;
        int iHashCode3 = (iHashCode2 + (look == null ? 0 : look.hashCode())) * 31;
        CaptureFps captureFps = this.captureFps;
        int iHashCode4 = (iHashCode3 + (captureFps == null ? 0 : captureFps.hashCode())) * 31;
        Lens lens = this.lens;
        int iHashCode5 = (iHashCode4 + (lens == null ? 0 : lens.hashCode())) * 31;
        Iso iso = this.iso;
        int iHashCode6 = (iHashCode5 + (iso == null ? 0 : iso.hashCode())) * 31;
        WhiteBalance whiteBalance = this.whiteBalance;
        int iHashCode7 = (iHashCode6 + (whiteBalance == null ? 0 : whiteBalance.hashCode())) * 31;
        ShutterSpeed shutterSpeed = this.shutterSpeed;
        int iHashCode8 = (iHashCode7 + (shutterSpeed == null ? 0 : shutterSpeed.hashCode())) * 31;
        FocusRange focusRange = this.focusRange;
        int iHashCode9 = (iHashCode8 + (focusRange == null ? 0 : focusRange.hashCode())) * 31;
        Integer num = this.focusProgress;
        int iHashCode10 = (iHashCode9 + (num == null ? 0 : num.hashCode())) * 31;
        VideoStabilizer videoStabilizer = this.videoStabilizer;
        int iHashCode11 = (iHashCode10 + (videoStabilizer == null ? 0 : videoStabilizer.hashCode())) * 31;
        Histogram histogram = this.histogram;
        int iHashCode12 = (iHashCode11 + (histogram == null ? 0 : histogram.hashCode())) * 31;
        MeteredManual meteredManual = this.meteredManual;
        int iHashCode13 = (iHashCode12 + (meteredManual == null ? 0 : meteredManual.hashCode())) * 31;
        Iris iris = this.iris;
        int iHashCode14 = (iHashCode13 + (iris == null ? 0 : iris.hashCode())) * 31;
        String str = this.wbExtensionData;
        int iHashCode15 = (iHashCode14 + (str == null ? 0 : str.hashCode())) * 31;
        WbMode wbMode = this.wbMode;
        int iHashCode16 = (iHashCode15 + (wbMode == null ? 0 : wbMode.hashCode())) * 31;
        MfHdrMode mfHdrMode = this.mfHdrMode;
        int iHashCode17 = (iHashCode16 + (mfHdrMode == null ? 0 : mfHdrMode.hashCode())) * 31;
        Peaking peaking = this.peaking;
        int iHashCode18 = (iHashCode17 + (peaking == null ? 0 : peaking.hashCode())) * 31;
        PeakingColor peakingColor = this.peakingColor;
        return iHashCode18 + (peakingColor != null ? peakingColor.hashCode() : 0);
    }

    public String toString() {
        return "MrCameraSettings(videoSize=" + this.videoSize + ", fps=" + this.fps + ", look=" + this.look + ", captureFps=" + this.captureFps + ", lens=" + this.lens + ", iso=" + this.iso + ", whiteBalance=" + this.whiteBalance + ", shutterSpeed=" + this.shutterSpeed + ", focusRange=" + this.focusRange + ", focusProgress=" + this.focusProgress + ", videoStabilizer=" + this.videoStabilizer + ", histogram=" + this.histogram + ", meteredManual=" + this.meteredManual + ", iris=" + this.iris + ", wbExtensionData=" + this.wbExtensionData + ", wbMode=" + this.wbMode + ", mfHdrMode=" + this.mfHdrMode + ", peaking=" + this.peaking + ", peakingColor=" + this.peakingColor + ")";
    }

    public MrCameraSettings(VideoSize videoSize, Fps fps, Look look, CaptureFps captureFps, Lens lens, Iso iso, WhiteBalance whiteBalance, ShutterSpeed shutterSpeed, FocusRange focusRange, Integer num, VideoStabilizer videoStabilizer, Histogram histogram, MeteredManual meteredManual, Iris iris, String str, WbMode wbMode, MfHdrMode mfHdrMode, Peaking peaking, PeakingColor peakingColor) {
        this.videoSize = videoSize;
        this.fps = fps;
        this.look = look;
        this.captureFps = captureFps;
        this.lens = lens;
        this.iso = iso;
        this.whiteBalance = whiteBalance;
        this.shutterSpeed = shutterSpeed;
        this.focusRange = focusRange;
        this.focusProgress = num;
        this.videoStabilizer = videoStabilizer;
        this.histogram = histogram;
        this.meteredManual = meteredManual;
        this.iris = iris;
        this.wbExtensionData = str;
        this.wbMode = wbMode;
        this.mfHdrMode = mfHdrMode;
        this.peaking = peaking;
        this.peakingColor = peakingColor;
    }

    public /* synthetic */ MrCameraSettings(VideoSize videoSize, Fps fps, Look look, CaptureFps captureFps, Lens lens, Iso iso, WhiteBalance whiteBalance, ShutterSpeed shutterSpeed, FocusRange focusRange, Integer num, VideoStabilizer videoStabilizer, Histogram histogram, MeteredManual meteredManual, Iris iris, String str, WbMode wbMode, MfHdrMode mfHdrMode, Peaking peaking, PeakingColor peakingColor, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : videoSize, (i & 2) != 0 ? null : fps, (i & 4) != 0 ? null : look, (i & 8) != 0 ? null : captureFps, (i & 16) != 0 ? null : lens, (i & 32) != 0 ? null : iso, (i & 64) != 0 ? null : whiteBalance, (i & 128) != 0 ? null : shutterSpeed, (i & 256) != 0 ? null : focusRange, (i & 512) != 0 ? null : num, (i & 1024) != 0 ? null : videoStabilizer, (i & 2048) != 0 ? null : histogram, (i & 4096) != 0 ? null : meteredManual, (i & 8192) != 0 ? null : iris, (i & 16384) != 0 ? null : str, (i & 32768) != 0 ? null : wbMode, (i & 65536) != 0 ? null : mfHdrMode, (i & 131072) != 0 ? null : peaking, (i & 262144) != 0 ? null : peakingColor);
    }

    public final VideoSize getVideoSize() {
        return this.videoSize;
    }

    public final void setVideoSize(VideoSize videoSize) {
        this.videoSize = videoSize;
    }

    public final Fps getFps() {
        return this.fps;
    }

    public final void setFps(Fps fps) {
        this.fps = fps;
    }

    public final Look getLook() {
        return this.look;
    }

    public final void setLook(Look look) {
        this.look = look;
    }

    public final CaptureFps getCaptureFps() {
        return this.captureFps;
    }

    public final void setCaptureFps(CaptureFps captureFps) {
        this.captureFps = captureFps;
    }

    public final Lens getLens() {
        return this.lens;
    }

    public final void setLens(Lens lens) {
        this.lens = lens;
    }

    public final Iso getIso() {
        return this.iso;
    }

    public final void setIso(Iso iso) {
        this.iso = iso;
    }

    public final WhiteBalance getWhiteBalance() {
        return this.whiteBalance;
    }

    public final void setWhiteBalance(WhiteBalance whiteBalance) {
        this.whiteBalance = whiteBalance;
    }

    public final ShutterSpeed getShutterSpeed() {
        return this.shutterSpeed;
    }

    public final void setShutterSpeed(ShutterSpeed shutterSpeed) {
        this.shutterSpeed = shutterSpeed;
    }

    public final FocusRange getFocusRange() {
        return this.focusRange;
    }

    public final void setFocusRange(FocusRange focusRange) {
        this.focusRange = focusRange;
    }

    public final Integer getFocusProgress() {
        return this.focusProgress;
    }

    public final void setFocusProgress(Integer num) {
        this.focusProgress = num;
    }

    public final VideoStabilizer getVideoStabilizer() {
        return this.videoStabilizer;
    }

    public final void setVideoStabilizer(VideoStabilizer videoStabilizer) {
        this.videoStabilizer = videoStabilizer;
    }

    public final Histogram getHistogram() {
        return this.histogram;
    }

    public final void setHistogram(Histogram histogram) {
        this.histogram = histogram;
    }

    public final MeteredManual getMeteredManual() {
        return this.meteredManual;
    }

    public final void setMeteredManual(MeteredManual meteredManual) {
        this.meteredManual = meteredManual;
    }

    public final Iris getIris() {
        return this.iris;
    }

    public final void setIris(Iris iris) {
        this.iris = iris;
    }

    public final String getWbExtensionData() {
        return this.wbExtensionData;
    }

    public final void setWbExtensionData(String str) {
        this.wbExtensionData = str;
    }

    public final WbMode getWbMode() {
        return this.wbMode;
    }

    public final void setWbMode(WbMode wbMode) {
        this.wbMode = wbMode;
    }

    public final MfHdrMode getMfHdrMode() {
        return this.mfHdrMode;
    }

    public final void setMfHdrMode(MfHdrMode mfHdrMode) {
        this.mfHdrMode = mfHdrMode;
    }

    public final Peaking getPeaking() {
        return this.peaking;
    }

    public final void setPeaking(Peaking peaking) {
        this.peaking = peaking;
    }

    public final PeakingColor getPeakingColor() {
        return this.peakingColor;
    }

    public final void setPeakingColor(PeakingColor peakingColor) {
        this.peakingColor = peakingColor;
    }

    /* JADX INFO: compiled from: MrCameraSettings.kt */
    @Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0007¨\u0006\u0007"}, m89d2 = {"Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings$Companion;", "", "()V", "createCurrentSettings", "Lcom/sonymobile/cinemapro/mr/setting/MrCameraSettings;", "userSettings", "Lcom/sonymobile/cinemapro/setting/UserSettings;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class Companion {
        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        @JvmStatic
        public final MrCameraSettings createCurrentSettings(UserSettings userSettings) {
            Intrinsics.checkNotNullParameter(userSettings, "userSettings");
            MrCameraSettings mrCameraSettings = new MrCameraSettings(null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 524287, null);
            UserSettingValue userSettingValue = userSettings.get(UserSettingKey.VIDEO_SIZE);
            Intrinsics.checkNotNull(userSettingValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.VideoSize");
            mrCameraSettings.setVideoSize((VideoSize) userSettingValue);
            UserSettingValue userSettingValue2 = userSettings.get(UserSettingKey.FPS);
            Intrinsics.checkNotNull(userSettingValue2, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Fps");
            mrCameraSettings.setFps((Fps) userSettingValue2);
            UserSettingValue userSettingValue3 = userSettings.get(UserSettingKey.LOOK);
            Intrinsics.checkNotNull(userSettingValue3, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Look");
            mrCameraSettings.setLook((Look) userSettingValue3);
            UserSettingValue userSettingValue4 = userSettings.get(UserSettingKey.CAPTURE_FPS);
            Intrinsics.checkNotNull(userSettingValue4, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.CaptureFps");
            mrCameraSettings.setCaptureFps((CaptureFps) userSettingValue4);
            UserSettingValue userSettingValue5 = userSettings.get(UserSettingKey.LENS);
            Intrinsics.checkNotNull(userSettingValue5, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Lens");
            mrCameraSettings.setLens((Lens) userSettingValue5);
            UserSettingValue userSettingValue6 = userSettings.get(UserSettingKey.ISO);
            Intrinsics.checkNotNull(userSettingValue6, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Iso");
            mrCameraSettings.setIso((Iso) userSettingValue6);
            UserSettingValue userSettingValue7 = userSettings.get(UserSettingKey.WHITE_BALANCE);
            Intrinsics.checkNotNull(userSettingValue7, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WhiteBalance");
            mrCameraSettings.setWhiteBalance((WhiteBalance) userSettingValue7);
            UserSettingValue userSettingValue8 = userSettings.get(UserSettingKey.SHUTTER_SPEED);
            Intrinsics.checkNotNull(userSettingValue8, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed");
            mrCameraSettings.setShutterSpeed((ShutterSpeed) userSettingValue8);
            UserSettingValue userSettingValue9 = userSettings.get(UserSettingKey.FOCUS_RANGE);
            Intrinsics.checkNotNull(userSettingValue9, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.FocusRange");
            mrCameraSettings.setFocusRange((FocusRange) userSettingValue9);
            mrCameraSettings.setFocusProgress(Integer.valueOf(userSettings.getInt(UserSettingKey.FOCUS_RANGE)));
            UserSettingValue userSettingValue10 = userSettings.get(UserSettingKey.VIDEO_MFHDR);
            Intrinsics.checkNotNull(userSettingValue10, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.MfHdrMode");
            mrCameraSettings.setMfHdrMode((MfHdrMode) userSettingValue10);
            UserSettingValue userSettingValue11 = userSettings.get(UserSettingKey.VIDEO_STABILIZER);
            Intrinsics.checkNotNull(userSettingValue11, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.VideoStabilizer");
            mrCameraSettings.setVideoStabilizer((VideoStabilizer) userSettingValue11);
            UserSettingValue userSettingValue12 = userSettings.get(UserSettingKey.HISTOGRAM);
            Intrinsics.checkNotNull(userSettingValue12, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Histogram");
            mrCameraSettings.setHistogram((Histogram) userSettingValue12);
            UserSettingValue userSettingValue13 = userSettings.get(UserSettingKey.METERED_MANUAL);
            Intrinsics.checkNotNull(userSettingValue13, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.MeteredManual");
            mrCameraSettings.setMeteredManual((MeteredManual) userSettingValue13);
            UserSettingValue userSettingValue14 = userSettings.get(UserSettingKey.IRIS);
            Intrinsics.checkNotNull(userSettingValue14, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Iris");
            mrCameraSettings.setIris((Iris) userSettingValue14);
            ExtensionData extensionValue = userSettings.getExtensionValue(UserSettingKey.WHITE_BALANCE);
            Intrinsics.checkNotNull(extensionValue, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbExtensionData");
            mrCameraSettings.setWbExtensionData(((WbExtensionData) extensionValue).serialize());
            UserSettingValue userSettingValue15 = userSettings.get(UserSettingKey.WB_MODE);
            Intrinsics.checkNotNull(userSettingValue15, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.WbMode");
            mrCameraSettings.setWbMode((WbMode) userSettingValue15);
            UserSettingValue userSettingValue16 = userSettings.get(UserSettingKey.PEAKING);
            Intrinsics.checkNotNull(userSettingValue16, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.Peaking");
            mrCameraSettings.setPeaking((Peaking) userSettingValue16);
            UserSettingValue userSettingValue17 = userSettings.get(UserSettingKey.PEAKING_COLOR);
            Intrinsics.checkNotNull(userSettingValue17, "null cannot be cast to non-null type com.sonymobile.cinemapro.configuration.parameters.PeakingColor");
            mrCameraSettings.setPeakingColor((PeakingColor) userSettingValue17);
            return mrCameraSettings;
        }
    }

    public final MrCameraSettings checkNullToDefault() {
        CapturingMode capturingMode = Lens.getDefaultValue().getCapturingMode();
        Intrinsics.checkNotNull(capturingMode);
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode);
        if (this.videoSize == null) {
            this.videoSize = VideoSize.getDefaultValue(cameraId);
        }
        if (this.fps == null) {
            this.fps = Fps.getDefaultValue();
        }
        if (this.look == null) {
            this.look = Look.getDefaultValue(Lens.getDefaultValue().getCapturingMode());
        }
        if (this.captureFps == null) {
            this.captureFps = CaptureFps.getDefaultValue();
        }
        if (this.lens == null) {
            this.lens = Lens.getDefaultValue();
        }
        if (this.iso == null) {
            this.iso = Iso.getDefaultValue();
        }
        if (this.whiteBalance == null) {
            this.whiteBalance = WhiteBalance.getDefaultValue(capturingMode, WbMode.getDefaultValue());
        }
        if (this.shutterSpeed == null) {
            this.shutterSpeed = ShutterSpeed.getDefaultValue();
        }
        if (this.focusRange == null) {
            this.focusRange = FocusRange.getDefaultValue();
        }
        if (this.focusProgress == null) {
            this.focusProgress = Integer.valueOf(FocusRange.MF.getInitialIntValue());
        }
        if (this.mfHdrMode == null) {
            this.mfHdrMode = MfHdrMode.getDefaultValue();
        }
        if (this.videoStabilizer == null) {
            this.videoStabilizer = VideoStabilizer.getDefaultValue(capturingMode, VideoSize.getDefaultValue(cameraId), VideoHdr.getDefaultValue(capturingMode), Fps.getDefaultValue().getFpsIntValue(), MfHdrMode.getDefaultValue());
        }
        if (this.histogram == null) {
            this.histogram = Histogram.getDefaultValue(capturingMode);
        }
        if (this.meteredManual == null) {
            this.meteredManual = MeteredManual.getDefaultValue(capturingMode);
        }
        if (this.iris == null) {
            this.iris = Iris.getDefaultValue(capturingMode);
        }
        if (this.wbExtensionData == null) {
            this.wbExtensionData = WhiteBalance.getDefaultExtensionValue();
        }
        if (this.wbMode == null) {
            this.wbMode = WbMode.getDefaultValue();
        }
        if (this.peaking == null) {
            this.peaking = Peaking.getDefaultValue();
        }
        if (this.peakingColor == null) {
            this.peakingColor = PeakingColor.getDefaultValue();
        }
        return this;
    }
}
