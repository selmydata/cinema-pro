package com.sonymobile.cinemapro.device;

/* JADX INFO: loaded from: classes.dex */
public class CameraParameterConverter {

    public enum AwbMode {
        OFF("off", 0),
        AUTO("auto", 1),
        INCANDESCENT(CameraParameters.WHITE_BALANCE_INCANDESCENT, 2),
        FLUORESCENT(CameraParameters.WHITE_BALANCE_FLUORESCENT, 3),
        DAYLIGHT(CameraParameters.WHITE_BALANCE_DAYLIGHT, 5),
        CLOUDY_DAYLIGHT(CameraParameters.WHITE_BALANCE_CLOUDY_DAYLIGHT, 6),
        SHADE(CameraParameters.WHITE_BALANCE_SHADE, 8);

        private String mAwbModeApi1;
        private int mAwbModeApi2;

        AwbMode(String str, int i) {
            this.mAwbModeApi1 = str;
            this.mAwbModeApi2 = i;
        }

        public static String getApi1Value(int i) {
            for (AwbMode awbMode : values()) {
                if (awbMode.mAwbModeApi2 == i) {
                    return awbMode.mAwbModeApi1;
                }
            }
            return null;
        }

        public static int getApi2Value(String str) {
            for (AwbMode awbMode : values()) {
                if (awbMode.mAwbModeApi1.equals(str)) {
                    return awbMode.mAwbModeApi2;
                }
            }
            return 0;
        }

        public static boolean isWhiteBalanceCustomParameter(String str) {
            return CameraParameters.WHITE_BALANCE_CUSTOM1.equals(str) || CameraParameters.WHITE_BALANCE_CUSTOM2.equals(str) || CameraParameters.WHITE_BALANCE_CUSTOM3.equals(str);
        }

        public static boolean isWhiteBalanceTemperatureParameter(String str) {
            return CameraParameters.WHITE_BALANCE_TEMPERATURE1.equals(str) || CameraParameters.WHITE_BALANCE_TEMPERATURE2.equals(str) || CameraParameters.WHITE_BALANCE_TEMPERATURE3.equals(str);
        }
    }

    public enum SceneMode {
        AUTO("auto", 100),
        PORTRAIT(CameraParameters.SCENE_MODE_PORTRAIT, 3),
        NIGHT_PORTRAIT(CameraParameters.SCENE_MODE_NIGHT_PORTRAIT, 6),
        LANDSCAPE(CameraParameters.SCENE_MODE_LANDSCAPE, 4),
        NIGHT(CameraParameters.SCENE_MODE_NIGHT, 5),
        SNOW(CameraParameters.SCENE_MODE_SNOW, 9),
        SPORTS(CameraParameters.SCENE_MODE_SPORTS, 13),
        PARTY(CameraParameters.SCENE_MODE_PARTY, 14),
        BEACH(CameraParameters.SCENE_MODE_BEACH, 8),
        FIREWORKS(CameraParameters.SCENE_MODE_FIREWORKS, 12),
        ACTION(CameraParameters.SCENE_MODE_ACTION, 2),
        THEATRE(CameraParameters.SCENE_MODE_THEATRE, 7),
        SUNSET(CameraParameters.SCENE_MODE_SUNSET, 10),
        STEADYPHOTO(CameraParameters.SCENE_MODE_STEADYPHOTO, 11),
        CANDLELIGHT(CameraParameters.SCENE_MODE_CANDLELIGHT, 15),
        DOCUMENT(CameraParameters.SCENE_MODE_DOCUMENT, 101),
        BACKLIGHT(CameraParameters.SCENE_MODE_BACKLIGHT, 102),
        BACKLIGHT_PORTRAIT(CameraParameters.SCENE_MODE_BACKLIGHT_PORTRAIT, 103),
        DARK(CameraParameters.SCENE_MODE_DARK, 104),
        BABY(CameraParameters.SCENE_MODE_BABY, 105),
        SPOTLIGHT(CameraParameters.SCENE_MODE_SPOTLIGHT, 106),
        DISH(CameraParameters.SCENE_MODE_DISH, 107),
        BARCODE(CameraParameters.SCENE_MODE_BARCODE, 16);

        private String mSceneModeApi1;
        private int mSceneModeApi2;

        SceneMode(String str, int i) {
            this.mSceneModeApi1 = str;
            this.mSceneModeApi2 = i;
        }

        public static String getApi1Value(int i) {
            for (SceneMode sceneMode : values()) {
                if (sceneMode.mSceneModeApi2 == i) {
                    return sceneMode.mSceneModeApi1;
                }
            }
            return null;
        }

