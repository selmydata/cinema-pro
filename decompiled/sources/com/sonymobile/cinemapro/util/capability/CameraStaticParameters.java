package com.sonymobile.cinemapro.util.capability;

import android.graphics.Rect;
import android.hardware.camera2.CameraCharacteristics;
import android.hardware.camera2.CaptureResult;
import android.hardware.camera2.params.StreamConfigurationMap;
import android.media.MediaRecorder;
import android.util.Range;
import android.util.Rational;
import android.util.Size;
import android.view.SurfaceHolder;
import com.sonymobile.camera.device.SomcCameraCharacteristicsKeys;
import com.sonymobile.camera.device.SomcCaptureResultKeys;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.device.CameraParameterConverter;
import com.sonymobile.cinemapro.device.CameraParameters;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class CameraStaticParameters {
    private static final int GAMMA_TYPE_DEFAULT = 0;
    private static final int GAMMA_TYPE_HLG = 1;
    private static final int HYBRID_ZOOM_FALSE = 0;
    private static final int HYBRID_ZOOM_TRUE = 1;
    public static final String SENSOR_NAME1_BEAGLE = "SOI13BS1";
    public static final String SENSOR_NAME1_BLAKISTON = "SOI20BS0";
    public static final String SENSOR_NAME1_PANSY = "LGI05BN1";
    public static final String SENSOR_NAME1_POODLE = "LGI13BS0";
    public static final String SENSOR_NAME1_SNAPPER = "LGI08BS0";
    public static final String SENSOR_NAME2_BEAGLE = "SEM13BS1";
    public static final String SENSOR_NAME2_BLAKISTON = "SOI20BS2";
    public static final String SENSOR_NAME2_PANSY = "CHI05BN1";
    public static final String SENSOR_NAME2_POODLE = "MTM13BS0";
    public static final String SENSOR_NAME2_SNAPPER = "CHI08BS0";
    public static final String SENSOR_NAME_BERNER_PHYSICAL = "SEM12BS9";
    public static final String SENSOR_NAME_CAMINO_PHYSICAL = "LGI12BC0";
    public static final String SENSOR_NAME_CASTORE_PHYSICAL1 = "SEM12BC4";
    public static final String SENSOR_NAME_CASTORE_PHYSICAL2 = "SEM12BC5";
    public static final String SENSOR_NAME_CERVIN_PHYSICAL1 = "SEM12BC1";
    public static final String SENSOR_NAME_CERVIN_PHYSICAL2 = "SEM20BS1";
    public static final String SENSOR_NAME_CERVIN_PHYSICAL3 = "SEM12BS6";
    public static final String SENSOR_NAME_COOPER = "SOS20FW0";
    public static final String SENSOR_NAME_CRESTO_PHYSICAL1 = "SEM12BC6";
    public static final String SENSOR_NAME_CRESTO_PHYSICAL2 = "SEM12BC7";
    public static final String SENSOR_NAME_CRESTO_PHYSICAL3 = "SEM12BC8";
    public static final String SENSOR_NAME_EIGER_PHYSICAL1 = "SEM12BC0";
    public static final String SENSOR_NAME_EIGER_PHYSICAL2 = "SEM20BS0";
    public static final String SENSOR_NAME_EIGER_PHYSICAL3 = "SEM12BS5";
    public static final String SENSOR_NAME_GOBY = "SUN13BS1";
    public static final String SENSOR_NAME_HOHGANT_PHYSICAL1 = "SEM12BC2";
    public static final String SENSOR_NAME_HOHGANT_PHYSICAL2 = "SEM12BS7";
    public static final String SENSOR_NAME_LOHNER_PHYSICAL = "LGI12BS0";
    public static final String SENSOR_NAME_MAUNAKEA_PHYSICAL1 = "SEM52BC0";
    public static final String SENSOR_NAME_MAUNAKEA_PHYSICAL2 = "SEM12BC9";
    public static final String SENSOR_NAME_MILVUS = "SEM12BW0";
    public static final String SENSOR_NAME_MILVUS_PHYSICAL1 = "SEM12BS1";
    public static final String SENSOR_NAME_MILVUS_PHYSICAL2 = "SEM12BS2";
    public static final String SENSOR_NAME_NIEDER_PHYSICAL = "SEM12BS8";
    public static final String SENSOR_NAME_NONE = "";
    public static final String SENSOR_NAME_ROSE = "CHI08BS1";
    public static final String SENSOR_NAME_UNKNOWN = "UNKNOWN";
    public static final String SENSOR_NAME_VOYAGER_PHYSICAL = "SIP12BG0";
    public static final String SENSOR_NAME_VULTURE = "SEM12BW1";
    public static final String SENSOR_NAME_VULTURE_PHYSICAL1 = "SEM12BC3";
    public static final String SENSOR_NAME_VULTURE_PHYSICAL2 = "SEM12BS4";
    private static final String TAG = "CameraStaticParameters";
    private final CameraCharacteristics mCharacteristics;
    private StreamConfigurationMap mStreamConfigurationMap;

    public CameraStaticParameters(CameraCharacteristics cameraCharacteristics) {
        this.mCharacteristics = cameraCharacteristics;
        this.mStreamConfigurationMap = (StreamConfigurationMap) cameraCharacteristics.get(CameraCharacteristics.SCALER_STREAM_CONFIGURATION_MAP);
    }

    private <T> T tryGetCharacteristics(CameraCharacteristics.Key<T> key) {
        try {
            return (T) this.mCharacteristics.get(key);
        } catch (IllegalArgumentException unused) {
            CamLog.m79e("tryGetCharacteristics: Unknown key: " + key.getName());
            return null;
        }
    }

    public Integer getSensorOrientation() {
        Integer num = (Integer) tryGetCharacteristics(CameraCharacteristics.SENSOR_ORIENTATION);
        if (num == null) {
            return 0;
        }
        return num;
    }

    public List<String> getSupportedPowerSaveModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_POWER_SAVE_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                if (i == 0) {
                    arrayList.add("off");
                } else if (i == 1) {
                    arrayList.add(CameraParameters.POWER_SAVING_MODE_LOW_POWER);
                } else if (i == 2) {
                    arrayList.add(CameraParameters.POWER_SAVING_MODE_ULTRA_LOW_POWER);
                }
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedPowerSaveModes() : " + arrayList);
        }
        return arrayList;
    }

    public long getMinExposureTimeLimit() {
        Long l = (Long) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_MIN_EXPOSURE_TIME_LIMIT);
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMinExposureTimeLimit() : " + l);
        }
        if (l == null) {
            return 0L;
        }
        return l.longValue();
    }

    public float getMacroValueForManualFocus() {
        Float fValueOf = (Float) tryGetCharacteristics(CameraCharacteristics.LENS_INFO_MINIMUM_FOCUS_DISTANCE);
        if (fValueOf == null) {
            fValueOf = Float.valueOf(0.0f);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMacroValueForManualFocus() : " + fValueOf);
        }
        return fValueOf.floatValue();
    }

    public boolean isManualFocusSupported() {
        int[] modes = (int[]) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AF_AVAILABLE_MODES);
        if (modes == null) {
            return false;
        }
        for (int mode : modes) {
            if (mode == 0 && getMacroValueForManualFocus() > 0.0f) {
                return true;
            }
        }
        return false;
    }

    public List<String> getSupportedFocusModes() {
        ArrayList arrayList = new ArrayList();
        int[] modes = (int[]) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AF_AVAILABLE_MODES);
        if (modes != null) {
            for (int mode : modes) {
                if (mode == 1) {
                    arrayList.add("auto");
                } else if (mode == 3) {
                    arrayList.add(CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO);
                } else if (mode == 4) {
                    arrayList.add(CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE);
                } else if (mode == 0) {
                    if (getMacroValueForManualFocus() == 0.0f) {
                        arrayList.add(CameraParameters.FOCUS_MODE_FIXED);
                    } else {
                        arrayList.add(CameraParameters.FOCUS_MODE_MANUAL);
                        arrayList.add(CameraParameters.FOCUS_MODE_INFINITY);
                    }
                }
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.add(CameraParameters.FOCUS_MODE_FIXED);
        }
        return arrayList;
    }

    public int getMaxNumFocusAreas() {
        Integer num = (Integer) this.mCharacteristics.get(CameraCharacteristics.CONTROL_MAX_REGIONS_AF);
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMaxNumFocusAreas() : " + num);
        }
        if (num == null) {
            return 0;
        }
        return num.intValue();
    }

    public List<String> getSupportedFocusAreaModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AF_AVAILABLE_REGION_MODES);
        if (iArr == null) {
            return arrayList;
        }
        for (int i : iArr) {
            if (i == 0) {
                arrayList.add(CameraParameters.FOCUS_AREA_CENTER);
            } else if (i == 1) {
                arrayList.add("multi");
            } else if (i == 2) {
                arrayList.add(CameraParameters.FOCUS_AREA_FACE);
            } else if (i == 3) {
                arrayList.add(CameraParameters.FOCUS_AREA_USER);
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedFocusAreaModes() : " + arrayList);
        }
        return arrayList;
    }

    public int getMaxExposureCompensation() {
        Range range = (Range) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AE_COMPENSATION_RANGE);
        return range == null ? 0 : ((Integer) range.getUpper()).intValue();
    }

    public int getMinExposureCompensation() {
        Range range = (Range) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AE_COMPENSATION_RANGE);
        return range == null ? 0 : ((Integer) range.getLower()).intValue();
    }

    public float getExposureCompensationStep() {
        Rational step = (Rational) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AE_COMPENSATION_STEP);
        return step == null ? 1.0f : step.floatValue();
    }

    public List<String> getSupportedAeModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AE_AVAILABLE_MODES);
        int i = 0;
        if (iArr == null) {
            int[] iArr2 = (int[]) this.mCharacteristics.get(CameraCharacteristics.CONTROL_AE_AVAILABLE_MODES);
            if (iArr2 != null) {
                int length = iArr2.length;
                while (i < length) {
                    if (iArr2[i] == 1) {
                        arrayList.add("auto");
                    }
                    i++;
                }
            }
            return arrayList;
        }
        int length2 = iArr.length;
        boolean z = false;
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = false;
        boolean z5 = false;
        while (i < length2) {
            switch (iArr[i]) {
                case 0:
                    z = true;
                    break;
                case 1:
                case 2:
                case 3:
                case 4:
                    z2 = true;
                    break;
                case 5:
                case 6:
                case 7:
                case 8:
                    z3 = true;
                    break;
                case 9:
                case 10:
                case 11:
                case 12:
                    z4 = true;
                    break;
                case 13:
                case 14:
                    z5 = true;
                    break;
            }
            i++;
        }
        if (z) {
            arrayList.add("off");
        }
        if (z2) {
            arrayList.add("auto");
        }
        if (z3) {
            arrayList.add(CameraParameters.AE_MODE_ISO_PRIO);
        }
        if (z4) {
            arrayList.add(CameraParameters.AE_MODE_SHUTTER_PRIO);
        }
        if (z5) {
            arrayList.add(CameraParameters.AE_MODE_SEMI_AUTO);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedAeModes() : " + arrayList);
        }
        return arrayList;
    }

    public List<String> getSupportedWhiteBalance() {
        ArrayList arrayList = new ArrayList();
        int[] modes = (int[]) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AWB_AVAILABLE_MODES);
        if (modes != null) {
            for (int mode : modes) {
                String value = CameraParameterConverter.AwbMode.getApi1Value(mode);
                if (value != null) {
                    arrayList.add(value);
                }
            }
        }
        int[] vendorModes = (int[]) tryGetCharacteristics(
            SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_WB_AVAILABLE_MODES);
        if (vendorModes != null) {
            for (int mode : vendorModes) {
                if (mode == 1) {
                    arrayList.add(CameraParameters.WHITE_BALANCE_CUSTOM1);
                    arrayList.add(CameraParameters.WHITE_BALANCE_CUSTOM2);
                    arrayList.add(CameraParameters.WHITE_BALANCE_CUSTOM3);
                } else if (mode == 2) {
                    arrayList.add(CameraParameters.WHITE_BALANCE_TEMPERATURE1);
                    arrayList.add(CameraParameters.WHITE_BALANCE_TEMPERATURE2);
                    arrayList.add(CameraParameters.WHITE_BALANCE_TEMPERATURE3);
                }
            }
        }
        if (arrayList.isEmpty()) {
            arrayList.add("auto");
        }
        return arrayList;
    }

    public long getMaxShutterSpeed() {
        Range range = (Range) tryGetCharacteristics(CameraCharacteristics.SENSOR_INFO_EXPOSURE_TIME_RANGE);
        if (range == null) {
            range = new Range(0L, 0L);
        }
        return ((Long) range.getUpper()).longValue();
    }

    public long getMinShutterSpeed() {
        Range range = (Range) tryGetCharacteristics(CameraCharacteristics.SENSOR_INFO_EXPOSURE_TIME_RANGE);
        if (range == null) {
            range = new Range(0L, 0L);
        }
        return ((Long) range.getLower()).longValue();
    }

    public long getMaxHdrShutterSpeed() {
        long[] jArr = (long[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SENSOR_INFO_HDR_EXPOSURE_TIME_RANGE);
        if (jArr == null) {
            return getMaxShutterSpeed();
        }
        return jArr[1];
    }

    public long getMinHdrShutterSpeed() {
        long[] jArr = (long[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SENSOR_INFO_HDR_EXPOSURE_TIME_RANGE);
        if (jArr == null) {
            return getMinShutterSpeed();
        }
        return jArr[0];
    }

    private static String flatten(int[] iArr) {
        if (iArr == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < iArr.length; i++) {
            if (i != 0) {
                sb.append(',');
            }
            sb.append(iArr[i]);
        }
        return sb.toString();
    }

    public Range<Integer> getSupportedIsoRange() {
        Range<Integer> range;
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SENSOR_INFO_VIDEO_SENSITIVITY_RANGES);
        if (iArr != null) {
            int i = 0;
            while (true) {
                if (i >= iArr.length) {
                    range = null;
                    break;
                }
                if (iArr[i] == 0 && iArr[i + 1] == 0) {
                    range = new Range<>(Integer.valueOf(iArr[i + 2]), Integer.valueOf(iArr[i + 3]));
                    break;
                }
                i += 4;
            }
        } else {
            range = (Range) this.mCharacteristics.get(CameraCharacteristics.SENSOR_INFO_SENSITIVITY_RANGE);
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedIsoRange(): " + range);
        }
        return range;
    }

    public Range<Integer> getSupportedHdrIsoRange(Boolean bool) {
        Range<Integer> range;
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SENSOR_INFO_VIDEO_SENSITIVITY_RANGES);
        int i = 0;
        if (iArr == null) {
            int[] iArr2 = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SENSOR_INFO_HDR_SENSITIVITY_RANGE);
            if (iArr2 == null) {
                return (Range) this.mCharacteristics.get(CameraCharacteristics.SENSOR_INFO_SENSITIVITY_RANGE);
            }
            if (CamLog.VERBOSE) {
                CamLog.m77d("getSupportedHdrIsoRange(): " + flatten(iArr2));
            }
            return new Range<>(Integer.valueOf(iArr2[0]), Integer.valueOf(iArr2[1]));
        }
        while (true) {
            if (i >= iArr.length) {
                range = null;
                break;
            }
            if (iArr[i] == 1 && iArr[i + 1] == bool.booleanValue()) {
                range = new Range<>(Integer.valueOf(iArr[i + 2]), Integer.valueOf(iArr[i + 3]));
                break;
            }
            i += 4;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedHdrIsoRange(): " + range);
        }
        return range;
    }

    public float getMaxZoomRatio() {
        Float ratio = (Float) tryGetCharacteristics(
            CameraCharacteristics.SCALER_AVAILABLE_MAX_DIGITAL_ZOOM);
        return ratio == null || ratio.floatValue() < 1.0f ? 1.0f : ratio.floatValue();
    }

    public float getWideZoomTargetRatio() {
        Float f = (Float) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SCALER_WIDE_ZOOM_TARGET_RATIO);
        if (CamLog.VERBOSE) {
            CamLog.m77d("getWideZoomTargetRatio() : " + f);
        }
        if (f == null) {
            return 1.0f;
        }
        return f.floatValue();
    }

    private boolean isWbTemperatureSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_WB_AVAILABLE_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                if (i == 2) {
                    return true;
                }
            }
        }
        return false;
    }

    public Range<Float> getSupportedWbTemperatureRange() {
        boolean zIsWbTemperatureSupported = isWbTemperatureSupported();
        Float fValueOf = Float.valueOf(0.0f);
        if (!zIsWbTemperatureSupported) {
            return new Range<>(fValueOf, fValueOf);
        }
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_COLOR_CORRECTION_WB_TEMPERATURE_RANGE);
        if (fArr == null) {
            return new Range<>(fValueOf, fValueOf);
        }
        return new Range<>(Float.valueOf(fArr[0]), Float.valueOf(fArr[1]));
    }

    public Range<Float> getSupportedAwbCompensationAbFloatRange() {
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_GM_RANGE);
        if (fArr == null) {
            return new Range<>(Float.valueOf(0.0f), Float.valueOf(0.0f));
        }
        return new Range<>(Float.valueOf(fArr[0]), Float.valueOf(fArr[1]));
    }

    public Range<Float> getSupportedAwbCompensationGmFloatRange() {
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_GM_RANGE);
        if (fArr == null) {
            return new Range<>(Float.valueOf(0.0f), Float.valueOf(0.0f));
        }
        return new Range<>(Float.valueOf(fArr[2]), Float.valueOf(fArr[3]));
    }

    public int getMaxAwbColorCompensationAb() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_RANGE);
        if (iArr == null) {
            return 0;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMaxAwbColorCompensationAb() : " + iArr[1]);
        }
        return iArr[1];
    }

    public int getMinAwbColorCompensationAb() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_AB_RANGE);
        if (iArr == null) {
            return 0;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMinAwbColorCompensationAb() : " + iArr[0]);
        }
        return iArr[0];
    }

    public int getMaxAwbColorCompensationGm() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_GM_RANGE);
        if (iArr == null) {
            return 0;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMaxAwbColorCompensationGm() : " + iArr[1]);
        }
        return iArr[1];
    }

    public int getMinAwbColorCompensationGm() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AWB_COLOR_COMPENSATION_GM_RANGE);
        if (iArr == null) {
            return 0;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getMinAwbColorCompensationGm() : " + iArr[0]);
        }
        return iArr[0];
    }

    public boolean isAwbLockSupported() {
        Boolean bool = (Boolean) tryGetCharacteristics(CameraCharacteristics.CONTROL_AE_LOCK_AVAILABLE);
        if (bool == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("isAwbLockSupported() : " + bool.booleanValue());
        }
        return bool.booleanValue();
    }

    public boolean isSceneDetectionSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_SCENE_DETECT_MODE);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isSceneDetectionSupported() : " + (iArr.length == 2);
            CamLog.m77d(strArr);
        }
        return iArr.length == 2;
    }

    public boolean isConditionDetectionSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_CONDITION_DETECT_MODE);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isConditionDetectionSupported() : " + (iArr.length == 2);
            CamLog.m77d(strArr);
        }
        return iArr.length == 2;
    }

    public int getMaxNumDetectedFaces() {
        Integer count = (Integer) tryGetCharacteristics(
            CameraCharacteristics.STATISTICS_INFO_MAX_FACE_COUNT);
        return count == null ? 0 : count.intValue();
    }

    public boolean isFaceDetectionAvailable() {
        int[] modes = (int[]) tryGetCharacteristics(
            CameraCharacteristics.STATISTICS_INFO_AVAILABLE_FACE_DETECT_MODES);
        return modes != null && modes.length > 1 && getMaxNumDetectedFaces() > 0;
    }

    public boolean isSmileDetectionAvailable() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_FACE_SMILE_SCORES_MODE);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isSmileDetectionAvailable() : " + (iArr.length == 2);
            CamLog.m77d(strArr);
        }
        return iArr.length == 2;
    }

    public boolean isObjectTrackingSupported() {
        Boolean bool = (Boolean) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_OBJECT_TRACKING);
        if (bool == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("isObjectTrackingSupported() : " + bool.booleanValue());
        }
        return bool.booleanValue();
    }

    public boolean isTrackingFocusDuringLockSupported() {
        Boolean bool = (Boolean) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_TRACKING_FOCUS_DURING_LOCK);
        if (bool == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("isTrackingFocusDuringLockSupported() : " + bool.booleanValue());
        }
        return bool.booleanValue();
    }

    public boolean isLogicalMultiCameraOpticalZoomSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_LOGICAL_MULTI_CAMERA_AVAILABLE_MODES);
        if (iArr == null) {
            return false;
        }
        for (int i : iArr) {
            if (i == 1) {
                return true;
            }
        }
        return false;
    }

    public List<Rect> getSupportedPreviewSizes() {
        ArrayList arrayList = new ArrayList();
        if (this.mStreamConfigurationMap == null) {
            return arrayList;
        }
        Size[] outputSizes = this.mStreamConfigurationMap.getOutputSizes(SurfaceHolder.class);
        if (outputSizes == null) {
            return arrayList;
        }
        for (Size size : outputSizes) {
            arrayList.add(new Rect(0, 0, size.getWidth(), size.getHeight()));
        }
        return arrayList;
    }

    public List<int[]> getSupportedPreviewFpsRange() {
        ArrayList arrayList = new ArrayList();
        Range[] ranges = (Range[]) tryGetCharacteristics(
            CameraCharacteristics.CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES);
        if (ranges == null) {
            return arrayList;
        }
        for (Range range : ranges) {
            arrayList.add(new int[] {
                ((Integer) range.getLower()).intValue(),
                ((Integer) range.getUpper()).intValue()
            });
        }
        return arrayList;
    }

    public List<Float> getSupportedSonyFocalLength() {
        ArrayList arrayList = new ArrayList();
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_LENS_AVAILABLE_FOCAL_LENGTHS);
        if (fArr != null) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("focalLength: " + Arrays.toString(fArr));
            }
            for (float f : fArr) {
                arrayList.add(Float.valueOf(f));
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    public List<String> getSupportedMultiFrameHdrModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_VIDEO_MULTI_FRAME_HDR_MODES);
        if (iArr == null) {
            return arrayList;
        }
        for (int i : iArr) {
            if (i == 0) {
                arrayList.add("off");
            } else if (i == 1) {
                arrayList.add(CameraParameters.VIDEO_MULTI_FRAME_HDR_MODE_ON);
            }
        }
        return arrayList;
    }

    public List<Float> getSupportedAndroidFocalLength() {
        ArrayList arrayList = new ArrayList();
        float[] focalLengths = (float[]) tryGetCharacteristics(
            CameraCharacteristics.LENS_INFO_AVAILABLE_FOCAL_LENGTHS);
        if (focalLengths != null) {
            for (float focalLength : focalLengths) {
                if (focalLength > 0.0f) {
                    arrayList.add(Float.valueOf(focalLength));
                }
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    public Rect getActiveArraySize() {
        Rect rect = (Rect) tryGetCharacteristics(CameraCharacteristics.SENSOR_INFO_ACTIVE_ARRAY_SIZE);
        if (rect == null) {
            rect = new Rect(0, 0, 0, 0);
        }
        rect.offsetTo(0, 0);
        return rect;
    }

    public int getLensFacing() {
        Integer facing = (Integer) tryGetCharacteristics(
            CameraCharacteristics.LENS_FACING);
        return facing == null ? CameraCharacteristics.LENS_FACING_BACK : facing.intValue();
    }

    public String getSensorName() {
        String str = (String) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_INFO_SENSOR_NAME);
        if (str == null) {
            str = "";
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSensorName() : " + str);
        }
        return str;
    }

    public List<String> getSupportedUsecases() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_USECASES);
        if (iArr != null) {
            for (int i : iArr) {
                arrayList.add(CameraParameterConverter.Usecase.getApi1Value(i));
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedUsecases() : " + Arrays.toString(iArr));
        }
        return arrayList;
    }

    public boolean isVagueControlModeSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_VAGUE_CONTROL_MODES);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isVagueControlModeSupported() : " + (iArr.length == 2);
            CamLog.m77d(strArr);
        }
        return iArr.length == 2;
    }

    public boolean isHighQualitySnapshotModeSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_HIGH_QUALITY_SNAPSHOT_MODES);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isHighQualitySnapshotModeSupported() : " + (iArr.length == 2);
            CamLog.m77d(strArr);
        }
        return iArr.length == 2;
    }

    public List<String> getVideoStabilizationModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_VIDEO_STABILIZATION_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                if (i == 0) {
                    arrayList.add("off");
                } else if (i == 1) {
                    arrayList.add("on");
                } else if (i == 2) {
                    arrayList.add(CameraParameters.VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE);
                }
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getVideoStabilizationModeSupported() : " + arrayList);
        }
        return arrayList;
    }

    public List<String> getSupportedOpticalStabilization() {
        ArrayList arrayList = new ArrayList();
        arrayList.add("off");
        int[] iArr = (int[]) tryGetCharacteristics(CameraCharacteristics.LENS_INFO_AVAILABLE_OPTICAL_STABILIZATION);
        if (iArr != null) {
            for (int i : iArr) {
                if (i == 1) {
                    arrayList.add("on");
                }
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedOpticalStabilization() : " + arrayList);
        }
        return arrayList;
    }

    public boolean isOisEisSyncSupported() {
        Boolean bool = (Boolean) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_OIS_EIS_SYNC);
        if (bool == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("isOisEisSyncSupported() : " + bool);
        }
        return bool.booleanValue();
    }

    public boolean isSuperSlowModeSupported() {
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_SUPER_SLOW_MODES);
        if (iArr == null) {
            return false;
        }
        if (CamLog.VERBOSE) {
            String[] strArr = new String[1];
            strArr[0] = "isSuperSlowModeSupported() : " + (iArr.length == 3);
            CamLog.m77d(strArr);
        }
        return iArr.length == 3;
    }

    public List<VideoConfigurationMap> getSupportedVideoConfigurationMap() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SCALER_AVAILABLE_VIDEO_STREAM_CONFIGURATION_MAP);
        if (iArr != null && iArr.length % 6 == 0) {
            for (int i = 0; i < iArr.length; i += 6) {
                if (iArr[i] != 35) {
                    CamLog.m79e("videoConfigurations[i] != ImageFormat.YUV_420_888");
                } else {
                    VideoConfigurationMap videoConfigurationMap = new VideoConfigurationMap(iArr[i + 1], iArr[i + 2], iArr[i + 3], iArr[i + 4], iArr[i + 5]);
                    arrayList.add(videoConfigurationMap);
                    if (CamLog.VERBOSE) {
                        CamLog.m77d("getSupportedVideoConfigurationMap() : (width, height, fps_min, fps_max, functions) = " + videoConfigurationMap);
                    }
                }
            }
        }
        return arrayList;
    }

    public List<HighSpeedVideoConfiguration> getHighSpeedVideoConfiguration() {
        ArrayList arrayList = new ArrayList();
        if (this.mStreamConfigurationMap == null) {
            return arrayList;
        }
        Size[] sizes = this.mStreamConfigurationMap.getHighSpeedVideoSizes();
        if (sizes == null) {
            return arrayList;
        }
        for (Size size : sizes) {
            Range<Integer>[] ranges =
                this.mStreamConfigurationMap.getHighSpeedVideoFpsRangesFor(size);
            if (ranges == null) {
                continue;
            }
            for (Range<Integer> range : ranges) {
                arrayList.add(new HighSpeedVideoConfiguration(
                    size.getWidth(), size.getHeight(),
                    range.getLower().intValue(), range.getUpper().intValue()));
            }
        }
        return arrayList;
    }

    public boolean isVideoHdrSupported() {
        Iterator<VideoConfigurationMap> it = getSupportedVideoConfigurationMap().iterator();
        while (it.hasNext()) {
            if ((it.next().functions & 4) != 0) {
                return true;
            }
        }
        return false;
    }

    public List<VideoConfiguration> getSupportedSteadyShotConfiguration(VideoHdr videoHdr, MfHdrMode mfHdrMode) {
        ArrayList arrayList = new ArrayList();
        int i = videoHdr == VideoHdr.HDR_ON ? 4 : 0;
        int i2 = mfHdrMode == MfHdrMode.ON ? 8 : 0;
        for (VideoConfigurationMap videoConfigurationMap : getSupportedVideoConfigurationMap()) {
            if ((videoConfigurationMap.functions & 1) != 0 && (videoConfigurationMap.functions & 4) == i && (videoConfigurationMap.functions & 8) == i2) {
                VideoConfiguration videoConfiguration = new VideoConfiguration(videoConfigurationMap.width, videoConfigurationMap.height, 0, videoConfigurationMap.fpsMax);
                arrayList.add(videoConfiguration);
                if (CamLog.VERBOSE) {
                    CamLog.m77d("getSupportedSteadyShotConfiguration(videoHdr: " + videoHdr + ", mfHdrMode: " + mfHdrMode + ") : (width, height, frameNum, fps) = " + videoConfiguration);
                }
            }
        }
        return arrayList;
    }

    public List<VideoConfiguration> getSupportedIntelligentActiveConfiguration(VideoHdr videoHdr, MfHdrMode mfHdrMode) {
        ArrayList arrayList = new ArrayList();
        int i = videoHdr == VideoHdr.HDR_ON ? 4 : 0;
        int i2 = mfHdrMode == MfHdrMode.ON ? 8 : 0;
        for (VideoConfigurationMap videoConfigurationMap : getSupportedVideoConfigurationMap()) {
            if ((videoConfigurationMap.functions & 2) != 0 && (videoConfigurationMap.functions & 4) == i && (videoConfigurationMap.functions & 8) == i2) {
                VideoConfiguration videoConfiguration = new VideoConfiguration(videoConfigurationMap.width, videoConfigurationMap.height, 0, videoConfigurationMap.fpsMax);
                arrayList.add(videoConfiguration);
                if (CamLog.VERBOSE) {
                    CamLog.m77d("getSupportedIntelligentActiveConfiguration(videoHdr: " + videoHdr + ", mfHdrMode: " + mfHdrMode + ") : (width, height, frameNum, fps) = " + videoConfiguration);
                }
            }
        }
        return arrayList;
    }

    public List<String> getSupportedLooks() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_CINEMA_PROFILES);
        if (iArr == null) {
            return arrayList;
        }
        for (int i : iArr) {
            switch (i) {
                case 0:
                    arrayList.add("off");
                    break;
                case 1:
                    arrayList.add(CameraParameters.LOOK_01);
                    break;
                case 2:
                    arrayList.add(CameraParameters.LOOK_02);
                    break;
                case 3:
                    arrayList.add(CameraParameters.LOOK_03);
                    break;
                case 4:
                    arrayList.add(CameraParameters.LOOK_04);
                    break;
                case 5:
                    arrayList.add(CameraParameters.LOOK_05);
                    break;
                case 6:
                    arrayList.add(CameraParameters.LOOK_06);
                    break;
                case 7:
                    arrayList.add(CameraParameters.LOOK_07);
                    break;
                case 8:
                    arrayList.add(CameraParameters.LOOK_08);
                    break;
                case 9:
                    arrayList.add(CameraParameters.LOOK_09);
                    break;
                case 10:
                    arrayList.add(CameraParameters.LOOK_10);
                    break;
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedLooks() : " + arrayList);
        }
        return arrayList;
    }

    public List<MinimumDurationConfiguration> getHighSpeedMinimumFrameDuration() {
        ArrayList arrayList = new ArrayList();
        long[] jArr = (long[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SCALER_AVAILABLE_HIGH_SPEED_MIN_FRAME_DURATIONS);
        if (jArr != null && jArr.length % 4 == 0) {
            for (int i = 0; i < jArr.length; i += 4) {
                if (jArr[i] == 35) {
                    arrayList.add(new MinimumDurationConfiguration((int) jArr[i + 1], (int) jArr[i + 2], jArr[i + 3]));
                }
            }
        }
        return arrayList;
    }

    public List<MinimumDurationConfiguration> getMinimumFrameDuration() {
        ArrayList arrayList = new ArrayList();
        if (this.mStreamConfigurationMap == null) {
            return arrayList;
        }
        Size[] outputSizes = this.mStreamConfigurationMap.getOutputSizes(MediaRecorder.class);
        if (outputSizes == null) {
            return arrayList;
        }
        for (Size size : outputSizes) {
            arrayList.add(new MinimumDurationConfiguration(
                size.getWidth(), size.getHeight(),
                this.mStreamConfigurationMap.getOutputMinFrameDuration(
                    MediaRecorder.class, size)));
        }
        return arrayList;
    }

    public long getMaxFrameDuration() {
        Long l = (Long) tryGetCharacteristics(CameraCharacteristics.SENSOR_INFO_MAX_FRAME_DURATION);
        if (l == null) {
            l = 0L;
        }
        return l.longValue();
    }

    public boolean isMeteredManualSupported() {
        boolean z;
        Iterator<CaptureResult.Key<?>> it = this.mCharacteristics.getAvailableCaptureResultKeys().iterator();
        while (true) {
            if (!it.hasNext()) {
                z = false;
                break;
            }
            if (it.next().getName().equals(SomcCaptureResultKeys.SONYMOBILE_SENSOR_PROPER_EXPOSURE_GAP.getName())) {
                z = true;
                break;
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("isMeteredManualSupported() : " + z);
        }
        return z;
    }

    public Integer getHistogramBucketCount() {
        Integer num = (Integer) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_HISTOGRAM_BUCKET_COUNT);
        if (num == null) {
            return 0;
        }
        return num;
    }

    public Integer getMaxHistogramCount() {
        Integer num = (Integer) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_MAX_HISTOGRAM_COUNT);
        if (num == null) {
            return 0;
        }
        return num;
    }

    public List<String> getSupportedHistogramModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_HISTOGRAM_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                arrayList.add(CameraParameterConverter.Histogram.getApi1Value(i));
            }
        }
        return arrayList;
    }

    public List<Float> getSupportedApertures() {
        ArrayList arrayList = new ArrayList();
        float[] fArr = (float[]) tryGetCharacteristics(CameraCharacteristics.LENS_INFO_AVAILABLE_APERTURES);
        if (fArr != null) {
            for (float f : fArr) {
                arrayList.add(Float.valueOf(f));
            }
        }
        Collections.sort(arrayList);
        return arrayList;
    }

    public List<Float> getOpticalZoomRatioRange() {
        ArrayList arrayList = new ArrayList();
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_SCALER_OPTICAL_ZOOM_RATIO_RANGES);
        if (fArr != null) {
            for (float f : fArr) {
                arrayList.add(Float.valueOf(f));
            }
        }
        return arrayList;
    }

    public Range<Float> getHybridZoomRatioRange() {
        float[] fArr = (float[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_HYBRID_ZOOM_RATIO_RANGE);
        if (fArr == null || fArr.length < 2) {
            return new Range<>(Float.valueOf(0.0f), Float.valueOf(0.0f));
        }
        return new Range<>(Float.valueOf(fArr[0]), Float.valueOf(fArr[1]));
    }

    public List<String> getSupportedDistortionCorrection() {
        ArrayList arrayList = new ArrayList();
        arrayList.add("off");
        int[] iArr = (int[]) tryGetCharacteristics(CameraCharacteristics.DISTORTION_CORRECTION_AVAILABLE_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                if (i == 1) {
                    arrayList.add(CameraParameters.DISTORTION_CORRECTION_FAST);
                }
            }
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("getSupportedDistortionCorrection() : " + arrayList);
        }
        return arrayList;
    }

    public List<String> getSupportedPeakingModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_STATISTICS_INFO_AVAILABLE_PEAKING_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                arrayList.add(CameraParameterConverter.PeakingMode.getApi1Value(i));
            }
        }
        return arrayList;
    }

    public List<String> getSupportedSensitivitySmoothingModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_VIDEO_SENSITIVITY_SMOOTHING_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                arrayList.add(CameraParameterConverter.SensitivitySmoothingMode.getApi1Value(i));
            }
        }
        return arrayList;
    }

    public List<String> getSupportedHybridZoomModes() {
        ArrayList arrayList = new ArrayList();
        int[] iArr = (int[]) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_HYBRID_ZOOM_MODES);
        if (iArr != null) {
            for (int i : iArr) {
                arrayList.add(CameraParameterConverter.HybridZoomMode.getApi1Value(i));
            }
        }
        return arrayList;
    }

    public long getHybridZoomMinFrameDuration() {
        Long l = (Long) tryGetCharacteristics(SomcCameraCharacteristicsKeys.SONYMOBILE_CONTROL_AVAILABLE_HYBRID_ZOOM_MIN_FRAME_DURATION);
        if (l == null) {
            l = 0L;
        }
        return l.longValue();
    }
}
