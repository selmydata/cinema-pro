package com.sonymobile.cinemapro.util;

import android.util.Range;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.configuration.parameters.CaptureFps;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.configuration.parameters.Fps;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.Metadata;
import kotlin.collections.ArraysKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: FpsUtil.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0010\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\nH\u0007J2\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\u00040\f2\f\u0010\r\u001a\b\u0012\u0004\u0012\u00020\u00040\f2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0013J\u0016\u0010\u0014\u001a\u00020\u00152\u0006\u0010\t\u001a\u00020\u00042\u0006\u0010\u0016\u001a\u00020\u0013J\u0016\u0010\u0017\u001a\u00020\u00182\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0012\u001a\u00020\u0013J\u0018\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\u0006\u0010\u001c\u001a\u00020\u001b2\u0006\u0010\t\u001a\u00020\u0004J\u000e\u0010\u001d\u001a\u00020\u00182\u0006\u0010\t\u001a\u00020\u0015J\u000e\u0010\u001e\u001a\u00020\u00132\u0006\u0010\t\u001a\u00020\u0004R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0004X\u0082T¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000¨\u0006\u001f"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/FpsUtil;", "", "()V", "FPS_30", "", "FPS_60", "FPS_LIMIT_FOR_POWER_SAVING", "getCaptureFpsSameAsFps", "Lcom/sonymobile/cinemapro/configuration/parameters/CaptureFps;", ProjectDataStore.ContentMetadata.FPS, "Lcom/sonymobile/cinemapro/configuration/parameters/Fps;", "getConvertedFpsRange", "Landroid/util/Range;", "fpsRange", "cameraId", "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;", "videoSize", "Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;", "isRecording", "", "getConvertedFpsValue", "", "isDropFrame", "getConvertedFrameDuration", "", "frameDuration", "getFpsSupportedLens", "Lcom/sonymobile/cinemapro/configuration/parameters/Lens;", ProjectDataStore.ContentMetadata.LENS, "getFrameDuration", "isHighSpeedFps", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class FpsUtil {
    private static final int FPS_30 = 30;
    private static final int FPS_60 = 60;
    public static final int FPS_LIMIT_FOR_POWER_SAVING = 30;
    public static final FpsUtil INSTANCE = new FpsUtil();

    public final float getConvertedFpsValue(int fps, boolean isDropFrame) {
        float f = fps;
        return isDropFrame ? (f * 1000.0f) / 1001.0f : f;
    }

    public final long getFrameDuration(float fps) {
        return (long) (1000000000 / fps);
    }

    public final boolean isHighSpeedFps(int fps) {
        return fps >= 120;
    }

    private FpsUtil() {
    }

    public final long getConvertedFrameDuration(long frameDuration, boolean isRecording) {
        if (isRecording || frameDuration >= getFrameDuration(30.0f)) {
            return frameDuration;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("Lower the frame duration from " + frameDuration + " to " + getFrameDuration(30) + " for reduce power consumption.");
        }
        return getFrameDuration(30.0f);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0072  */
    /* JADX WARN: Code duplicated, block: B:44:0x00b9  */
    public final Range<Integer> getConvertedFpsRange(Range<Integer> fpsRange, CameraInfo.CameraId cameraId, VideoSize videoSize, boolean isRecording) {
        Integer numValueOf;
        Integer num;
        Object next;
        Intrinsics.checkNotNullParameter(fpsRange, "fpsRange");
        Intrinsics.checkNotNullParameter(cameraId, "cameraId");
        Intrinsics.checkNotNullParameter(videoSize, "videoSize");
        if (!isRecording) {
            Object upper = fpsRange.getUpper();
            Intrinsics.checkNotNullExpressionValue(upper, "getUpper(...)");
            if (isHighSpeedFps(((Number) upper).intValue())) {
                List<int[]> supportedHighSpeedVideoFpsRange = PlatformCapability.getSupportedHighSpeedVideoFpsRange(cameraId, videoSize);
                Intrinsics.checkNotNullExpressionValue(supportedHighSpeedVideoFpsRange, "getSupportedHighSpeedVideoFpsRange(...)");
                Iterator<T> it = supportedHighSpeedVideoFpsRange.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                Object next2 = it.next();
                if (it.hasNext()) {
                    int i = ((int[]) next2)[0];
                    do {
                        Object next3 = it.next();
                        int i2 = ((int[]) next3)[0];
                        if (i > i2) {
                            next2 = next3;
                            i = i2;
                        }
                    } while (it.hasNext());
                }
                int[] iArr = (int[]) next2;
                numValueOf = Integer.valueOf(iArr != null ? iArr[0] : -1);
            } else if (!isRecording || (num = (Integer) fpsRange.getUpper()) == null) {
                numValueOf = (Integer) fpsRange.getLower();
            } else {
                if (num.intValue() == 60) {
                    List<int[]> supportedPreviewFpsRange = PlatformCapability.getSupportedPreviewFpsRange(cameraId);
                    Intrinsics.checkNotNullExpressionValue(supportedPreviewFpsRange, "getSupportedPreviewFpsRange(...)");
                    Iterator<T> it2 = supportedPreviewFpsRange.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            next = null;
                            break;
                        }
                        next = it2.next();
                        int[] iArr2 = (int[]) next;
                        if (iArr2[0] == 30 && iArr2[1] == 60) {
                            break;
                        }
                    }
                    numValueOf = Integer.valueOf(((int[]) next) != null ? 30 : 60);
                } else {
                    numValueOf = (Integer) fpsRange.getLower();
                }
            }
        } else if (isRecording) {
            numValueOf = (Integer) fpsRange.getLower();
        } else {
            numValueOf = (Integer) fpsRange.getLower();
        }
        return new Range<>(numValueOf, fpsRange.getUpper());
    }

    public final Lens getFpsSupportedLens(Lens lens, int fps) {
        Intrinsics.checkNotNullParameter(lens, "lens");
        Lens[] fpsSupportedOptions = Lens.getFpsSupportedOptions(fps, VideoSize.getOptions(lens.getCapturingMode()));
        if (fpsSupportedOptions.length != Lens.getOptions().length) {
            Intrinsics.checkNotNull(fpsSupportedOptions);
            if (!ArraysKt.contains(fpsSupportedOptions, lens)) {
                CapturingMode capturingMode = lens.getCapturingMode();
                Intrinsics.checkNotNullExpressionValue(capturingMode, "getCapturingMode(...)");
                if (Intrinsics.areEqual((Object) CameraInfoUtil.isHybridZoomSupported(capturingMode), (Object) true)) {
                    long frameDuration = getFrameDuration(fps);
                    CapturingMode capturingMode2 = lens.getCapturingMode();
                    Intrinsics.checkNotNullExpressionValue(capturingMode2, "getCapturingMode(...)");
                    if (frameDuration < PlatformCapability.getHybridZoomMinFrameDuration(CameraInfoUtil.getCameraId(capturingMode2))) {
                        Intrinsics.checkNotNull(fpsSupportedOptions);
                        for (Lens lens2 : fpsSupportedOptions) {
                            CapturingMode capturingMode3 = lens.getCapturingMode();
                            Intrinsics.checkNotNullExpressionValue(capturingMode3, "getCapturingMode(...)");
                            CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode3);
                            CapturingMode capturingMode4 = lens2.getCapturingMode();
                            Intrinsics.checkNotNullExpressionValue(capturingMode4, "getCapturingMode(...)");
                            if (cameraId == CameraInfoUtil.getCameraId(capturingMode4) && lens2 != lens) {
                                return lens2;
                            }
                        }
                    }
                }
                return fpsSupportedOptions[0];
            }
        }
        return null;
    }

    @JvmStatic
    public static final CaptureFps getCaptureFpsSameAsFps(Fps fps) {
        Intrinsics.checkNotNullParameter(fps, "fps");
        for (CaptureFps captureFps : CaptureFps.values()) {
            if (fps.getFpsValue() == captureFps.getFpsValue()) {
                return captureFps;
            }
        }
        CaptureFps defaultValue = CaptureFps.getDefaultValue();
        Intrinsics.checkNotNullExpressionValue(defaultValue, "getDefaultValue(...)");
        return defaultValue;
    }
}
