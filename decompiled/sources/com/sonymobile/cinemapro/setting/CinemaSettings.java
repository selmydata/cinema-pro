package com.sonymobile.cinemapro.setting;

import android.os.Handler;
import android.text.TextUtils;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.configuration.parameters.CapturingMode;
import com.sonymobile.cinemapro.preference.CinemaProPreferences;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.FocusSpeed;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public class CinemaSettings {
    private static final HashMap<CinemaSettingKeys.Key, GetCommand> sGetCommandMap;
    private static final HashMap<CinemaSettingKeys.Key, GetOptionsCommand> sGetOptionsCommandMap;
    private static CinemaSettings sInstance;
    private static final HashMap<CinemaSettingKeys.Key, SetCommand> sSetCommandMap;
    private final CopyOnWriteArrayList<CinemaSettingChangedListener> mListeners = new CopyOnWriteArrayList<>();
    private final Map<CinemaSettingChangedListener, Handler> mHandlersMap = new HashMap();
    private final Map<CinemaSettingKeys.Key, Object> mSetValues = new HashMap();
    private final CinemaProPreferences mPreferences = new CinemaProPreferences(CinemaProApplication.getContext());

    public interface CinemaSettingChangedListener {
        <T> void onSettingChanged(CinemaSettingKeys.Key<T> key, T t);
    }

    private interface GetCommand {
        <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key);
    }

    private interface GetOptionsCommand {
        <T> T[] getOptions(CinemaSettingKeys.Key<T> key);
    }

    private interface SetCommand {
        <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t);
    }

    static {
        HashMap<CinemaSettingKeys.Key, GetCommand> map = new HashMap<>();
        sGetCommandMap = map;
        map.put(CinemaSettingKeys.KEY_VERSION, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.1
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Integer.valueOf(cinemaSettings.mPreferences.getInt(key.getName(), 0));
            }
        });
        map.put(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.2
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidRecordButtonPosition(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.3
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), ((Boolean) key.getDefault()).booleanValue()));
            }
        });
        map.put(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.4
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidFocusLabelPosition(key, cinemaSettings.mPreferences.getInt(key.getName(), -1));
            }
        });
        map.put(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.5
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidFocusLabelPosition(key, cinemaSettings.mPreferences.getInt(key.getName(), -1));
            }
        });
        map.put(CinemaSettingKeys.KEY_LAST_PROJECT_NAME, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.6
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.mPreferences.getString(key.getName(), null);
            }
        });
        map.put(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.7
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidLastStorageType(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_LAST_PROJECT_STARTED, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.8
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.9
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidCapturingMode(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_REQUEST_TUTORIAL, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.10
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_FRAME_LINE, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.11
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidFrameLine(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_GRID_LINE, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.12
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidGridLine(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.13
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) new Float(cinemaSettings.mPreferences.getFloat(key.getName(), 0.0f));
            }
        });
        map.put(CinemaSettingKeys.KEY_AUDIO_LEVEL, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.14
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidAudioLevel(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_DISP, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.15
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidDisp(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.16
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidFocusSpeed(cinemaSettings.mPreferences.getFloat(key.getName(), 0.0f));
            }
        });
        map.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.17
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.18
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.19
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_MIC, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.20
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidMicKey(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_CAMERA_KEY, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.21
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidCameraKey(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_VOLUME_KEY, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.22
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidVolumeKey(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        map.put(CinemaSettingKeys.KEY_REQUEST_CTA_PERMISSION, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.23
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), false));
            }
        });
        map.put(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.24
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) Boolean.valueOf(cinemaSettings.mPreferences.getBoolean(key.getName(), true));
            }
        });
        map.put(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT, new GetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.25
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetCommand
            public <T> T getValue(CinemaSettings cinemaSettings, CinemaSettingKeys.Key<T> key) {
                return (T) cinemaSettings.correctToValidRemainingMemoryFormat(cinemaSettings.mPreferences.getString(key.getName(), null));
            }
        });
        HashMap<CinemaSettingKeys.Key, SetCommand> map2 = new HashMap<>();
        sSetCommandMap = map2;
        map2.put(CinemaSettingKeys.KEY_VERSION, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.26
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setInt(key.getName(), ((Integer) t).intValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.27
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((RecordButtonPosition) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.28
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_1ST, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.29
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setInt(key.getName(), ((Integer) t).intValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_FOCUS_LABEL_POSITION_2ND, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.30
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setInt(key.getName(), ((Integer) t).intValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_LAST_PROJECT_NAME, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.31
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), (String) t);
            }
        });
        map2.put(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.32
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((StorageType) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_LAST_PROJECT_STARTED, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.33
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.34
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((CapturingMode) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_REQUEST_TUTORIAL, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.35
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_FRAME_LINE, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.36
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((FrameLine) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_GRID_LINE, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.37
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((GridLine) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.38
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setFloat(key.getName(), ((Float) t).floatValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_AUDIO_LEVEL, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.39
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), String.valueOf(((AudioLevel) t).getAudioLevelValue()));
            }
        });
        map2.put(CinemaSettingKeys.KEY_DISP, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.40
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((Disp) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.41
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setFloat(key.getName(), ((FocusSpeed) t).getFocusSpeedValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_SLOW_VIDEO_RESTRICTION, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.42
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HIGH_TEMP_WARNING, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.43
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_DO_NOT_SHOW_AGAIN_HDR_HIGH_QUALITY, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.44
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_MIC, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.45
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((Mic) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_CAMERA_KEY, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.46
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((CameraKey) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_VOLUME_KEY, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.47
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((VolumeKey) t).name());
            }
        });
        map2.put(CinemaSettingKeys.KEY_REQUEST_CTA_PERMISSION, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.48
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.49
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setBoolean(key.getName(), ((Boolean) t).booleanValue());
            }
        });
        map2.put(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT, new SetCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.50
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.SetCommand
            public <T> void setValue(CinemaProPreferences cinemaProPreferences, CinemaSettingKeys.Key<T> key, T t) {
                cinemaProPreferences.setString(key.getName(), ((RemainingMemoryFormat) t).name());
            }
        });
        HashMap<CinemaSettingKeys.Key, GetOptionsCommand> map3 = new HashMap<>();
        sGetOptionsCommandMap = map3;
        map3.put(CinemaSettingKeys.KEY_FRAME_LINE, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.51
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) FrameLine.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.52
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) RecordButtonPosition.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_GRID_LINE, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.53
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) GridLine.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_AUDIO_LEVEL, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.54
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) AudioLevel.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_DISP, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.55
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) Disp.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.56
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) FocusSpeed.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_MIC, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.57
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) Mic.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_CAMERA_KEY, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.58
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) CameraKey.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_VOLUME_KEY, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.59
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) VolumeKey.values();
            }
        });
        map3.put(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT, new GetOptionsCommand() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.60
            /* JADX WARN: Multi-variable type inference failed */
            @Override // com.sonymobile.cinemapro.setting.CinemaSettings.GetOptionsCommand
            public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
                return (T[]) RemainingMemoryFormat.values();
            }
        });
        sInstance = new CinemaSettings();
    }

    private CinemaSettings() {
    }

    public static synchronized CinemaSettings getInstance() {
        if (CinemaSettingsMigrator.isCompleted()) {
        } else {
            throw new RuntimeException("Invoked when migrate has not completed.");
        }
        return sInstance;
    }

    public synchronized <T> T get(CinemaSettingKeys.Key<T> key) {
        T t;
        if (this.mSetValues.containsKey(key)) {
            t = (T) this.mSetValues.get(key);
        } else {
            GetCommand getCommand = sGetCommandMap.get(key);
            t = getCommand != null ? (T) getCommand.getValue(this, key) : null;
        }
        if (CamLog.DEBUG) {
            CamLog.m77d("key : " + key.getName() + " , value : " + t);
        }
        return t;
    }

    public synchronized <T> void set(CinemaSettingKeys.Key<T> key, T t) {
        if (CamLog.DEBUG) {
            CamLog.m77d("key : " + key.getName() + " , value : " + t);
        }
        if (key != null && t != null) {
            this.mSetValues.put(key, t);
            onSettingChanged(key, t);
        }
    }

    public synchronized void apply() {
        for (CinemaSettingKeys.Key key : this.mSetValues.keySet()) {
            SetCommand setCommand = sSetCommandMap.get(key);
            if (setCommand != null) {
                setCommand.setValue(this.mPreferences, key, this.mSetValues.get(key));
            }
        }
        this.mPreferences.apply();
        this.mSetValues.clear();
    }

    public <T> T[] getOptions(CinemaSettingKeys.Key<T> key) {
        GetOptionsCommand getOptionsCommand = sGetOptionsCommandMap.get(key);
        if (getOptionsCommand != null) {
            return (T[]) getOptionsCommand.getOptions(key);
        }
        return (T[]) new Object[0];
    }

    public void registerCinemaSettingChangedListener(CinemaSettingChangedListener cinemaSettingChangedListener, Handler handler) {
        this.mListeners.addIfAbsent(cinemaSettingChangedListener);
        this.mHandlersMap.put(cinemaSettingChangedListener, handler);
    }

    public void unregisterCinemaSettingChangedListener(CinemaSettingChangedListener cinemaSettingChangedListener) {
        this.mListeners.remove(cinemaSettingChangedListener);
        this.mHandlersMap.remove(cinemaSettingChangedListener);
    }

    private <T> void onSettingChanged(final CinemaSettingKeys.Key<T> key, final T t) {
        for (final CinemaSettingChangedListener cinemaSettingChangedListener : this.mListeners) {
            Handler handler = this.mHandlersMap.get(cinemaSettingChangedListener);
            if (handler != null) {
                handler.post(new Runnable() { // from class: com.sonymobile.cinemapro.setting.CinemaSettings.61
                    @Override // java.lang.Runnable
                    public void run() {
                        cinemaSettingChangedListener.onSettingChanged(key, t);
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public StorageType correctToValidLastStorageType(String str) {
        for (StorageType storageType : StorageType.values()) {
            if (TextUtils.equals(storageType.name(), str)) {
                return storageType;
            }
        }
        return (StorageType) correctToDefault(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RecordButtonPosition correctToValidRecordButtonPosition(String str) {
        for (RecordButtonPosition recordButtonPosition : RecordButtonPosition.values()) {
            if (TextUtils.equals(recordButtonPosition.name(), str)) {
                return recordButtonPosition;
            }
        }
        return (RecordButtonPosition) correctToDefault(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Integer correctToValidFocusLabelPosition(CinemaSettingKeys.Key<Integer> key, int i) {
        if (i >= 0 && i <= 999) {
            return Integer.valueOf(i);
        }
        return (Integer) correctToDefault(key);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CapturingMode correctToValidCapturingMode(String str) {
        for (CapturingMode capturingMode : CapturingMode.values()) {
            if (TextUtils.equals(capturingMode.name(), str)) {
                return capturingMode;
            }
        }
        return (CapturingMode) correctToDefault(CinemaSettingKeys.KEY_LAST_CAPTURING_MODE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FrameLine correctToValidFrameLine(String str) {
        for (FrameLine frameLine : (FrameLine[]) getOptions(CinemaSettingKeys.KEY_FRAME_LINE)) {
            if (TextUtils.equals(frameLine.name(), str)) {
                return frameLine;
            }
        }
        return (FrameLine) correctToDefault(CinemaSettingKeys.KEY_FRAME_LINE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public GridLine correctToValidGridLine(String str) {
        for (GridLine gridLine : (GridLine[]) getOptions(CinemaSettingKeys.KEY_GRID_LINE)) {
            if (TextUtils.equals(gridLine.name(), str)) {
                return gridLine;
            }
        }
        return (GridLine) correctToDefault(CinemaSettingKeys.KEY_GRID_LINE);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public AudioLevel correctToValidAudioLevel(String str) {
        if (str != null) {
            try {
                double dDoubleValue = Double.valueOf(str).doubleValue();
                for (AudioLevel audioLevel : (AudioLevel[]) getOptions(CinemaSettingKeys.KEY_AUDIO_LEVEL)) {
                    if (audioLevel.getAudioLevelValue() == dDoubleValue) {
                        return audioLevel;
                    }
                }
            } catch (NumberFormatException unused) {
                CamLog.m79e("Invalid type for double. value : " + str);
            }
        }
        return (AudioLevel) correctToDefault(CinemaSettingKeys.KEY_AUDIO_LEVEL);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Disp correctToValidDisp(String str) {
        for (Disp disp : (Disp[]) getOptions(CinemaSettingKeys.KEY_DISP)) {
            if (TextUtils.equals(disp.name(), str)) {
                return disp;
            }
        }
        return (Disp) correctToDefault(CinemaSettingKeys.KEY_DISP);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public FocusSpeed correctToValidFocusSpeed(float f) {
        for (FocusSpeed focusSpeed : (FocusSpeed[]) getOptions(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED)) {
            if (focusSpeed.getFocusSpeedValue() == f) {
                return focusSpeed;
            }
        }
        return (FocusSpeed) correctToDefault(CinemaSettingKeys.KEY_PULL_FOCUS_SPEED);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Mic correctToValidMicKey(String str) {
        for (Mic mic : (Mic[]) getOptions(CinemaSettingKeys.KEY_MIC)) {
            if (TextUtils.equals(mic.name(), str)) {
                return mic;
            }
        }
        return (Mic) correctToDefault(CinemaSettingKeys.KEY_MIC);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public CameraKey correctToValidCameraKey(String str) {
        for (CameraKey cameraKey : (CameraKey[]) getOptions(CinemaSettingKeys.KEY_CAMERA_KEY)) {
            if (TextUtils.equals(cameraKey.name(), str)) {
                return cameraKey;
            }
        }
        return (CameraKey) correctToDefault(CinemaSettingKeys.KEY_CAMERA_KEY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public VolumeKey correctToValidVolumeKey(String str) {
        for (VolumeKey volumeKey : (VolumeKey[]) getOptions(CinemaSettingKeys.KEY_VOLUME_KEY)) {
            if (TextUtils.equals(volumeKey.name(), str)) {
                return volumeKey;
            }
        }
        return (VolumeKey) correctToDefault(CinemaSettingKeys.KEY_VOLUME_KEY);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RemainingMemoryFormat correctToValidRemainingMemoryFormat(String str) {
        for (RemainingMemoryFormat remainingMemoryFormat : (RemainingMemoryFormat[]) getOptions(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT)) {
            if (TextUtils.equals(remainingMemoryFormat.name(), str)) {
                return remainingMemoryFormat;
            }
        }
        return (RemainingMemoryFormat) correctToDefault(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT);
    }

    private <T> T correctToDefault(CinemaSettingKeys.Key<T> key) {
        T t = key.getDefault();
        set(key, t);
        return t;
    }
}
