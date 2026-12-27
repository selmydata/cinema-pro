.class public Lcom/sonymobile/cinemapro/device/CameraParameters;
.super Ljava/lang/Object;
.source "CameraParameters.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sonymobile/cinemapro/device/CameraParameters$DeviceStabilityCondition;
    }
.end annotation


# static fields
.field public static final AE_MODE_AUTO:Ljava/lang/String; = "auto"

.field public static final AE_MODE_ISO_PRIO:Ljava/lang/String; = "iso-prio"

.field public static final AE_MODE_OFF:Ljava/lang/String; = "off"

.field public static final AE_MODE_SEMI_AUTO:Ljava/lang/String; = "semi-auto"

.field public static final AE_MODE_SHUTTER_PRIO:Ljava/lang/String; = "shutter-prio"

.field public static final AE_REGION_MODE_MULTI:Ljava/lang/String; = "multi"

.field public static final AE_REGION_MODE_SPOT:Ljava/lang/String; = "spot"

.field private static final DEFAULT_AE_MODE:Ljava/lang/String; = "off"

.field private static final DEFAULT_AE_REGION_MODE:Ljava/lang/String; = "multi"

.field private static final DEFAULT_AF_AREA:Ljava/lang/String; = "center"

.field private static final DEFAULT_AF_MODE:Ljava/lang/String; = "auto"

.field private static final DEFAULT_APERTURE:Ljava/lang/Float;

.field private static final DEFAULT_AWB_COLOR_COMPENSATION_AB:I = 0x0

.field private static final DEFAULT_AWB_COLOR_COMPENSATION_GM:I = 0x0

.field private static final DEFAULT_AWB_LOCK:Z = false

.field private static final DEFAULT_DISTORTION_CORRECTION:Ljava/lang/String; = "off"

.field private static final DEFAULT_EXPOSURE_COMPENSATION:I = 0x0

.field private static final DEFAULT_EXPOSURE_TIME_LIMIT:J = 0x0L

.field private static final DEFAULT_FOCUS_RANGE:F

.field private static final DEFAULT_FOCUS_RECTS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_HIGH_QUALITY_SNAPSHOT_MODE:Ljava/lang/String; = "off"

.field private static final DEFAULT_HISTOGRAM:Ljava/lang/String; = "off"

.field private static final DEFAULT_HYBRID_ZOOM:Ljava/lang/String; = "off"

.field private static final DEFAULT_ISO:I = 0x32

.field private static final DEFAULT_JPEG_QUALITY:I = 0x13

.field private static final DEFAULT_LOOK:Ljava/lang/String; = "off"

.field private static final DEFAULT_MAX_PREVIEW_FPS:I = 0x1e

.field private static final DEFAULT_MIN_PREVIEW_FPS:I = 0x0

.field private static final DEFAULT_OPTICAL_STABILIZATION:Ljava/lang/String; = "off"

.field private static final DEFAULT_PEAKING:Ljava/lang/String; = "off"

.field private static final DEFAULT_PEAKING_COLOR:Ljava/lang/String; = "peaking-color-white"

.field private static final DEFAULT_POWER_MODE:Ljava/lang/String; = "off"

.field private static final DEFAULT_PREVIEW_FPS_RANGE:Landroid/util/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final DEFAULT_ROTATION:I = 0x0

.field private static final DEFAULT_SHUTTER_SPEED:J = 0x3d0900L

.field private static final DEFAULT_USECASE:Ljava/lang/String; = "usecase_video"

.field private static final DEFAULT_VAGUE_CONTROL_MODE:Ljava/lang/String; = "off"

.field private static final DEFAULT_VIDEO_SENSITIVITY_SMOOTHING:Ljava/lang/String; = "off"

.field private static final DEFAULT_VIDEO_STABILIZATION_MODE:Ljava/lang/String; = "intelligent_active"

.field private static final DEFAULT_WHITE_BALANCE:Ljava/lang/String; = "off"

.field public static final DEFAULT_ZOOM_RATIO:F = 0.0f

.field public static final DISTORTION_CORRECTION_FAST:Ljava/lang/String; = "fast"

.field public static final DISTORTION_CORRECTION_OFF:Ljava/lang/String; = "off"

.field public static final FOCUS_AREA_CENTER:Ljava/lang/String; = "center"

.field public static final FOCUS_AREA_FACE:Ljava/lang/String; = "face"

.field public static final FOCUS_AREA_MULTI:Ljava/lang/String; = "multi"

.field public static final FOCUS_AREA_USER:Ljava/lang/String; = "user"

.field public static final FOCUS_MODE_AUTO:Ljava/lang/String; = "auto"

.field public static final FOCUS_MODE_CONTINUOUS_PICTURE:Ljava/lang/String; = "continuous-picture"

.field public static final FOCUS_MODE_CONTINUOUS_VIDEO:Ljava/lang/String; = "continuous-video"

.field public static final FOCUS_MODE_FIXED:Ljava/lang/String; = "fixed"

.field public static final FOCUS_MODE_INFINITY:Ljava/lang/String; = "infinity"

.field public static final FOCUS_MODE_MANUAL:Ljava/lang/String; = "manual"

.field public static final FOCUS_REGION_WEIGHT:I = 0x1

.field public static final HIGH_QUALITY_SNAPSHOT_MODE_AUTO:Ljava/lang/String; = "auto"

.field public static final HIGH_QUALITY_SNAPSHOT_MODE_OFF:Ljava/lang/String; = "off"

.field public static final HISTOGRAM_LUMINANCE:Ljava/lang/String; = "luminance"

.field public static final HISTOGRAM_OFF:Ljava/lang/String; = "off"