        public static int getApi2Value(String str) {
            for (SceneMode sceneMode : values()) {
                if (sceneMode.mSceneModeApi1.equals(str)) {
                    return sceneMode.mSceneModeApi2;
                }
            }
            return 100;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.mSceneModeApi1;
        }

        private int getSceneValue() {
            return this.mSceneModeApi2;
        }

        public static SceneMode getSceneMode(int i) {
            SceneMode[] sceneModeArrValues = values();
            for (int i2 = 0; i2 < sceneModeArrValues.length; i2++) {
                if (sceneModeArrValues[i2].getSceneValue() == i) {
                    return sceneModeArrValues[i2];
                }
            }
            return null;
        }
    }

    enum FocusMode {
        AUTO("auto", 1),
        INFINITY(CameraParameters.FOCUS_MODE_INFINITY, 0),
        FIXED(CameraParameters.FOCUS_MODE_FIXED, 0),
        CONTINUOUS_VIDEO(CameraParameters.FOCUS_MODE_CONTINUOUS_VIDEO, 3),
        CONTINUOUS_PICTURE(CameraParameters.FOCUS_MODE_CONTINUOUS_PICTURE, 4),
        MANUAL(CameraParameters.FOCUS_MODE_MANUAL, 0);

        private String mApi1Value;
        private int mApi2Value;

        FocusMode(String str, int i) {
            this.mApi1Value = str;
            this.mApi2Value = i;
        }

        static int getApi2Value(String str) {
            for (FocusMode focusMode : values()) {
                if (focusMode.mApi1Value.equals(str)) {
                    return focusMode.mApi2Value;
                }
            }
            return 1;
        }
    }

    enum FocusArea {
        CENTER(CameraParameters.FOCUS_AREA_CENTER, 0),
        FACE(CameraParameters.FOCUS_AREA_FACE, 2),
        MULTI("multi", 1),
        USER(CameraParameters.FOCUS_AREA_USER, 3);

        private String mApi1Value;
        private int mApi2Value;

        FocusArea(String str, int i) {
            this.mApi1Value = str;
            this.mApi2Value = i;
        }

        static int getApi2Value(String str) {
            for (FocusArea focusArea : values()) {
                if (focusArea.mApi1Value.equals(str)) {
                    return focusArea.mApi2Value;
                }
            }
            return 0;
        }
    }

    enum PowerSaveMode {
        OFF("off", 0),
        LOW(CameraParameters.POWER_SAVING_MODE_LOW_POWER, 1),
        ULTRA_LOW(CameraParameters.POWER_SAVING_MODE_ULTRA_LOW_POWER, 2);

        private String mApi1Value;
        private int mApi2Value;

        PowerSaveMode(String str, int i) {
            this.mApi1Value = str;
            this.mApi2Value = i;
        }

        static int getApi2Value(String str) {
            for (PowerSaveMode powerSaveMode : values()) {
                if (powerSaveMode.mApi1Value.equals(str)) {
                    return powerSaveMode.mApi2Value;
                }
            }
            return 0;
        }
    }

    enum VideoMfHdrMode {
        ON(CameraParameters.VIDEO_MULTI_FRAME_HDR_MODE_ON, 1),
        OFF("off", 0);

        private final String mApi1Value;
        private final int mApi2Value;

        VideoMfHdrMode(String str, int i) {
            this.mApi1Value = str;
            this.mApi2Value = i;
        }

        static int getApi2Value(String str) {
            for (VideoMfHdrMode videoMfHdrMode : values()) {
                if (videoMfHdrMode.mApi1Value.equals(str)) {
                    return videoMfHdrMode.mApi2Value;
                }
            }
            return 0;
        }
    }

    static class AeMode {
        AeMode() {
        }

        /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
        static int getApi2Value(String str) {
            str.hashCode();
            byte b = -1;
            switch (str.hashCode()) {
                case -764369746:
                    if (str.equals(CameraParameters.AE_MODE_SEMI_AUTO)) {
                        b = 0;
                    }
                    break;
                case 109935:
                    if (str.equals("off")) {
                        b = 1;
                    }
                    break;
                case 3005871:
                    if (str.equals("auto")) {
                        b = 2;
                    }
                    break;
                case 518043376:
                    if (str.equals(CameraParameters.AE_MODE_ISO_PRIO)) {
                        b = 3;
                    }
                    break;
                case 2086525064:
                    if (str.equals(CameraParameters.AE_MODE_SHUTTER_PRIO)) {
                        b = 4;
                    }
                    break;
            }
            switch (b) {
                case 0:
                    return 13;
                case 1:
                default:
                    return 0;
                case 2:
                    return 1;
                case 3:
                    return 5;
                case 4:
                    return 9;
            }
        }
    }

