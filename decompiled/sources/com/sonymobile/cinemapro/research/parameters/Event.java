package com.sonymobile.cinemapro.research.parameters;

/* JADX INFO: loaded from: classes.dex */
public class Event {
    public static final String TAG = "Event";

    private interface Action {
    }

    public enum Afkey {
        POS_A,
        POS_B,
        VOL_PLUS,
        VOL_MINUS,
        UP,
        DOWN,
        CENTER
    }

    public enum CameraKey {
        CAMERA_KEY
    }

    public enum CaptureTrigger {
        SW_BUTTON,
        CAMERA_KEY,
        VOLUME_KEY
    }

    public enum ChangeLocation {
        MENU,
        ZOOM_SLIDER,
        T_W_BUTTON,
        VOLUME_KEY,
        AUTO_BUTTON,
        PREVIEW_FOOTER,
        PREVIEW_TAB
    }

    public enum ChangeSettingAction implements Action {
        SET,
        CANCEL
    }

    public enum CreateProjectAction implements Action {
        CREATE,
        CANCEL,
        LOAD
    }

    public enum Disp {
        DISP
    }

    public enum FrameLine {
        FRAME_LINE
    }

    public enum GlobalMenuSetting {
        WIND_NOISE_REDUCTION,
        METER_MANUAL,
        TIPS
    }

    public enum Gridline {
        GRID_LINE
    }

    public enum HorizontalLevelMeter {
        HORIZONTAL_LEVEL_METER
    }

    private interface Label {
    }

    public enum LaunchedBy {
        HOME,
        CINEMA_ARCHIVE
    }

    public enum MemoryOrRecall {
        MEMORY,
        RECALL
    }

    public enum Mic {
        MIC,
        EXTERNAL
    }

    public enum RecordButtonPosition {
        RECORD_BUTTON_POSITION
    }

    public enum RemainingMemoryFormat {
        REMAINING_MEMORY_FORMAT
    }

    public enum SetShutterSpeedType {
        AUTO
    }

    public enum StopOperation implements Action {
        USER_STOP,
        THERMAL_STOP
    }

    public enum Temperature {
        TEMPERATURE
    }

    public enum ThermalMitigation implements Action {
        FAIL_TO_START,
        FORCE_QUIT,
        HEATED_OVER_COOLING_LOW,
        HEATED_OVER_COOLING_ULTRA_LOW,
        HEATED_OVER_COOLING_LOW_ON_STARTUP,
        HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP
    }

    public enum Tips {
        START
    }

    public enum VolumeKey {
        VOLUME_KEY
    }

    public enum WindNoiseReduction {
        START
    }

    public enum Zoom {
        ZOOM
    }

    public enum ForceQuit implements Label {
        DURING_PREVIEW,
        DURING_RECORDING;

        public static ForceQuit getType(boolean z) {
            return z ? DURING_RECORDING : DURING_PREVIEW;
        }
    }
}