.field public static final HISTOGRAM_RGB:Ljava/lang/String; = "rgb"

.field public static final HYBRID_ZOOM_AUTO:Ljava/lang/String; = "auto"

.field public static final HYBRID_ZOOM_OFF:Ljava/lang/String; = "off"

.field public static final KEY_ACTIVE_ARRAY_SIZE:Ljava/lang/String; = "active-array-size"

.field public static final KEY_APERTURE:Ljava/lang/String; = "aperture"

.field public static final KEY_AWB_LOCK:Ljava/lang/String; = "awb-lock"

.field public static final KEY_DISTORTION_CORRECTION:Ljava/lang/String; = "distortion-correction"

.field public static final KEY_EXPOSURE_COMPENSATION_STEP:Ljava/lang/String; = "exposure-compensation-step"

.field public static final KEY_EX_AE_MODE:Ljava/lang/String; = "sony-ae-mode"

.field public static final KEY_EX_AE_REGION_MODE:Ljava/lang/String; = "sony-ae-region-mode"

.field public static final KEY_EX_ANDROID_SUPPORTED_FOCAL_LENGTHS:Ljava/lang/String; = "android-focal-length-values"

.field public static final KEY_EX_AWB_COMPENSATION_AB:Ljava/lang/String; = "sony-awb-compensation-ab"

.field public static final KEY_EX_AWB_COMPENSATION_CUSTOM_GM:Ljava/lang/String; = "sony-awb-compensation-custom-gm"

.field public static final KEY_EX_AWB_COMPENSATION_GM:Ljava/lang/String; = "sony-awb-compensation-gm"

.field public static final KEY_EX_FOCAL_LENGTH:Ljava/lang/String; = "focal-length"

.field public static final KEY_EX_FOCUS_AREA:Ljava/lang/String; = "sony-focus-area"

.field public static final KEY_EX_HISTOGRAM:Ljava/lang/String; = "sony-cinema-histogram"

.field public static final KEY_EX_HISTOGRAM_BUCKET_COUNT:Ljava/lang/String; = "sony-cinema-histogram-bucket-count"

.field public static final KEY_EX_HISTOGRAM_SUPPORTED:Ljava/lang/String; = "sony-cinema-histogram-values"

.field public static final KEY_EX_HYBRID_ZOOM:Ljava/lang/String; = "sony-cinema-hybrid-zoom"

.field public static final KEY_EX_HYBRID_ZOOM_MIN_FRAME_DURATION:Ljava/lang/String; = "sony-hybrid-zoom-minimum-frame-duration"

.field public static final KEY_EX_HYBRID_ZOOM_SUPPORTED_RATIO_RANGE:Ljava/lang/String; = "sony-hybrid-zoom-ratio-range-values"

.field public static final KEY_EX_INTELLIGENT_ACTIVE_CONFIGURATION:Ljava/lang/String; = "sony-vs-intelligent-active-config"

.field public static final KEY_EX_INTELLIGENT_ACTIVE_HDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-intelligent-active-hdr-config"

.field public static final KEY_EX_INTELLIGENT_ACTIVE_HDR_MFHDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-intelligent-active-hdr-mfhdr-config"

.field public static final KEY_EX_INTELLIGENT_ACTIVE_MFHDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-intelligent-active-mfhdr-config"

.field public static final KEY_EX_LOGICAL_MULTI_CAMERA_OPTICAL_ZOOM_SUPPORTED:Ljava/lang/String; = "sony-logical-multi-camera-optical-zoom-supported"

.field public static final KEY_EX_MANUAL_FOCUS:Ljava/lang/String; = "sony-manual-focus"

.field public static final KEY_EX_MANUAL_FOCUS_FOR_MACRO:Ljava/lang/String; = "sony-manual-focus-for-macro"

.field public static final KEY_EX_MANUAL_ISO_SUPPORTED_SIZES:Ljava/lang/String; = "sony-manual-iso-size-values"

.field public static final KEY_EX_MAX_AWB_COMPENSATION_AB:Ljava/lang/String; = "sony-max-awb-compensation-ab"

.field public static final KEY_EX_MAX_AWB_COMPENSATION_GM:Ljava/lang/String; = "sony-max-awb-compensation-gm"

.field public static final KEY_EX_MAX_HISTOGRAM_COUNT:Ljava/lang/String; = "sony-cinema-max-histogram-count"

.field public static final KEY_EX_METERED_MANUAL_SUPPORTED:Ljava/lang/String; = "sony-metered-manual-supported"

.field public static final KEY_EX_MIN_AWB_COMPENSATION_AB:Ljava/lang/String; = "sony-min-awb-compensation-ab"

.field public static final KEY_EX_MIN_AWB_COMPENSATION_GM:Ljava/lang/String; = "sony-min-awb-compensation-gm"

.field public static final KEY_EX_MIN_SHUTTER_SPEED_LIMIT:Ljava/lang/String; = "sony-min-shutter-speed-limit"

.field public static final KEY_EX_OBJECT_TRACKING_SUPPORTED:Ljava/lang/String; = "sony-object-tracking-supported"

.field public static final KEY_EX_POWER_SAVE_MODE:Ljava/lang/String; = "sony-power-save-mode"

.field public static final KEY_EX_SCENE_DETECTION_SUPPORTED:Ljava/lang/String; = "sony-scene-detect-supported"

.field public static final KEY_EX_SHUTTER_SPEED_LIMIT:Ljava/lang/String; = "sony-shutter-speed-limit"

.field public static final KEY_EX_SONY_SUPPORTED_FOCAL_LENGTHS:Ljava/lang/String; = "sony-focal-length-values"

