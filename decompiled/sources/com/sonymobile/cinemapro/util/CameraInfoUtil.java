package com.sonymobile.cinemapro.util;

import android.util.Range;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.util.capability.CameraSensorInfo;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.internal.Intrinsics;

/* JADX INFO: compiled from: CameraInfoUtil.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0002\n\u0002\u0010%\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0004\bÆ\u0002\u0018\u00002\u00020\u0001:\u0001\u001bB\u0007\b\u0002¢\u0006\u0002\u0010\u0002J\u0018\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\b2\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0012\u0010\u000b\u001a\u0004\u0018\u00010\f2\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0014\u0010\r\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004H\u0002J\u0017\u0010\u000e\u001a\u0004\u0018\u00010\t2\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u000fJ\u0017\u0010\u0010\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0012J\u0017\u0010\u0013\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0012J\u0017\u0010\u0014\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0012J\u0017\u0010\u0015\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0012J\u0017\u0010\u0016\u001a\u0004\u0018\u00010\u00112\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u0012J\u0010\u0010\u0017\u001a\u00020\u00182\u0006\u0010\n\u001a\u00020\u0005H\u0007J\u0017\u0010\u0019\u001a\u0004\u0018\u00010\u00182\u0006\u0010\n\u001a\u00020\u0005H\u0007¢\u0006\u0002\u0010\u001aR\u001a\u0010\u0003\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00060\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001c"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/CameraInfoUtil;", "", "()V", "INFO_LIST", "", "Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;", "Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;", "getApertures", "", "", "mode", "getCameraId", "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;", "getCameraInfo", "getFocalLength", "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Float;", "getFocalLengthResId", "", "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Integer;", "getLensResId", "getMaxFocalLength", "getMinFocalLength", "getPriorityNum", "isCapturingModeSupported", "", "isHybridZoomSupported", "(Lcom/sonymobile/cinemapro/configuration/parameters/CapturingMode;)Ljava/lang/Boolean;", "SensorInfo", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public final class CameraInfoUtil {
    public static final CameraInfoUtil INSTANCE = new CameraInfoUtil();
    private static final Map<CapturingMode, SensorInfo> INFO_LIST = new LinkedHashMap();

    private CameraInfoUtil() {
    }

    @JvmStatic
    public static final CameraInfo.CameraId getCameraId(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getCameraId();
        }
        return null;
    }

    @JvmStatic
    public static final Float getFocalLength(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return Float.valueOf(sensorInfo.getFocalLength());
        }
        return null;
    }

    @JvmStatic
    public static final Integer getLensResId(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getLensResId();
        }
        return null;
    }

    @JvmStatic
    public static final Integer getFocalLengthResId(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getFocalLengthResId();
        }
        return null;
    }

    @JvmStatic
    public static final Integer getPriorityNum(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getPriorityNum();
        }
        return null;
    }

    @JvmStatic
    public static final List<Float> getApertures(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getApertures();
        }
        return null;
    }

    @JvmStatic
    public static final Integer getMinFocalLength(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getMinFocalLength();
        }
        return null;
    }

    @JvmStatic
    public static final Integer getMaxFocalLength(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return sensorInfo.getMaxFocalLength();
        }
        return null;
    }

    @JvmStatic
    public static final boolean isCapturingModeSupported(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        return PlatformCapability.isCameraIdSupported(getCameraId(mode)) && getFocalLength(mode) != null;
    }

    @JvmStatic
    public static final Boolean isHybridZoomSupported(CapturingMode mode) {
        Intrinsics.checkNotNullParameter(mode, "mode");
        SensorInfo sensorInfo = INSTANCE.getCameraInfo().get(mode);
        if (sensorInfo != null) {
            return Boolean.valueOf(sensorInfo.getIsHybridZoomSupported());
        }
        return null;
    }

    private final Map<CapturingMode, SensorInfo> getCameraInfo() {
        float fFloatValue;
        if (INFO_LIST.size() == 0) {
            CameraInfo.CameraId[] cameraIdArrValues = CameraInfo.CameraId.values();
            int length = cameraIdArrValues.length;
            int i = 0;
            int i2 = 0;
            int i3 = 0;
            while (i2 < length) {
                CameraInfo.CameraId cameraId = cameraIdArrValues[i2];
                if (cameraId != CameraInfo.CameraId.EXTERNAL) {
                    if (PlatformCapability.isCameraIdSupported(cameraId)) {
                        List<Float> supportedFocalLength = PlatformCapability.getSupportedFocalLength(cameraId);
                        Range<Float> hybridZoomRatioRange = PlatformCapability.getHybridZoomRatioRange(cameraId);
                        String sensorName = PlatformCapability.getSensorName(cameraId);
                        Intrinsics.checkNotNullExpressionValue(sensorName, "getSensorName(...)");
                        List<CameraSensorInfo.Info> info = CameraSensorInfo.getInfo(sensorName);
                        Intrinsics.checkNotNull(info);
                        int size = info.size();
                        int i4 = i;
                        while (i4 < size) {
                            CameraSensorInfo.Info info2 = info.get(i4);
                            if (PlatformCapability.isHybridZoomSupported(cameraId)) {
                                Float f = supportedFocalLength.get(i);
                                Intrinsics.checkNotNullExpressionValue(f, "get(...)");
                                fFloatValue = f.floatValue();
                            } else {
                                if (i4 >= supportedFocalLength.size()) {
                                    break;
                                }
                                Float f2 = supportedFocalLength.get(i4);
                                Intrinsics.checkNotNullExpressionValue(f2, "get(...)");
                                fFloatValue = f2.floatValue();
                            }
                            INFO_LIST.put(CapturingMode.values()[i3], new SensorInfo(cameraId, fFloatValue, Integer.valueOf(info2.getFocalLengthResId()), Integer.valueOf(info2.getLensResId()), info2.getApertures(), Integer.valueOf(info2.getMinFocalLength()), Integer.valueOf(info2.getMaxFocalLength()), Integer.valueOf(info2.getPriorityNum()), Integer.valueOf(info2.getMinFocalLength()).equals(Integer.valueOf((int) (((Number) hybridZoomRatioRange.getLower()).floatValue() * info.get(i).getMinFocalLength())))));
                            i3++;
                            i4++;
                            cameraIdArrValues = cameraIdArrValues;
                            length = length;
                            size = size;
                            info = info;
                            supportedFocalLength = supportedFocalLength;
                            i = 0;
                        }
                    } else {
                        i3++;
                    }
                }
                i2++;
                cameraIdArrValues = cameraIdArrValues;
                length = length;
                i = 0;
            }
        }
        return INFO_LIST;
    }

    /* JADX INFO: compiled from: CameraInfoUtil.kt */
    @Metadata(m88d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\b\u0010\u0018\u00002\u00020\u0001B_\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0007\u0012\u000e\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\n\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0007\u0012\b\u0010\f\u001a\u0004\u0018\u00010\u0007\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u0007\u0012\u0006\u0010\u000e\u001a\u00020\u000f¢\u0006\u0002\u0010\u0010R\u0019\u0010\t\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0016R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u001aR\u0015\u0010\b\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u001b\u0010\u0018R\u0015\u0010\f\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u001c\u0010\u0018R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u001d\u0010\u0018R\u0015\u0010\r\u001a\u0004\u0018\u00010\u0007¢\u0006\n\n\u0002\u0010\u0019\u001a\u0004\b\u001e\u0010\u0018¨\u0006\u001f"}, m89d2 = {"Lcom/sonymobile/cinemapro/util/CameraInfoUtil$SensorInfo;", "", "cameraId", "Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;", "focalLength", "", "focalLengthResId", "", "lensResId", "apertures", "", "minFocalLength", "maxFocalLength", "priorityNum", "isHybridZoomSupported", "", "(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;FLjava/lang/Integer;Ljava/lang/Integer;Ljava/util/List;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Integer;Z)V", "getApertures", "()Ljava/util/List;", "getCameraId", "()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;", "getFocalLength", "()F", "getFocalLengthResId", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "()Z", "getLensResId", "getMaxFocalLength", "getMinFocalLength", "getPriorityNum", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public static final class SensorInfo {
        private final List<Float> apertures;
        private final CameraInfo.CameraId cameraId;
        private final float focalLength;
        private final Integer focalLengthResId;
        private final boolean isHybridZoomSupported;
        private final Integer lensResId;
        private final Integer maxFocalLength;
        private final Integer minFocalLength;
        private final Integer priorityNum;

        public SensorInfo(CameraInfo.CameraId cameraId, float f, Integer num, Integer num2, List<Float> list, Integer num3, Integer num4, Integer num5, boolean z) {
            Intrinsics.checkNotNullParameter(cameraId, "cameraId");
            this.cameraId = cameraId;
            this.focalLength = f;
            this.focalLengthResId = num;
            this.lensResId = num2;
            this.apertures = list;
            this.minFocalLength = num3;
            this.maxFocalLength = num4;
            this.priorityNum = num5;
            this.isHybridZoomSupported = z;
        }

        public final CameraInfo.CameraId getCameraId() {
            return this.cameraId;
        }

        public final float getFocalLength() {
            return this.focalLength;
        }

        public final Integer getFocalLengthResId() {
            return this.focalLengthResId;
        }

        public final Integer getLensResId() {
            return this.lensResId;
        }

        public final List<Float> getApertures() {
            return this.apertures;
        }

        public final Integer getMinFocalLength() {
            return this.minFocalLength;
        }

        public final Integer getMaxFocalLength() {
            return this.maxFocalLength;
        }

        public final Integer getPriorityNum() {
            return this.priorityNum;
        }

        /* JADX INFO: renamed from: isHybridZoomSupported, reason: from getter */
        public final boolean getIsHybridZoomSupported() {
            return this.isHybridZoomSupported;
        }
    }
}
