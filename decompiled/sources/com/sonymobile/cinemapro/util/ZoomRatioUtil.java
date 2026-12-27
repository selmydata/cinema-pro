package com.sonymobile.cinemapro.util;

import com.sonyericsson.mediaextra.provider.MediaExtraStore;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.HashSet;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;

/* JADX INFO: compiled from: ZoomRatioUtil.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b\u0004\n\u0002\u0010\u0011\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\bÆ\u0002\u0018\u00002\u00020\u0001B\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0007\u001a\u00020\u00042\u0006\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u0006H\u0007J\u0010\u0010\u000b\u001a\u00020\f2\u0006\u0010\r\u001a\u00020\u0004H\u0002J\u000e\u0010\u000e\u001a\u00020\f2\u0006\u0010\u000f\u001a\u00020\fJ\u001b\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00060\u00112\u0006\u0010\u0012\u001a\u00020\u0013H\u0007¢\u0006\u0002\u0010\u0014R\u000e\u0010\u0003\u001a\u00020\u0004X\u0086T¢\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0015"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/ZoomRatioUtil;", "", "()V", "INVALID_FOCAL_LENGTH", "", "ZOOM_MAGNIFICATION_COEFFICIENT", "", "calcFocalLength", "capturingMode", "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;", "currentZoomRatio", "calcRatio", "", "step", "calcZoomStep", "ratio", "createZoomRatioList", "", "cameraId", "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;", "(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)[Ljava/lang/Float;", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class ZoomRatioUtil {
    public static final int INVALID_FOCAL_LENGTH = Integer.MAX_VALUE;
    public static final ZoomRatioUtil INSTANCE = new ZoomRatioUtil();
    private static final float ZOOM_MAGNIFICATION_COEFFICIENT = ((float) Math.log10(2.0d)) / MediaExtraStore.SensMeChannelInfo.TYPE_UPBEAT;

    private ZoomRatioUtil() {
    }

    @JvmStatic
    public static final Float[] createZoomRatioList(CameraInfo.CameraId cameraId) {
        Intrinsics.checkNotNullParameter(cameraId, "cameraId");
        if (PlatformCapability.isOpticalZoomSupported(cameraId)) {
            List<Float> opticalZoomRatioRange = PlatformCapability.getOpticalZoomRatioRange(cameraId);
            Intrinsics.checkNotNull(opticalZoomRatioRange);
            List<Float> list = opticalZoomRatioRange;
            int iFloor = (int) Math.floor(INSTANCE.calcZoomStep(CollectionsKt.maxOrThrow((Iterable<Double>) list) / CollectionsKt.minOrThrow((Iterable<Double>) list)));
            HashSet hashSet = new HashSet(opticalZoomRatioRange);
            for (int i = 0; i < iFloor; i++) {
                hashSet.add(Float.valueOf((float) INSTANCE.calcRatio(i)));
            }
            return (Float[]) CollectionsKt.sorted(hashSet).toArray(new Float[0]);
        }
        return new Float[0];
    }

    @JvmStatic
    public static final int calcFocalLength(CapturingMode capturingMode, float currentZoomRatio) {
        Intrinsics.checkNotNullParameter(capturingMode, "capturingMode");
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(capturingMode);
        if (!PlatformCapability.isOpticalZoomSupported(cameraId)) {
            return Integer.MAX_VALUE;
        }
        Integer minFocalLength = CameraInfoUtil.getMinFocalLength(capturingMode);
        Intrinsics.checkNotNull(minFocalLength);
        int iIntValue = minFocalLength.intValue();
        Integer maxFocalLength = CameraInfoUtil.getMaxFocalLength(capturingMode);
        Intrinsics.checkNotNull(maxFocalLength);
        int iIntValue2 = maxFocalLength.intValue() - iIntValue;
        List<Float> opticalZoomRatioRange = PlatformCapability.getOpticalZoomRatioRange(cameraId);
        Intrinsics.checkNotNull(opticalZoomRatioRange);
        List<Float> list = opticalZoomRatioRange;
        return MathKt.roundToInt((((currentZoomRatio - CollectionsKt.minOrThrow((Iterable<Double>) list)) / (CollectionsKt.maxOrThrow((Iterable<Double>) list) - CollectionsKt.minOrThrow((Iterable<Double>) list))) * iIntValue2) + iIntValue);
    }

    public final double calcZoomStep(double ratio) {
        return Math.log10(ratio) / ((double) ZOOM_MAGNIFICATION_COEFFICIENT);
    }

    private final double calcRatio(int step) {
        return Math.pow(10.0d, step * ZOOM_MAGNIFICATION_COEFFICIENT);
    }
}