.field public static final KEY_EX_STEADY_SHOT_CONFIGURATION:Ljava/lang/String; = "sony-vs-steady-shot-config"

.field public static final KEY_EX_STEADY_SHOT_HDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-steady-shot-hdr-config"

.field public static final KEY_EX_STEADY_SHOT_HDR_MFHDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-steady-shot-hdr-mfhdr-config"

.field public static final KEY_EX_STEADY_SHOT_MFHDR_CONFIGURATION:Ljava/lang/String; = "sony-vs-steady-shot-mfhdr-config"

.field public static final KEY_EX_SUPPORTED_AE_MODES:Ljava/lang/String; = "sony-ae-mode-values"

.field public static final KEY_EX_SUPPORTED_AWB_COMPENSATION_AB_FLOAT_RANGE:Ljava/lang/String; = "sony-awb-compensation-ab-float-range"

.field public static final KEY_EX_SUPPORTED_AWB_COMPENSATION_GM_FLOAT_RANGE:Ljava/lang/String; = "sony-awb-compensation-gm-float-range"

.field public static final KEY_EX_SUPPORTED_FOCUS_AREAS:Ljava/lang/String; = "sony-focus-area-values"

.field public static final KEY_EX_SUPPORTED_HDR_HYBRID_ZOOM_ISO_RANGE:Ljava/lang/String; = "sony-hdr-hybrid-zoom-iso-range"

.field public static final KEY_EX_SUPPORTED_POWER_SAVE_MODE:Ljava/lang/String; = "sony-power-save-mode-values"

.field public static final KEY_EX_SUPPORTED_SMILE_DETECTIONS:Ljava/lang/String; = "sony-smile-detect-values"

.field public static final KEY_EX_SUPPORTED_WB_TEMPERATURE_RANGE:Ljava/lang/String; = "sony-wb-temperature-range"

.field public static final KEY_EX_TRACKING_FOCUS_DURING_LOCK_SUPPORTED:Ljava/lang/String; = "sony-tracking-focus-during-lock-supported"

.field public static final KEY_EX_WHITE_BALANCE_TEMPERATURE:Ljava/lang/String; = "sony-whitebalance-temperature"

.field public static final KEY_FOCUS_MODE:Ljava/lang/String; = "focus-mode"

.field public static final KEY_HDR_VIDEO_SUPPORTED:Ljava/lang/String; = "hdr-video-supported"

.field public static final KEY_HIGH_QUALITY_SNAPSHOT_MODE:Ljava/lang/String; = "high-quality-snapshot-mode"

.field public static final KEY_HIGH_SPEED_MIN_FRAME_DURATION:Ljava/lang/String; = "high-speed-minimum-frame-duration"

.field public static final KEY_HIGH_SPEED_VIDEO_CONFIGURATION:Ljava/lang/String; = "high-speed-video-config"

.field public static final KEY_ISO:Ljava/lang/String; = "iso"

.field public static final KEY_LENS_FACING:Ljava/lang/String; = "lens-facing"

.field public static final KEY_LOOK:Ljava/lang/String; = "sony-cinema-look"

.field public static final KEY_MANUAL_FOCUS_SUPPORTED:Ljava/lang/String; = "manual-focus-supported"

.field public static final KEY_MAX_EXPOSURE_COMPENSATION:Ljava/lang/String; = "max-exposure-compensation"

.field public static final KEY_MAX_FRAME_DURATION:Ljava/lang/String; = "maximum-frame-duration"

.field public static final KEY_MAX_HDR_SHUTTER_SPEED:Ljava/lang/String; = "max-hdr-shutter-speed"

.field public static final KEY_MAX_NUM_DETECTED_FACES:Ljava/lang/String; = "max-num-detected-faces"

.field public static final KEY_MAX_NUM_FOCUS_AREAS:Ljava/lang/String; = "max-num-focus-areas"

.field public static final KEY_MAX_SHUTTER_SPEED:Ljava/lang/String; = "max-shutter-speed"

.field public static final KEY_MAX_ZOOM_RATIO:Ljava/lang/String; = "max-zoom-ratio"

.field public static final KEY_MIN_EXPOSURE_COMPENSATION:Ljava/lang/String; = "min-exposure-compensation"

.field public static final KEY_MIN_FRAME_DURATION:Ljava/lang/String; = "minimum-frame-duration"

.field public static final KEY_MIN_HDR_SHUTTER_SPEED:Ljava/lang/String; = "min-hdr-shutter-speed"

.field public static final KEY_MIN_SHUTTER_SPEED:Ljava/lang/String; = "min-shutter-speed"

.field public static final KEY_OIS_EIS_SYNC:Ljava/lang/String; = "ois-eis-sync"

.field public static final KEY_OPTICAL_STABILIZATION:Ljava/lang/String; = "optical-stabilization"

.field public static final KEY_OPTICAL_ZOOM_RATIO_RANGE:Ljava/lang/String; = "optical-zoom-ratio-range"

.field public static final KEY_PEAKING:Ljava/lang/String; = "sony-cinema-peaking"

.field public static final KEY_PEAKING_COLOR:Ljava/lang/String; = "sony-cinema-peaking-color"

.field public static final KEY_PICTURE_SIZE:Ljava/lang/String; = "picture-size"

.field public static final KEY_PREFERRED_PREVIEW_SIZE_FOR_HDR_VIDEO:Ljava/lang/String; = "sony-preferred-preview-size-for-hdr-video"

.field public static final KEY_PREFERRED_PREVIEW_SIZE_FOR_STILL:Ljava/lang/String; = "sony-preferred-preview-size-for-still"