    static class AeRegionMode {
        AeRegionMode() {
        }

        static int getApi2Value(String str) {
            str.hashCode();
            if (str.equals(CameraParameters.AE_REGION_MODE_SPOT)) {
                return 2;
            }
            str.equals("multi");
            return 3;
        }
    }

    static class DistortionCorrection {
        DistortionCorrection() {
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            if (str.equals("off")) {
                return 0;
            }
            return !str.equals(CameraParameters.DISTORTION_CORRECTION_FAST) ? null : 1;
        }
    }

    public static class Usecase {
        public static String getApi1Value(int i) {
            if (i == 0) {
                return CameraParameters.USECASE_NONE;
            }
            if (i == 1) {
                return CameraParameters.USECASE_STILL;
            }
            if (i != 2) {
                return null;
            }
            return CameraParameters.USECASE_VIDEO;
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            switch (str) {
                case "usecase_none":
                    return 0;
                case "usecase_still":
                    return 1;
                case "usecase_video":
                    return 2;
                default:
                    return null;
            }
        }
    }

    static class VagueControlMode {
        VagueControlMode() {
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            if (str.equals("on")) {
                return 1;
            }
            return !str.equals("off") ? null : 0;
        }
    }

    static class HighQualitySnapshotMode {
        HighQualitySnapshotMode() {
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            if (str.equals("off")) {
                return 0;
            }
            return !str.equals("auto") ? null : 1;
        }
    }

    static class VideoStabilizationMode {
        VideoStabilizationMode() {
        }

        static Integer getVendorValue(String str) {
            str.hashCode();
            switch (str) {
                case "on":
                    return 1;
                case "off":
                    return 0;
                case "intelligent_active":
                    return 2;
                default:
                    return null;
            }
        }

        static Integer getVanillaValue(String str) {
            str.hashCode();
            switch (str) {
                case "on":
                case "intelligent_active":
                    return 1;
                case "off":
                    return 0;
                default:
                    return null;
            }
        }
    }

    static class Look {
        Look() {
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            switch (str) {
                case "off":
                    return 0;
                case "look_01":
                    return 1;
                case "look_02":
                    return 2;
                case "look_03":
                    return 3;
                case "look_04":
                    return 4;
                case "look_05":
                    return 5;
                case "look_06":
                    return 6;
                case "look_07":
                    return 7;
                case "look_08":
                    return 8;
                case "look_09":
                    return 9;
                case "look_10":
                    return 10;
                default:
                    return null;
            }
        }
    }

    public static class Histogram {
        public static String getApi1Value(int i) {
            if (i == 0) {
                return "off";
            }
            if (i == 1) {
                return CameraParameters.HISTOGRAM_LUMINANCE;
            }
            if (i != 2) {
                return null;
            }
            return CameraParameters.HISTOGRAM_RGB;
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            switch (str) {
                case "off":
                    return 0;
                case "rgb":
                    return 2;
                case "luminance":
                    return 1;
                default:
                    return null;
            }
        }
    }

    public static class SensitivitySmoothingMode {
        public static String getApi1Value(int i) {
            if (i == 0) {
                return "off";
            }
            if (i != 1) {
                return null;
            }
            return "on";
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            if (str.equals("on")) {
                return 1;
            }
            return !str.equals("off") ? null : 0;
        }
    }

    public static class PeakingMode {
        public static String getApi1Value(int i) {
            if (i == 0) {
                return "off";
            }
            if (i == 1) {
                return CameraParameters.PEAKING_COLOR_WHITE;
            }
            if (i == 2) {
                return CameraParameters.PEAKING_COLOR_RED;
            }
            if (i == 3) {
                return CameraParameters.PEAKING_COLOR_YELLOW;
            }
            if (i != 4) {
                return null;
            }
            return CameraParameters.PEAKING_COLOR_BLUE;
        }

        static Integer getApi2Value(String str, String str2) {
            if (str.equals("off")) {
                return 0;
            }
            str2.hashCode();
            switch (str2) {
                case "peaking-color-blue":
                    return 4;
                case "peaking-color-white":
                    return 1;
                case "peaking-color-yellow":
                    return 3;
                case "peaking-color-red":
                    return 2;
                default:
                    return null;
            }
        }
    }

    public static class HybridZoomMode {
        public static String getApi1Value(int i) {
            if (i == 0) {
                return "off";
            }
            if (i != 1) {
                return null;
            }
            return "auto";
        }

        static Integer getApi2Value(String str) {
            str.hashCode();
            if (str.equals("off")) {
                return 0;
            }
            return !str.equals("auto") ? null : 1;
        }
    }
}
