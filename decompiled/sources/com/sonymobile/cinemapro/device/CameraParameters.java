package com.sonymobile.cinemapro.device;

import android.graphics.Rect;
import android.util.Range;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.configuration.parameters.MfHdrMode;
import com.sonymobile.cinemapro.configuration.parameters.VideoHdr;
import com.sonymobile.cinemapro.configuration.parameters.VideoSize;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CameraParameters {
    public static final String AE_MODE_AUTO = "auto";
    public static final String AE_MODE_ISO_PRIO = "iso-prio";
    public static final String AE_MODE_OFF = "off";
    public static final String AE_MODE_SEMI_AUTO = "semi-auto";
    public static final String AE_MODE_SHUTTER_PRIO = "shutter-prio";
    public static final String AE_REGION_MODE_MULTI = "multi";
    public static final String AE_REGION_MODE_SPOT = "spot";
    private static final String DEFAULT_AE_MODE = "off";
    private static final String DEFAULT_AE_REGION_MODE = "multi";
    private static final String DEFAULT_AF_AREA = "center";
    private static final String DEFAULT_AF_MODE = "auto";
    private static final Float DEFAULT_APERTURE;
    private static final int DEFAULT_AWB_COLOR_COMPENSATION_AB = 0;
    private static final int DEFAULT_AWB_COLOR_COMPENSATION_GM = 0;
    private static final boolean DEFAULT_AWB_LOCK = false;
    private static final String DEFAULT_DISTORTION_CORRECTION = "off";
    private static final int DEFAULT_EXPOSURE_COMPENSATION = 0;
    private static final long DEFAULT_EXPOSURE_TIME_LIMIT = 0;
    private static final float DEFAULT_FOCUS_RANGE;
    private static final List<Rect> DEFAULT_FOCUS_RECTS;
    private static final String DEFAULT_HIGH_QUALITY_SNAPSHOT_MODE = "off";
    private static final String DEFAULT_HISTOGRAM = "off";
    private static final String DEFAULT_HYBRID_ZOOM = "off";
    private static final int DEFAULT_ISO = 50;
    private static final int DEFAULT_JPEG_QUALITY = 19;
    private static final String DEFAULT_LOOK = "off";
    private static final int DEFAULT_MAX_PREVIEW_FPS = 30;
    private static final int DEFAULT_MIN_PREVIEW_FPS = 0;
    private static final String DEFAULT_OPTICAL_STABILIZATION = "off";
    private static final String DEFAULT_PEAKING = "off";
    private static final String DEFAULT_PEAKING_COLOR = "peaking-color-white";
    private static final String DEFAULT_POWER_MODE = "off";
    private static final Range<Integer> DEFAULT_PREVIEW_FPS_RANGE;
    private static final int DEFAULT_ROTATION = 0;
    private static final long DEFAULT_SHUTTER_SPEED = 4000000;
    private static final String DEFAULT_USECASE = "usecase_video";
    private static final String DEFAULT_VAGUE_CONTROL_MODE = "off";
    private static final String DEFAULT_VIDEO_SENSITIVITY_SMOOTHING = "off";
    private static final String DEFAULT_VIDEO_STABILIZATION_MODE = "intelligent_active";
    private static final String DEFAULT_WHITE_BALANCE = "off";
    public static final float DEFAULT_ZOOM_RATIO = 0.0f;
    public static final String DISTORTION_CORRECTION_FAST = "fast";
    public static final String DISTORTION_CORRECTION_OFF = "off";
    public static final String FOCUS_AREA_CENTER = "center";
    public static final String FOCUS_AREA_FACE = "face";
    public static final String FOCUS_AREA_MULTI = "multi";
    public static final String FOCUS_AREA_USER = "user";
    public static final String FOCUS_MODE_AUTO = "auto";
    public static final String FOCUS_MODE_CONTINUOUS_PICTURE = "continuous-picture";
    public static final String FOCUS_MODE_CONTINUOUS_VIDEO = "continuous-video";
    public static final String FOCUS_MODE_FIXED = "fixed";
    public static final String FOCUS_MODE_INFINITY = "infinity";
    public static final String FOCUS_MODE_MANUAL = "manual";
    public static final int FOCUS_REGION_WEIGHT = 1;
    public static final String HIGH_QUALITY_SNAPSHOT_MODE_AUTO = "auto";
    public static final String HIGH_QUALITY_SNAPSHOT_MODE_OFF = "off";
    public static final String HISTOGRAM_LUMINANCE = "luminance";
    public static final String HISTOGRAM_OFF = "off";
    public static final String HISTOGRAM_RGB = "rgb";
    public static final String HYBRID_ZOOM_AUTO = "auto";
    public static final String HYBRID_ZOOM_OFF = "off";
    public static final String KEY_ACTIVE_ARRAY_SIZE = "active-array-size";
    public static final String KEY_APERTURE = "aperture";
    public static final String KEY_AWB_LOCK = "awb-lock";
    public static final String KEY_DISTORTION_CORRECTION = "distortion-correction";
    public static final String KEY_EXPOSURE_COMPENSATION_STEP = "exposure-compensation-step";
    public static final String KEY_EX_AE_MODE = "sony-ae-mode";
    public static final String KEY_EX_AE_REGION_MODE = "sony-ae-region-mode";
    public static final String KEY_EX_ANDROID_SUPPORTED_FOCAL_LENGTHS = "android-focal-length-values";
    public static final String KEY_EX_AWB_COMPENSATION_AB = "sony-awb-compensation-ab";
    public static final String KEY_EX_AWB_COMPENSATION_CUSTOM_GM = "sony-awb-compensation-custom-gm";
    public static final String KEY_EX_AWB_COMPENSATION_GM = "sony-awb-compensation-gm";
    public static final String KEY_EX_FOCAL_LENGTH = "focal-length";
    public static final String KEY_EX_FOCUS_AREA = "sony-focus-area";
    public static final String KEY_EX_HISTOGRAM = "sony-cinema-histogram";
    public static final String KEY_EX_HISTOGRAM_BUCKET_COUNT = "sony-cinema-histogram-bucket-count";
    public static final String KEY_EX_HISTOGRAM_SUPPORTED = "sony-cinema-histogram-values";
    public static final String KEY_EX_HYBRID_ZOOM = "sony-cinema-hybrid-zoom";
    public static final String KEY_EX_HYBRID_ZOOM_MIN_FRAME_DURATION = "sony-hybrid-zoom-minimum-frame-duration";
    public static final String KEY_EX_HYBRID_ZOOM_SUPPORTED_RATIO_RANGE = "sony-hybrid-zoom-ratio-range-values";
    public static final String KEY_EX_INTELLIGENT_ACTIVE_CONFIGURATION = "sony-vs-intelligent-active-config";
    public static final String KEY_EX_INTELLIGENT_ACTIVE_HDR_CONFIGURATION = "sony-vs-intelligent-active-hdr-config";
    public static final String KEY_EX_INTELLIGENT_ACTIVE_HDR_MFHDR_CONFIGURATION = "sony-vs-intelligent-active-hdr-mfhdr-config";
    public static final String KEY_EX_INTELLIGENT_ACTIVE_MFHDR_CONFIGURATION = "sony-vs-intelligent-active-mfhdr-config";
    public static final String KEY_EX_LOGICAL_MULTI_CAMERA_OPTICAL_ZOOM_SUPPORTED = "sony-logical-multi-camera-optical-zoom-supported";
    public static final String KEY_EX_MANUAL_FOCUS = "sony-manual-focus";
    public static final String KEY_EX_MANUAL_FOCUS_FOR_MACRO = "sony-manual-focus-for-macro";
    public static final String KEY_EX_MANUAL_ISO_SUPPORTED_SIZES = "sony-manual-iso-size-values";
    public static final String KEY_EX_MAX_AWB_COMPENSATION_AB = "sony-max-awb-compensation-ab";
    public static final String KEY_EX_MAX_AWB_COMPENSATION_GM = "sony-max-awb-compensation-gm";
    public static final String KEY_EX_MAX_HISTOGRAM_COUNT = "sony-cinema-max-histogram-count";
    public static final String KEY_EX_METERED_MANUAL_SUPPORTED = "sony-metered-manual-supported";
    public static final String KEY_EX_MIN_AWB_COMPENSATION_AB = "sony-min-awb-compensation-ab";
    public static final String KEY_EX_MIN_AWB_COMPENSATION_GM = "sony-min-awb-compensation-gm";
    public static final String KEY_EX_MIN_SHUTTER_SPEED_LIMIT = "sony-min-shutter-speed-limit";
    public static final String KEY_EX_OBJECT_TRACKING_SUPPORTED = "sony-object-tracking-supported";
    public static final String KEY_EX_POWER_SAVE_MODE = "sony-power-save-mode";
    public static final String KEY_EX_SCENE_DETECTION_SUPPORTED = "sony-scene-detect-supported";
    public static final String KEY_EX_SHUTTER_SPEED_LIMIT = "sony-shutter-speed-limit";
    public static final String KEY_EX_SONY_SUPPORTED_FOCAL_LENGTHS = "sony-focal-length-values";
    public static final String KEY_EX_STEADY_SHOT_CONFIGURATION = "sony-vs-steady-shot-config";
    public static final String KEY_EX_STEADY_SHOT_HDR_CONFIGURATION = "sony-vs-steady-shot-hdr-config";
    public static final String KEY_EX_STEADY_SHOT_HDR_MFHDR_CONFIGURATION = "sony-vs-steady-shot-hdr-mfhdr-config";
    public static final String KEY_EX_STEADY_SHOT_MFHDR_CONFIGURATION = "sony-vs-steady-shot-mfhdr-config";
    public static final String KEY_EX_SUPPORTED_AE_MODES = "sony-ae-mode-values";
    public static final String KEY_EX_SUPPORTED_AWB_COMPENSATION_AB_FLOAT_RANGE = "sony-awb-compensation-ab-float-range";
    public static final String KEY_EX_SUPPORTED_AWB_COMPENSATION_GM_FLOAT_RANGE = "sony-awb-compensation-gm-float-range";
    public static final String KEY_EX_SUPPORTED_FOCUS_AREAS = "sony-focus-area-values";
    public static final String KEY_EX_SUPPORTED_HDR_HYBRID_ZOOM_ISO_RANGE = "sony-hdr-hybrid-zoom-iso-range";
    public static final String KEY_EX_SUPPORTED_POWER_SAVE_MODE = "sony-power-save-mode-values";
    public static final String KEY_EX_SUPPORTED_SMILE_DETECTIONS = "sony-smile-detect-values";
    public static final String KEY_EX_SUPPORTED_WB_TEMPERATURE_RANGE = "sony-wb-temperature-range";
    public static final String KEY_EX_TRACKING_FOCUS_DURING_LOCK_SUPPORTED = "sony-tracking-focus-during-lock-supported";
    public static final String KEY_EX_WHITE_BALANCE_TEMPERATURE = "sony-whitebalance-temperature";
    public static final String KEY_FOCUS_MODE = "focus-mode";
    public static final String KEY_HDR_VIDEO_SUPPORTED = "hdr-video-supported";
    public static final String KEY_HIGH_QUALITY_SNAPSHOT_MODE = "high-quality-snapshot-mode";
    public static final String KEY_HIGH_SPEED_MIN_FRAME_DURATION = "high-speed-minimum-frame-duration";
    public static final String KEY_HIGH_SPEED_VIDEO_CONFIGURATION = "high-speed-video-config";
    public static final String KEY_ISO = "iso";
    public static final String KEY_LENS_FACING = "lens-facing";
    public static final String KEY_LOOK = "sony-cinema-look";
    public static final String KEY_MANUAL_FOCUS_SUPPORTED = "manual-focus-supported";
    public static final String KEY_MAX_EXPOSURE_COMPENSATION = "max-exposure-compensation";
    public static final String KEY_MAX_FRAME_DURATION = "maximum-frame-duration";
    public static final String KEY_MAX_HDR_SHUTTER_SPEED = "max-hdr-shutter-speed";
    public static final String KEY_MAX_NUM_DETECTED_FACES = "max-num-detected-faces";
    public static final String KEY_MAX_NUM_FOCUS_AREAS = "max-num-focus-areas";
    public static final String KEY_MAX_SHUTTER_SPEED = "max-shutter-speed";
    public static final String KEY_MAX_ZOOM_RATIO = "max-zoom-ratio";
    public static final String KEY_MIN_EXPOSURE_COMPENSATION = "min-exposure-compensation";
    public static final String KEY_MIN_FRAME_DURATION = "minimum-frame-duration";
    public static final String KEY_MIN_HDR_SHUTTER_SPEED = "min-hdr-shutter-speed";
    public static final String KEY_MIN_SHUTTER_SPEED = "min-shutter-speed";
    public static final String KEY_OIS_EIS_SYNC = "ois-eis-sync";
    public static final String KEY_OPTICAL_STABILIZATION = "optical-stabilization";
    public static final String KEY_OPTICAL_ZOOM_RATIO_RANGE = "optical-zoom-ratio-range";
    public static final String KEY_PEAKING = "sony-cinema-peaking";
    public static final String KEY_PEAKING_COLOR = "sony-cinema-peaking-color";
    public static final String KEY_PICTURE_SIZE = "picture-size";
    public static final String KEY_PREFERRED_PREVIEW_SIZE_FOR_HDR_VIDEO = "sony-preferred-preview-size-for-hdr-video";
    public static final String KEY_PREFERRED_PREVIEW_SIZE_FOR_STILL = "sony-preferred-preview-size-for-still";
    public static final String KEY_PREFERRED_PREVIEW_SIZE_FOR_VIDEO = "sony-preferred-preview-size-for-video";
    public static final String KEY_PREVIEW_FPS_RANGE = "preview-fps-range";
    public static final String KEY_PREVIEW_SIZE = "preview-size";
    public static final String KEY_SCENE_MODE = "scene-mode";
    public static final String KEY_SENSOR_NAME = "sensor-name";
    public static final String KEY_SENSOR_ORIENTAION = "sensor-orientation";
    public static final String KEY_SHUTTER_SPEED = "shutter-speed";
    public static final String KEY_SUPPORTED_HDR_ISO_RANGE = "hdr-iso-range";
    public static final String KEY_SUPPORTED_ISO_RANGE = "iso-range";
    public static final String KEY_USECASE = "usecase";
    public static final String KEY_VAGUE_CONTROL_MODE = "vague-control-mode";
    public static final String KEY_VIDEO_MULTI_FRAME_HDR_MODE = "video-multi-frame-hdr-mode";
    public static final String KEY_VIDEO_SENSITIVITY_SMOOTHING_MODE = "video-sensitivity-smoothing-mode";
    public static final String KEY_VIDEO_SIZE = "video-size";
    public static final String KEY_VIDEO_SIZE_MAP = "video-size-map";
    public static final String KEY_VIDEO_STABILIZATION_MODE = "video-stabilization-mode";
    public static final String KEY_WHITE_BALANCE = "whitebalance";
    public static final String KEY_WIDE_ZOOM_TARGET_RATIO = "wide-zoom-target-ratio";
    public static final String LOOK_01 = "look_01";
    public static final String LOOK_02 = "look_02";
    public static final String LOOK_03 = "look_03";
    public static final String LOOK_04 = "look_04";
    public static final String LOOK_05 = "look_05";
    public static final String LOOK_06 = "look_06";
    public static final String LOOK_07 = "look_07";
    public static final String LOOK_08 = "look_08";
    public static final String LOOK_09 = "look_09";
    public static final String LOOK_10 = "look_10";
    public static final String LOOK_OFF = "off";
    public static final Float MANUAL_FOCUS_1M;
    public static final Float MANUAL_FOCUS_INFINITY;
    public static final int MAX_ZOOM_STEP = 120;
    public static final String OPTICAL_STABILIZATION_OFF = "off";
    public static final String OPTICAL_STABILIZATION_ON = "on";
    public static final String PEAKING_COLOR_BLUE = "peaking-color-blue";
    public static final String PEAKING_COLOR_RED = "peaking-color-red";
    public static final String PEAKING_COLOR_WHITE = "peaking-color-white";
    public static final String PEAKING_COLOR_YELLOW = "peaking-color-yellow";
    public static final String PEAKING_OFF = "off";
    public static final String PEAKING_ON = "on";
    public static final String POWER_SAVING_MODE_LOW_POWER = "low";
    public static final String POWER_SAVING_MODE_OFF = "off";
    public static final String POWER_SAVING_MODE_ULTRA_LOW_POWER = "ultra-low";
    public static final int PREVIEW_FPS_MAX_INDEX = 1;
    public static final int PREVIEW_FPS_MIN_INDEX = 0;
    public static final String SCENE_MODE_ACTION = "action";
    public static final String SCENE_MODE_AUTO = "auto";
    public static final String SCENE_MODE_BABY = "baby";
    public static final String SCENE_MODE_BACKLIGHT = "backlight";
    public static final String SCENE_MODE_BACKLIGHT_PORTRAIT = "backlight-portrait";
    public static final String SCENE_MODE_BARCODE = "barcode";
    public static final String SCENE_MODE_BEACH = "beach";
    public static final String SCENE_MODE_CANDLELIGHT = "candlelight";
    public static final String SCENE_MODE_DARK = "dark";
    public static final String SCENE_MODE_DISH = "dish";
    public static final String SCENE_MODE_DOCUMENT = "document";
    public static final String SCENE_MODE_FIREWORKS = "fireworks";
    public static final String SCENE_MODE_LANDSCAPE = "landscape";
    public static final String SCENE_MODE_NIGHT = "night";
    public static final String SCENE_MODE_NIGHT_PORTRAIT = "night-portrait";
    public static final String SCENE_MODE_PARTY = "party";
    public static final String SCENE_MODE_PORTRAIT = "portrait";
    public static final String SCENE_MODE_SNOW = "snow";
    public static final String SCENE_MODE_SPORTS = "sports";
    public static final String SCENE_MODE_SPOTLIGHT = "spot-light";
    public static final String SCENE_MODE_STEADYPHOTO = "steadyphoto";
    public static final String SCENE_MODE_SUNSET = "sunset";
    public static final String SCENE_MODE_THEATRE = "theatre";
    private static final String TAG = "CameraParameters";
    public static final String USECASE_NONE = "usecase_none";
    public static final String USECASE_STILL = "usecase_still";
    public static final String USECASE_VIDEO = "usecase_video";
    public static final String VAGUE_CONTROL_MODE_OFF = "off";
    public static final String VAGUE_CONTROL_MODE_ON = "on";
    public static final String VIDEO_HDR_OFF = "off";
    public static final String VIDEO_HDR_ON = "on-video-hdr";
    public static final String VIDEO_MULTI_FRAME_HDR_MODE_OFF = "off";
    public static final String VIDEO_MULTI_FRAME_HDR_MODE_ON = "on-multi-frame-hdr";
    public static final String VIDEO_SENSITIVITY_SMOOTHING_MODE_OFF = "off";
    public static final String VIDEO_SENSITIVITY_SMOOTHING_MODE_ON = "on";
    public static final String VIDEO_STABILIZATION_MODE_OFF = "off";
    public static final String VIDEO_STABILIZATION_MODE_ON = "on";
    public static final String VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE = "intelligent_active";
    public static final String WHITE_BALANCE_AUTO = "auto";
    public static final String WHITE_BALANCE_CLOUDY_DAYLIGHT = "cloudy-daylight";
    public static final String WHITE_BALANCE_CUSTOM1 = "custom1";
    public static final String WHITE_BALANCE_CUSTOM2 = "custom2";
    public static final String WHITE_BALANCE_CUSTOM3 = "custom3";
    public static final String WHITE_BALANCE_DAYLIGHT = "daylight";
    public static final String WHITE_BALANCE_FLUORESCENT = "fluorescent";
    public static final String WHITE_BALANCE_INCANDESCENT = "incandescent";
    public static final String WHITE_BALANCE_OFF = "off";
    public static final String WHITE_BALANCE_SHADE = "shade";
    public static final String WHITE_BALANCE_TEMPERATURE1 = "temperature1";
    public static final String WHITE_BALANCE_TEMPERATURE2 = "temperature2";
    public static final String WHITE_BALANCE_TEMPERATURE3 = "temperature3";
    private final CameraInfo.CameraId mCameraId;
    private int mCaptureFps;
    private long mFrameDuration;
    private final Map<String, Object> mParameters;
    private VideoSize mVideoSize;
    private int[] mWbRatio;
    private float mZoomRatio = 0.0f;
    private List<Rect> mFocusRects = DEFAULT_FOCUS_RECTS;
    private Range<Integer> mPreviewFpsRange = DEFAULT_PREVIEW_FPS_RANGE;
    private int mRotation = 0;
    private VideoHdr mVideoHdr = VideoHdr.HDR_OFF;
    private boolean mNeedApply = false;
    private boolean mNeedCreatePreviewSession = false;

    static {
        Float fValueOf = Float.valueOf(1.0f);
        MANUAL_FOCUS_1M = fValueOf;
        MANUAL_FOCUS_INFINITY = Float.valueOf(0.0f);
        DEFAULT_FOCUS_RANGE = fValueOf.floatValue();
        DEFAULT_FOCUS_RECTS = new ArrayList(Arrays.asList(new Rect()));
        DEFAULT_PREVIEW_FPS_RANGE = new Range<>(0, 30);
        DEFAULT_APERTURE = Float.valueOf(2.0f);
    }

    public CameraParameters(CameraInfo.CameraId cameraId) {
        HashMap map = new HashMap();
        this.mParameters = map;
        this.mCameraId = cameraId;
        map.put(KEY_FOCUS_MODE, "auto");
        map.put(KEY_EX_FOCUS_AREA, "center");
        map.put(KEY_EX_MANUAL_FOCUS, Float.valueOf(DEFAULT_FOCUS_RANGE));
        map.put("iso", 50);
        map.put(KEY_SHUTTER_SPEED, Long.valueOf(DEFAULT_SHUTTER_SPEED));
        map.put(KEY_EX_AE_MODE, "off");
        map.put(KEY_EX_AE_REGION_MODE, "multi");
        map.put(KEY_WHITE_BALANCE, "off");
        map.put(KEY_AWB_LOCK, false);
        map.put(KEY_EX_POWER_SAVE_MODE, "off");
        map.put(KEY_EX_AWB_COMPENSATION_AB, 0);
        map.put(KEY_EX_AWB_COMPENSATION_GM, 0);
        map.put(KEY_EX_SHUTTER_SPEED_LIMIT, 0L);
        map.put(KEY_EXPOSURE_COMPENSATION_STEP, 0);
        map.put(KEY_DISTORTION_CORRECTION, "off");
        map.put(KEY_USECASE, "usecase_video");
        map.put(KEY_VAGUE_CONTROL_MODE, "off");
        map.put(KEY_HIGH_QUALITY_SNAPSHOT_MODE, "off");
        map.put(KEY_VIDEO_STABILIZATION_MODE, "intelligent_active");
        map.put(KEY_OPTICAL_STABILIZATION, "off");
        map.put(KEY_PREVIEW_SIZE, new Rect(0, 0, 1280, 720));
        map.put(KEY_PICTURE_SIZE, new Rect(0, 0, 1280, 720));
        map.put(KEY_LOOK, "off");
        map.put(KEY_EX_HISTOGRAM, "off");
        map.put(KEY_APERTURE, DEFAULT_APERTURE);
        map.put(KEY_VIDEO_MULTI_FRAME_HDR_MODE, MfHdrMode.getDefaultValue());
        map.put(KEY_PEAKING, "off");
        map.put(KEY_PEAKING_COLOR, "peaking-color-white");
        map.put(KEY_VIDEO_SENSITIVITY_SMOOTHING_MODE, "off");
        map.put(KEY_EX_HYBRID_ZOOM, "off");
    }

    public CameraInfo.CameraId getCameraId() {
        return this.mCameraId;
    }

    public void setPowerMode(String str) {
        setKeyValue(KEY_EX_POWER_SAVE_MODE, str);
    }

    public String getPowerMode() {
        return (String) getKeyValue(KEY_EX_POWER_SAVE_MODE);
    }

    public void setExposureTimeLimit(long j) {
        setKeyValue(KEY_EX_SHUTTER_SPEED_LIMIT, Long.valueOf(j));
    }

    public long getExposureTimeLimit() {
        return ((Long) getKeyValue(KEY_EX_SHUTTER_SPEED_LIMIT)).longValue();
    }

    public void setFocusRange(float f) {
        setKeyValue(KEY_EX_MANUAL_FOCUS, Float.valueOf(f));
    }

    public float getFocusRange() {
        return ((Float) getKeyValue(KEY_EX_MANUAL_FOCUS)).floatValue();
    }

    public void setFocusMode(String str) {
        setKeyValue(KEY_FOCUS_MODE, str);
    }

    public String getFocusMode() {
        return (String) getKeyValue(KEY_FOCUS_MODE);
    }

    public void setFocusRectangles(List<Rect> list) {
        if (list == null) {
            list = new ArrayList<>();
            list.add(new Rect());
        }
        if (this.mFocusRects.size() == list.size()) {
            for (int i = 0; i < this.mFocusRects.size(); i++) {
                if (this.mFocusRects.get(i).equals(list.get(i))) {
                }
            }
            return;
        }
        this.mFocusRects = list;
        this.mNeedApply = true;
    }

    public List<Rect> getFocusRectangles() {
        for (Rect rect : this.mFocusRects) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("getFocusRectangles() : rectangle = " + rect);
            }
        }
        return this.mFocusRects;
    }

    public void setFocusArea(String str) {
        setKeyValue(KEY_EX_FOCUS_AREA, str);
    }

    public String getFocusArea() {
        return (String) getKeyValue(KEY_EX_FOCUS_AREA);
    }

    public void setExposureCompensation(int i) {
        setKeyValue(KEY_EXPOSURE_COMPENSATION_STEP, Integer.valueOf(i));
    }

    public int getExposureCompensation() {
        return ((Integer) getKeyValue(KEY_EXPOSURE_COMPENSATION_STEP)).intValue();
    }

    public void setAeMode(String str) {
        setKeyValue(KEY_EX_AE_MODE, str);
    }

    public String getAeMode() {
        return (String) getKeyValue(KEY_EX_AE_MODE);
    }

    public void setAeRegionMode(String str) {
        setKeyValue(KEY_EX_AE_REGION_MODE, str);
    }

    public String getAeRegionMode() {
        return (String) getKeyValue(KEY_EX_AE_REGION_MODE);
    }

    public void setWhiteBalance(String str) {
        setKeyValue(KEY_WHITE_BALANCE, str);
    }

    public void setWhiteBalanceRatio(int[] iArr) {
        this.mWbRatio = iArr;
        this.mNeedApply = true;
    }

    public int[] getWhiteBalanceRatio() {
        return this.mWbRatio;
    }

    public void setWbTemperature(float f) {
        setKeyValue(KEY_EX_WHITE_BALANCE_TEMPERATURE, Float.valueOf(f));
    }

    public float getWbTemperature() {
        return ((Float) getKeyValue(KEY_EX_WHITE_BALANCE_TEMPERATURE)).floatValue();
    }

    public String getWhiteBalance() {
        return (String) getKeyValue(KEY_WHITE_BALANCE);
    }

    public void setAwbLock(boolean z) {
        setKeyValue(KEY_AWB_LOCK, Boolean.valueOf(z));
    }

    public boolean getAwbLock() {
        return ((Boolean) getKeyValue(KEY_AWB_LOCK)).booleanValue();
    }

    public void setShutterSpeed(long j) {
        setKeyValue(KEY_SHUTTER_SPEED, Long.valueOf(j));
    }

    public long getShutterSpeed() {
        return ((Long) getKeyValue(KEY_SHUTTER_SPEED)).longValue();
    }

    public void setIso(int i) {
        setKeyValue("iso", Integer.valueOf(i));
    }

    public int getIso() {
        return ((Integer) getKeyValue("iso")).intValue();
    }

    public void setZoomRatio(float f) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setZoom() : zoomRatio = " + f);
        }
        if (f != this.mZoomRatio) {
            this.mNeedApply = true;
            this.mZoomRatio = f;
        }
    }

    public float getZoomRatio() {
        return this.mZoomRatio;
    }

    public void setAwbColorCompensationAb(float f) {
        setKeyValue(KEY_EX_AWB_COMPENSATION_AB, Float.valueOf(f));
    }

    public float getAwbColorCompensationAb() {
        return ((Float) getKeyValue(KEY_EX_AWB_COMPENSATION_AB)).floatValue();
    }

    public void setAwbColorCompensationGm(float f) {
        setKeyValue(KEY_EX_AWB_COMPENSATION_GM, Float.valueOf(f));
    }

    public float getAwbColorCompensationGm() {
        return ((Float) getKeyValue(KEY_EX_AWB_COMPENSATION_GM)).floatValue();
    }

    public void setAwbColorCompensationCustomGm(float f) {
        setKeyValue(KEY_EX_AWB_COMPENSATION_CUSTOM_GM, Float.valueOf(f));
    }

    public float getAwbColorCompensationCustomGm() {
        return ((Float) getKeyValue(KEY_EX_AWB_COMPENSATION_CUSTOM_GM)).floatValue();
    }

    public void setFocalLength(float f) {
        setKeyValue(KEY_EX_FOCAL_LENGTH, Float.valueOf(f));
    }

    public float getFocalLength() {
        return ((Float) getKeyValue(KEY_EX_FOCAL_LENGTH)).floatValue();
    }

    public void setAperture(float f) {
        setKeyValue(KEY_APERTURE, Float.valueOf(f));
    }

    public float getAperture() {
        return ((Float) getKeyValue(KEY_APERTURE)).floatValue();
    }

    public enum DeviceStabilityCondition {
        AUTO(0),
        MOTION(1),
        STABLE(2),
        WALK(3);

        private final int mConditionValue;

        DeviceStabilityCondition(int i) {
            this.mConditionValue = i;
        }

        private int getConditionValue() {
            return this.mConditionValue;
        }

        public static DeviceStabilityCondition getCondition(int i) {
            DeviceStabilityCondition[] deviceStabilityConditionArrValues = values();
            for (int i2 = 0; i2 < deviceStabilityConditionArrValues.length; i2++) {
                if (deviceStabilityConditionArrValues[i2].getConditionValue() == i) {
                    return deviceStabilityConditionArrValues[i2];
                }
            }
            return null;
        }
    }

    public Range<Integer> getPreviewFpsRange() {
        return this.mPreviewFpsRange;
    }

    public void setPreviewFpsRange(int i, int i2) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setPreviewFpsRange() : min = " + i + ", max = " + i2);
        }
        if (((Integer) this.mPreviewFpsRange.getLower()).intValue() == i && ((Integer) this.mPreviewFpsRange.getUpper()).intValue() == i2) {
            return;
        }
        this.mNeedApply = true;
        this.mPreviewFpsRange = new Range<>(Integer.valueOf(i), Integer.valueOf(i2));
    }

    public long getFrameDuration() {
        return this.mFrameDuration;
    }

    public void setFrameDuration(long j) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setFrameDuration() : frameDuration = " + j);
        }
        if (this.mFrameDuration == j) {
            return;
        }
        this.mFrameDuration = j;
        this.mNeedApply = true;
        this.mNeedCreatePreviewSession = true;
    }

    public int getCaptureFps() {
        return this.mCaptureFps;
    }

    public void setCaptureFps(int i) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setCaptureFps() : captureFps = " + i);
        }
        if (this.mCaptureFps == i) {
            return;
        }
        this.mCaptureFps = i;
        this.mNeedApply = true;
        this.mNeedCreatePreviewSession = true;
    }

    public void setPreviewSize(Rect rect) {
        if (setKeyValue(KEY_PREVIEW_SIZE, rect)) {
            this.mNeedCreatePreviewSession = true;
        }
    }

    public Rect getPreviewSize() {
        return (Rect) getKeyValue(KEY_PREVIEW_SIZE);
    }

    public void setPictureSize(Rect rect) {
        if (setKeyValue(KEY_PICTURE_SIZE, rect)) {
            this.mNeedCreatePreviewSession = true;
        }
    }

    public Rect getPictureSize() {
        return (Rect) getKeyValue(KEY_PICTURE_SIZE);
    }

    public void setVideoSize(VideoSize videoSize) {
        if (this.mVideoSize != videoSize) {
            this.mVideoSize = videoSize;
            this.mNeedCreatePreviewSession = true;
            this.mNeedApply = true;
        }
    }

    public VideoSize getVideoSize() {
        return this.mVideoSize;
    }

    public void setVideoStabilizationMode(String str) {
        setKeyValue(KEY_VIDEO_STABILIZATION_MODE, str);
    }

    public void setMfHdrMode(MfHdrMode mfHdrMode) {
        if (setKeyValue(KEY_VIDEO_MULTI_FRAME_HDR_MODE, mfHdrMode)) {
            this.mNeedCreatePreviewSession = true;
        }
    }

    public void setOpticalStabilizationMode(String str) {
        setKeyValue(KEY_OPTICAL_STABILIZATION, str);
    }

    public void setVideoHdr(VideoHdr videoHdr) {
        if (this.mVideoHdr != videoHdr) {
            this.mVideoHdr = videoHdr;
            this.mNeedCreatePreviewSession = true;
            this.mNeedApply = true;
        }
    }

    public VideoHdr getVideoHdr() {
        return this.mVideoHdr;
    }

    public void setDistortionCorrection(String str) {
        setKeyValue(KEY_DISTORTION_CORRECTION, str);
    }

    public String getDistortionCorrection() {
        return (String) getKeyValue(KEY_DISTORTION_CORRECTION);
    }

    public String getUsecase() {
        return (String) getKeyValue(KEY_USECASE);
    }

    public String getVagueControlMode() {
        return (String) getKeyValue(KEY_VAGUE_CONTROL_MODE);
    }

    public String getHighQualitySnapshotMode() {
        return (String) getKeyValue(KEY_HIGH_QUALITY_SNAPSHOT_MODE);
    }

    public String getVideoStabilizationMode() {
        return (String) getKeyValue(KEY_VIDEO_STABILIZATION_MODE);
    }

    public MfHdrMode getMfHdrMode() {
        return (MfHdrMode) getKeyValue(KEY_VIDEO_MULTI_FRAME_HDR_MODE);
    }

    public String getOpticalStabilizationMode() {
        return (String) getKeyValue(KEY_OPTICAL_STABILIZATION);
    }

    public void setLook(String str) {
        setKeyValue(KEY_LOOK, str);
    }

    public String getLook() {
        return (String) getKeyValue(KEY_LOOK);
    }

    public void setHistogram(String str) {
        setKeyValue(KEY_EX_HISTOGRAM, str);
    }

    public String getHistogram() {
        return (String) getKeyValue(KEY_EX_HISTOGRAM);
    }

    public void setRotation(int i) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setRotation() : orientation = " + i);
        }
        if (i != this.mRotation) {
            this.mNeedApply = true;
            this.mRotation = i;
        }
    }

    public int getRotation() {
        return this.mRotation;
    }

    public void setPeaking(String str) {
        setKeyValue(KEY_PEAKING, str);
    }

    public String getPeaking() {
        return (String) getKeyValue(KEY_PEAKING);
    }

    public void setPeakingColor(String str) {
        setKeyValue(KEY_PEAKING_COLOR, str);
    }

    public String getPeakingColor() {
        return (String) getKeyValue(KEY_PEAKING_COLOR);
    }

    public void setVideoSensitivitySmoothingMode(String str) {
        setKeyValue(KEY_VIDEO_SENSITIVITY_SMOOTHING_MODE, str);
    }

    public String getVideoSensitivitySmoothingMode() {
        return (String) getKeyValue(KEY_VIDEO_SENSITIVITY_SMOOTHING_MODE);
    }

    public void setHybridZoom(String str) {
        setKeyValue(KEY_EX_HYBRID_ZOOM, str);
    }

    public String getHybridZoom() {
        return (String) getKeyValue(KEY_EX_HYBRID_ZOOM);
    }

    public void requestApply() {
        this.mNeedApply = true;
    }

    public boolean needApply() {
        return this.mNeedApply;
    }

    public void applied() {
        this.mNeedApply = false;
    }

    public boolean needCreatePreviewSession() {
        return this.mNeedCreatePreviewSession;
    }

    public void forceRequestCreatePreviewSession() {
        this.mNeedCreatePreviewSession = true;
    }

    public void createPreviewSessionRequestDone() {
        this.mNeedCreatePreviewSession = false;
    }

    private boolean setKeyValue(String str, Object obj) {
        if (CamLog.VERBOSE) {
            CamLog.m77d("setKeyValue : key = " + str + ", value = " + obj);
        }
        Object obj2 = this.mParameters.get(str);
        boolean z = false;
        if (obj2 != null ? !obj2.equals(obj) : obj != null) {
            z = true;
        }
        if (z) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("setKeyValue : value is changed from " + obj2 + " to " + obj);
            }
            this.mParameters.put(str, obj);
            this.mNeedApply = true;
        }
        return z;
    }

    private Object getKeyValue(String str) {
        return this.mParameters.get(str);
    }
}