.field public static final KEY_PREFERRED_PREVIEW_SIZE_FOR_VIDEO:Ljava/lang/String; = "sony-preferred-preview-size-for-video"

.field public static final KEY_PREVIEW_FPS_RANGE:Ljava/lang/String; = "preview-fps-range"

.field public static final KEY_PREVIEW_SIZE:Ljava/lang/String; = "preview-size"

.field public static final KEY_SCENE_MODE:Ljava/lang/String; = "scene-mode"

.field public static final KEY_SENSOR_NAME:Ljava/lang/String; = "sensor-name"

.field public static final KEY_SENSOR_ORIENTAION:Ljava/lang/String; = "sensor-orientation"

.field public static final KEY_SHUTTER_SPEED:Ljava/lang/String; = "shutter-speed"

.field public static final KEY_SUPPORTED_HDR_ISO_RANGE:Ljava/lang/String; = "hdr-iso-range"

.field public static final KEY_SUPPORTED_ISO_RANGE:Ljava/lang/String; = "iso-range"

.field public static final KEY_USECASE:Ljava/lang/String; = "usecase"

.field public static final KEY_VAGUE_CONTROL_MODE:Ljava/lang/String; = "vague-control-mode"

.field public static final KEY_VIDEO_MULTI_FRAME_HDR_MODE:Ljava/lang/String; = "video-multi-frame-hdr-mode"

.field public static final KEY_VIDEO_SENSITIVITY_SMOOTHING_MODE:Ljava/lang/String; = "video-sensitivity-smoothing-mode"

.field public static final KEY_VIDEO_SIZE:Ljava/lang/String; = "video-size"

.field public static final KEY_VIDEO_SIZE_MAP:Ljava/lang/String; = "video-size-map"

.field public static final KEY_VIDEO_STABILIZATION_MODE:Ljava/lang/String; = "video-stabilization-mode"

.field public static final KEY_WHITE_BALANCE:Ljava/lang/String; = "whitebalance"

.field public static final KEY_WIDE_ZOOM_TARGET_RATIO:Ljava/lang/String; = "wide-zoom-target-ratio"

.field public static final LOOK_01:Ljava/lang/String; = "look_01"

.field public static final LOOK_02:Ljava/lang/String; = "look_02"

.field public static final LOOK_03:Ljava/lang/String; = "look_03"

.field public static final LOOK_04:Ljava/lang/String; = "look_04"

.field public static final LOOK_05:Ljava/lang/String; = "look_05"

.field public static final LOOK_06:Ljava/lang/String; = "look_06"

.field public static final LOOK_07:Ljava/lang/String; = "look_07"

.field public static final LOOK_08:Ljava/lang/String; = "look_08"

.field public static final LOOK_09:Ljava/lang/String; = "look_09"

.field public static final LOOK_10:Ljava/lang/String; = "look_10"

.field public static final LOOK_OFF:Ljava/lang/String; = "off"

.field public static final MANUAL_FOCUS_1M:Ljava/lang/Float;

.field public static final MANUAL_FOCUS_INFINITY:Ljava/lang/Float;

.field public static final MAX_ZOOM_STEP:I = 0x78

.field public static final OPTICAL_STABILIZATION_OFF:Ljava/lang/String; = "off"

.field public static final OPTICAL_STABILIZATION_ON:Ljava/lang/String; = "on"

.field public static final PEAKING_COLOR_BLUE:Ljava/lang/String; = "peaking-color-blue"

.field public static final PEAKING_COLOR_RED:Ljava/lang/String; = "peaking-color-red"

.field public static final PEAKING_COLOR_WHITE:Ljava/lang/String; = "peaking-color-white"

.field public static final PEAKING_COLOR_YELLOW:Ljava/lang/String; = "peaking-color-yellow"

.field public static final PEAKING_OFF:Ljava/lang/String; = "off"

.field public static final PEAKING_ON:Ljava/lang/String; = "on"

.field public static final POWER_SAVING_MODE_LOW_POWER:Ljava/lang/String; = "low"

.field public static final POWER_SAVING_MODE_OFF:Ljava/lang/String; = "off"

.field public static final POWER_SAVING_MODE_ULTRA_LOW_POWER:Ljava/lang/String; = "ultra-low"

.field public static final PREVIEW_FPS_MAX_INDEX:I = 0x1

.field public static final PREVIEW_FPS_MIN_INDEX:I = 0x0

.field public static final SCENE_MODE_ACTION:Ljava/lang/String; = "action"

.field public static final SCENE_MODE_AUTO:Ljava/lang/String; = "auto"

.field public static final SCENE_MODE_BABY:Ljava/lang/String; = "baby"

.field public static final SCENE_MODE_BACKLIGHT:Ljava/lang/String; = "backlight"

.field public static final SCENE_MODE_BACKLIGHT_PORTRAIT:Ljava/lang/String; = "backlight-portrait"

.field public static final SCENE_MODE_BARCODE:Ljava/lang/String; = "barcode"

.field public static final SCENE_MODE_BEACH:Ljava/lang/String; = "beach"

.field public static final SCENE_MODE_CANDLELIGHT:Ljava/lang/String; = "candlelight"

.field public static final SCENE_MODE_DARK:Ljava/lang/String; = "dark"

.field public static final SCENE_MODE_DISH:Ljava/lang/String; = "dish"

.field public static final SCENE_MODE_DOCUMENT:Ljava/lang/String; = "document"

.field public static final SCENE_MODE_FIREWORKS:Ljava/lang/String; = "fireworks"

.field public static final SCENE_MODE_LANDSCAPE:Ljava/lang/String; = "landscape"

.field public static final SCENE_MODE_NIGHT:Ljava/lang/String; = "night"

.field public static final SCENE_MODE_NIGHT_PORTRAIT:Ljava/lang/String; = "night-portrait"

.field public static final SCENE_MODE_PARTY:Ljava/lang/String; = "party"

.field public static final SCENE_MODE_PORTRAIT:Ljava/lang/String; = "portrait"

.field public static final SCENE_MODE_SNOW:Ljava/lang/String; = "snow"

.field public static final SCENE_MODE_SPORTS:Ljava/lang/String; = "sports"

.field public static final SCENE_MODE_SPOTLIGHT:Ljava/lang/String; = "spot-light"

.field public static final SCENE_MODE_STEADYPHOTO:Ljava/lang/String; = "steadyphoto"

.field public static final SCENE_MODE_SUNSET:Ljava/lang/String; = "sunset"

.field public static final SCENE_MODE_THEATRE:Ljava/lang/String; = "theatre"

.field private static final TAG:Ljava/lang/String; = "CameraParameters"

.field public static final USECASE_NONE:Ljava/lang/String; = "usecase_none"

.field public static final USECASE_STILL:Ljava/lang/String; = "usecase_still"

.field public static final USECASE_VIDEO:Ljava/lang/String; = "usecase_video"

.field public static final VAGUE_CONTROL_MODE_OFF:Ljava/lang/String; = "off"

.field public static final VAGUE_CONTROL_MODE_ON:Ljava/lang/String; = "on"

.field public static final VIDEO_HDR_OFF:Ljava/lang/String; = "off"

.field public static final VIDEO_HDR_ON:Ljava/lang/String; = "on-video-hdr"

.field public static final VIDEO_MULTI_FRAME_HDR_MODE_OFF:Ljava/lang/String; = "off"

.field public static final VIDEO_MULTI_FRAME_HDR_MODE_ON:Ljava/lang/String; = "on-multi-frame-hdr"

.field public static final VIDEO_SENSITIVITY_SMOOTHING_MODE_OFF:Ljava/lang/String; = "off"

.field public static final VIDEO_SENSITIVITY_SMOOTHING_MODE_ON:Ljava/lang/String; = "on"

.field public static final VIDEO_STABILIZATION_MODE_OFF:Ljava/lang/String; = "off"

.field public static final VIDEO_STABILIZATION_MODE_ON:Ljava/lang/String; = "on"

.field public static final VIDEO_STABILIZATION_MODE_ON_INTELLIGENT_ACTIVE:Ljava/lang/String; = "intelligent_active"

.field public static final WHITE_BALANCE_AUTO:Ljava/lang/String; = "auto"

.field public static final WHITE_BALANCE_CLOUDY_DAYLIGHT:Ljava/lang/String; = "cloudy-daylight"

.field public static final WHITE_BALANCE_CUSTOM1:Ljava/lang/String; = "custom1"

.field public static final WHITE_BALANCE_CUSTOM2:Ljava/lang/String; = "custom2"

.field public static final WHITE_BALANCE_CUSTOM3:Ljava/lang/String; = "custom3"

.field public static final WHITE_BALANCE_DAYLIGHT:Ljava/lang/String; = "daylight"

.field public static final WHITE_BALANCE_FLUORESCENT:Ljava/lang/String; = "fluorescent"

.field public static final WHITE_BALANCE_INCANDESCENT:Ljava/lang/String; = "incandescent"

.field public static final WHITE_BALANCE_OFF:Ljava/lang/String; = "off"

.field public static final WHITE_BALANCE_SHADE:Ljava/lang/String; = "shade"

.field public static final WHITE_BALANCE_TEMPERATURE1:Ljava/lang/String; = "temperature1"

.field public static final WHITE_BALANCE_TEMPERATURE2:Ljava/lang/String; = "temperature2"

.field public static final WHITE_BALANCE_TEMPERATURE3:Ljava/lang/String; = "temperature3"


# instance fields
.field private final mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

.field private mCaptureFps:I

.field private mFocusRects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private mFrameDuration:J

.field private mNeedApply:Z

.field private mNeedCreatePreviewSession:Z

.field private final mParameters:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private mPreviewFpsRange:Landroid/util/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private mRotation:I

.field private mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

.field private mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

.field private mWbRatio:[I

.field private mZoomRatio:F


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 266
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_1M:Ljava/lang/Float;

    const/4 v1, 0x0

    .line 267
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    sput-object v1, Lcom/sonymobile/cinemapro/device/CameraParameters;->MANUAL_FOCUS_INFINITY:Ljava/lang/Float;

    .line 345
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    sput v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_FOCUS_RANGE:F

    .line 347
    new-instance v0, Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x1

    new-array v2, v2, [Landroid/graphics/Rect;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    .line 348
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_FOCUS_RECTS:Ljava/util/List;

    .line 352
    new-instance v0, Landroid/util/Range;

    .line 353
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_PREVIEW_FPS_RANGE:Landroid/util/Range;

    const/high16 v0, 0x40000000    # 2.0f

    .line 368
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    sput-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_APERTURE:Ljava/lang/Float;

    return-void
.end method

.method public constructor <init>(Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;)V
    .locals 5

    .line 405
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 375
    iput v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mZoomRatio:F

    .line 377
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_FOCUS_RECTS:Ljava/util/List;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    .line 378
    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_PREVIEW_FPS_RANGE:Landroid/util/Range;

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mPreviewFpsRange:Landroid/util/Range;

    const/4 v0, 0x0

    .line 418
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 379
    iput v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mRotation:I

    .line 383
    sget-object v2, Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;->HDR_OFF:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    .line 393
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 399
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    .line 403
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mParameters:Ljava/util/Map;

    .line 406
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    .line 408
    const-string p0, "focus-mode"

    const-string p1, "auto"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    const-string p0, "sony-focus-area"

    const-string p1, "center"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 410
    sget p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_FOCUS_RANGE:F

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const-string p1, "sony-manual-focus"

    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p0, 0x32

    .line 411
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p1, "iso"

    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/32 p0, 0x3d0900

    .line 412
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string p1, "shutter-speed"

    invoke-interface {v2, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    const-string p0, "sony-ae-mode"

    const-string p1, "off"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    const-string p0, "sony-ae-region-mode"

    const-string v3, "multi"

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    const-string p0, "whitebalance"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    const-string p0, "awb-lock"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 417
    const-string p0, "sony-power-save-mode"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    const-string p0, "sony-awb-compensation-ab"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 419
    const-string p0, "sony-awb-compensation-gm"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide/16 v3, 0x0

    .line 420
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    const-string v3, "sony-shutter-speed-limit"

    invoke-interface {v2, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    const-string p0, "exposure-compensation-step"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 422
    const-string p0, "distortion-correction"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    const-string p0, "usecase"

    const-string v1, "usecase_video"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    const-string p0, "vague-control-mode"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 425
    const-string p0, "high-quality-snapshot-mode"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    const-string p0, "video-stabilization-mode"

    const-string v1, "intelligent_active"

    invoke-interface {v2, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    const-string p0, "optical-stabilization"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 428
    new-instance p0, Landroid/graphics/Rect;

    const/16 v1, 0x500

    const/16 v3, 0x2d0

    invoke-direct {p0, v0, v0, v1, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v4, "preview-size"

    invoke-interface {v2, v4, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v0, v0, v1, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    const-string v0, "picture-size"

    invoke-interface {v2, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    const-string p0, "sony-cinema-look"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    const-string p0, "sony-cinema-histogram"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    const-string p0, "aperture"

    sget-object v0, Lcom/sonymobile/cinemapro/device/CameraParameters;->DEFAULT_APERTURE:Ljava/lang/Float;

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    const-string p0, "video-multi-frame-hdr-mode"

    invoke-static {}, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;->getDefaultValue()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    move-result-object v0

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    const-string p0, "sony-cinema-peaking"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    const-string p0, "sony-cinema-peaking-color"

    const-string v0, "peaking-color-white"

    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 436
    const-string p0, "video-sensitivity-smoothing-mode"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    const-string p0, "sony-cinema-hybrid-zoom"

    invoke-interface {v2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private getKeyValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0

    .line 926
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mParameters:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 5

    .line 903
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    .line 904
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setKeyValue : key = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", value = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 907
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mParameters:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    if-eqz p2, :cond_2

    goto :goto_0

    .line 910
    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    :goto_0
    move v1, v2

    :cond_2
    if-eqz v1, :cond_4

    .line 915
    sget-boolean v3, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v3, :cond_3

    .line 916
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setKeyValue : value is changed from "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 918
    :cond_3
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mParameters:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 919
    iput-boolean v2, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    :cond_4
    return v1
.end method


# virtual methods
.method public applied()V
    .locals 1

    const/4 v0, 0x0

    .line 887
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    return-void
.end method

.method public createPreviewSessionRequestDone()V
    .locals 1

    const/4 v0, 0x0

    .line 899
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    return-void
.end method

.method public forceRequestCreatePreviewSession()V
    .locals 1

    const/4 v0, 0x1

    .line 895
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    return-void
.end method

.method public getAeMode()Ljava/lang/String;
    .locals 1

    .line 529
    const-string v0, "sony-ae-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getAeRegionMode()Ljava/lang/String;
    .locals 1

    .line 537
    const-string v0, "sony-ae-region-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getAperture()F
    .locals 1

    .line 639
    const-string v0, "aperture"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getAwbColorCompensationAb()F
    .locals 1

    .line 607
    const-string v0, "sony-awb-compensation-ab"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getAwbColorCompensationCustomGm()F
    .locals 1

    .line 623
    const-string v0, "sony-awb-compensation-custom-gm"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getAwbColorCompensationGm()F
    .locals 1

    .line 615
    const-string v0, "sony-awb-compensation-gm"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getAwbLock()Z
    .locals 1

    .line 570
    const-string v0, "awb-lock"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getCameraId()Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;
    .locals 0

    .line 441
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mCameraId:Lcom/sonymobile/cinemapro/device/CameraInfo$CameraId;

    return-object p0
.end method

.method public getCaptureFps()I
    .locals 0

    .line 707
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mCaptureFps:I

    return p0
.end method

.method public getDistortionCorrection()Ljava/lang/String;
    .locals 1

    .line 790
    const-string v0, "distortion-correction"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getExposureCompensation()I
    .locals 1

    .line 521
    const-string v0, "exposure-compensation-step"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getExposureTimeLimit()J
    .locals 2

    .line 457
    const-string v0, "sony-shutter-speed-limit"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getFocalLength()F
    .locals 1

    .line 631
    const-string v0, "focal-length"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getFocusArea()Ljava/lang/String;
    .locals 1

    .line 513
    const-string v0, "sony-focus-area"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getFocusMode()Ljava/lang/String;
    .locals 1

    .line 473
    const-string v0, "focus-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getFocusRange()F
    .locals 1

    .line 465
    const-string v0, "sony-manual-focus"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getFocusRectangles()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 501
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    .line 502
    sget-boolean v2, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getFocusRectangles() : rectangle = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    goto :goto_0

    .line 505
    :cond_1
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    return-object p0
.end method

.method public getFrameDuration()J
    .locals 2

    .line 690
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFrameDuration:J

    return-wide v0
.end method

.method public getHighQualitySnapshotMode()Ljava/lang/String;
    .locals 1

    .line 802
    const-string v0, "high-quality-snapshot-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getHistogram()Ljava/lang/String;
    .locals 1

    .line 830
    const-string v0, "sony-cinema-histogram"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getHybridZoom()Ljava/lang/String;
    .locals 1

    .line 875
    const-string v0, "sony-cinema-hybrid-zoom"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getIso()I
    .locals 1

    .line 586
    const-string v0, "iso"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getLook()Ljava/lang/String;
    .locals 1

    .line 822
    const-string v0, "sony-cinema-look"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getMfHdrMode()Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;
    .locals 1

    .line 810
    const-string v0, "video-multi-frame-hdr-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;

    return-object p0
.end method

.method public getOpticalStabilizationMode()Ljava/lang/String;
    .locals 1

    .line 814
    const-string v0, "optical-stabilization"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getPeaking()Ljava/lang/String;
    .locals 1

    .line 851
    const-string v0, "sony-cinema-peaking"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getPeakingColor()Ljava/lang/String;
    .locals 1

    .line 859
    const-string v0, "sony-cinema-peaking-color"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getPictureSize()Landroid/graphics/Rect;
    .locals 1

    .line 740
    const-string v0, "picture-size"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method public getPowerMode()Ljava/lang/String;
    .locals 1

    .line 449
    const-string v0, "sony-power-save-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getPreviewFpsRange()Landroid/util/Range;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Range<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 674
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mPreviewFpsRange:Landroid/util/Range;

    return-object p0
.end method

.method public getPreviewSize()Landroid/graphics/Rect;
    .locals 1

    .line 730
    const-string v0, "preview-size"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Rect;

    return-object p0
.end method

.method public getRotation()I
    .locals 0

    .line 843
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mRotation:I

    return p0
.end method

.method public getShutterSpeed()J
    .locals 2

    .line 578
    const-string v0, "shutter-speed"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getUsecase()Ljava/lang/String;
    .locals 1

    .line 794
    const-string v0, "usecase"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getVagueControlMode()Ljava/lang/String;
    .locals 1

    .line 798
    const-string v0, "vague-control-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getVideoHdr()Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;
    .locals 0

    .line 778
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    return-object p0
.end method

.method public getVideoSensitivitySmoothingMode()Ljava/lang/String;
    .locals 1

    .line 867
    const-string v0, "video-sensitivity-smoothing-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getVideoSize()Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;
    .locals 0

    .line 752
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    return-object p0
.end method

.method public getVideoStabilizationMode()Ljava/lang/String;
    .locals 1

    .line 806
    const-string v0, "video-stabilization-mode"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getWbTemperature()F
    .locals 1

    .line 558
    const-string v0, "sony-whitebalance-temperature"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    invoke-virtual {p0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    return p0
.end method

.method public getWhiteBalance()Ljava/lang/String;
    .locals 1

    .line 562
    const-string v0, "whitebalance"

    invoke-direct {p0, v0}, Lcom/sonymobile/cinemapro/device/CameraParameters;->getKeyValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getWhiteBalanceRatio()[I
    .locals 0

    .line 550
    iget-object p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mWbRatio:[I

    return-object p0
.end method

.method public getZoomRatio()F
    .locals 0

    .line 599
    iget p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mZoomRatio:F

    return p0
.end method

.method public needApply()Z
    .locals 0

    .line 883
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    return p0
.end method

.method public needCreatePreviewSession()Z
    .locals 0

    .line 891
    iget-boolean p0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    return p0
.end method

.method public requestApply()V
    .locals 1

    const/4 v0, 0x1

    .line 879
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    return-void
.end method

.method public setAeMode(Ljava/lang/String;)V
    .locals 1

    .line 525
    const-string v0, "sony-ae-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAeRegionMode(Ljava/lang/String;)V
    .locals 1

    .line 533
    const-string v0, "sony-ae-region-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAperture(F)V
    .locals 1

    .line 635
    const-string v0, "aperture"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAwbColorCompensationAb(F)V
    .locals 1

    .line 603
    const-string v0, "sony-awb-compensation-ab"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAwbColorCompensationCustomGm(F)V
    .locals 1

    .line 619
    const-string v0, "sony-awb-compensation-custom-gm"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAwbColorCompensationGm(F)V
    .locals 1

    .line 611
    const-string v0, "sony-awb-compensation-gm"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setAwbLock(Z)V
    .locals 1

    .line 566
    const-string v0, "awb-lock"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setCaptureFps(I)V
    .locals 2

    .line 711
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setCaptureFps() : captureFps = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 713
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mCaptureFps:I

    if-ne v0, p1, :cond_1

    return-void

    .line 717
    :cond_1
    iput p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mCaptureFps:I

    const/4 p1, 0x1

    .line 719
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 720
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    return-void
.end method

.method public setDistortionCorrection(Ljava/lang/String;)V
    .locals 1

    .line 782
    const-string v0, "distortion-correction"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setExposureCompensation(I)V
    .locals 1

    .line 517
    const-string v0, "exposure-compensation-step"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setExposureTimeLimit(J)V
    .locals 1

    .line 453
    const-string v0, "sony-shutter-speed-limit"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setFocalLength(F)V
    .locals 1

    .line 627
    const-string v0, "focal-length"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setFocusArea(Ljava/lang/String;)V
    .locals 1

    .line 509
    const-string v0, "sony-focus-area"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setFocusMode(Ljava/lang/String;)V
    .locals 1

    .line 469
    const-string v0, "focus-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setFocusRange(F)V
    .locals 1

    .line 461
    const-string v0, "sony-manual-focus"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setFocusRectangles(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    .line 478
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 479
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 483
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 486
    :goto_0
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 487
    iget-object v1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Rect;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 495
    :goto_1
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFocusRects:Ljava/util/List;

    const/4 p1, 0x1

    .line 496
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method public setFrameDuration(J)V
    .locals 2

    .line 694
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setFrameDuration() : frameDuration = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 696
    :cond_0
    iget-wide v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFrameDuration:J

    cmp-long v0, v0, p1

    if-nez v0, :cond_1

    return-void

    .line 700
    :cond_1
    iput-wide p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mFrameDuration:J

    const/4 p1, 0x1

    .line 702
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 703
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    return-void
.end method

.method public setHistogram(Ljava/lang/String;)V
    .locals 1

    .line 826
    const-string v0, "sony-cinema-histogram"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setHybridZoom(Ljava/lang/String;)V
    .locals 1

    .line 871
    const-string v0, "sony-cinema-hybrid-zoom"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setIso(I)V
    .locals 1

    .line 582
    const-string v0, "iso"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setLook(Ljava/lang/String;)V
    .locals 1

    .line 818
    const-string v0, "sony-cinema-look"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setMfHdrMode(Lcom/sonymobile/cinemapro/configuration/parameters/MfHdrMode;)V
    .locals 1

    .line 760
    const-string v0, "video-multi-frame-hdr-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 761
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    :cond_0
    return-void
.end method

.method public setOpticalStabilizationMode(Ljava/lang/String;)V
    .locals 1

    .line 766
    const-string v0, "optical-stabilization"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setPeaking(Ljava/lang/String;)V
    .locals 1

    .line 847
    const-string v0, "sony-cinema-peaking"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setPeakingColor(Ljava/lang/String;)V
    .locals 1

    .line 855
    const-string v0, "sony-cinema-peaking-color"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setPictureSize(Landroid/graphics/Rect;)V
    .locals 1

    .line 734
    const-string v0, "picture-size"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 735
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    :cond_0
    return-void
.end method

.method public setPowerMode(Ljava/lang/String;)V
    .locals 1

    .line 445
    const-string v0, "sony-power-save-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setPreviewFpsRange(II)V
    .locals 2

    .line 678
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPreviewFpsRange() : min = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", max = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 680
    :cond_0
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mPreviewFpsRange:Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_1

    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mPreviewFpsRange:Landroid/util/Range;

    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p2, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 685
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 686
    new-instance v0, Landroid/util/Range;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    iput-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mPreviewFpsRange:Landroid/util/Range;

    return-void
.end method

.method public setPreviewSize(Landroid/graphics/Rect;)V
    .locals 1

    .line 724
    const-string v0, "preview-size"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 725
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    :cond_0
    return-void
.end method

.method public setRotation(I)V
    .locals 2

    .line 834
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setRotation() : orientation = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 836
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mRotation:I

    if-eq p1, v0, :cond_1

    const/4 v0, 0x1

    .line 837
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 838
    iput p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mRotation:I

    :cond_1
    return-void
.end method

.method public setShutterSpeed(J)V
    .locals 1

    .line 574
    const-string v0, "shutter-speed"

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setVideoHdr(Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;)V
    .locals 1

    .line 770
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    if-eq v0, p1, :cond_0

    .line 771
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoHdr:Lcom/sonymobile/cinemapro/configuration/parameters/VideoHdr;

    const/4 p1, 0x1

    .line 772
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    .line 773
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    :cond_0
    return-void
.end method

.method public setVideoSensitivitySmoothingMode(Ljava/lang/String;)V
    .locals 1

    .line 863
    const-string v0, "video-sensitivity-smoothing-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setVideoSize(Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;)V
    .locals 1

    .line 744
    iget-object v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    if-eq v0, p1, :cond_0

    .line 745
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mVideoSize:Lcom/sonymobile/cinemapro/configuration/parameters/VideoSize;

    const/4 p1, 0x1

    .line 746
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedCreatePreviewSession:Z

    .line 747
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    :cond_0
    return-void
.end method

.method public setVideoStabilizationMode(Ljava/lang/String;)V
    .locals 1

    .line 756
    const-string v0, "video-stabilization-mode"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setWbTemperature(F)V
    .locals 1

    .line 554
    const-string v0, "sony-whitebalance-temperature"

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setWhiteBalance(Ljava/lang/String;)V
    .locals 1

    .line 541
    const-string v0, "whitebalance"

    invoke-direct {p0, v0, p1}, Lcom/sonymobile/cinemapro/device/CameraParameters;->setKeyValue(Ljava/lang/String;Ljava/lang/Object;)Z

    return-void
.end method

.method public setWhiteBalanceRatio([I)V
    .locals 0

    .line 545
    iput-object p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mWbRatio:[I

    const/4 p1, 0x1

    .line 546
    iput-boolean p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    return-void
.end method

.method public setZoomRatio(F)V
    .locals 2

    .line 590
    sget-boolean v0, Lcom/sonymobile/cinemapro/common/util/CamLog;->VERBOSE:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setZoom() : zoomRatio = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/sonymobile/cinemapro/common/util/CamLog;->d([Ljava/lang/String;)V

    .line 592
    :cond_0
    iget v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mZoomRatio:F

    cmpl-float v0, p1, v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    .line 593
    iput-boolean v0, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mNeedApply:Z

    .line 594
    iput p1, p0, Lcom/sonymobile/cinemapro/device/CameraParameters;->mZoomRatio:F

    :cond_1
    return-void
.end method
