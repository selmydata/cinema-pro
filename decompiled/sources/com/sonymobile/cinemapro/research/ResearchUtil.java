package com.sonymobile.cinemapro.research;

import android.util.ArrayMap;
import androidx.exifinterface.media.ExifInterface;
import com.sonymobile.cinemapro.CinemaProApplication;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.Constants;
import com.sonymobile.cinemapro.common.util.ThreadUtil;
import com.sonymobile.cinemapro.common.util.project.ProjectDataStore;
import com.sonymobile.cinemapro.common.util.storage.StorageType;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;
import com.sonymobile.cinemapro.configuration.parameters.MeteredManual;
import com.sonymobile.cinemapro.configuration.parameters.ShutterSpeed;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValue;
import com.sonymobile.cinemapro.configuration.parameters.WbExtensionData;
import com.sonymobile.cinemapro.configuration.parameters.WhiteBalance;
import com.sonymobile.cinemapro.recorder.AudioDeviceManager;
import com.sonymobile.cinemapro.research.idd.IddUtil;
import com.sonymobile.cinemapro.research.parameters.Event;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.setting.parameters.AudioLevel;
import com.sonymobile.cinemapro.setting.parameters.CameraKey;
import com.sonymobile.cinemapro.setting.parameters.Disp;
import com.sonymobile.cinemapro.setting.parameters.FrameLine;
import com.sonymobile.cinemapro.setting.parameters.GridLine;
import com.sonymobile.cinemapro.setting.parameters.Mic;
import com.sonymobile.cinemapro.setting.parameters.RecordButtonPosition;
import com.sonymobile.cinemapro.setting.parameters.RemainingMemoryFormat;
import com.sonymobile.cinemapro.setting.parameters.VolumeKey;
import com.sonymobile.cinemapro.util.AccessibilityUtil;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public class ResearchUtil {
    public static final String TAG = "ResearchUtil";
    private static final ResearchUtil sInstance = new ResearchUtil();
    private boolean mAutoPowerOffWarning;
    private boolean mAutoShutterSpeed;
    private boolean mChangeAbGm;
    private boolean mCreateProjectStatus;
    private String mDropInfoForFramedrop;
    private String mHistogramForFramedrop;
    private boolean mLock;
    private boolean mMark;
    private int mPullFocusTimes;
    private String mWindNoiseReduction;
    private int mZoomTimes;
    private final Map<UserSettingKey, UserSettingValue> mAllSettingsVideo = new ArrayMap();
    private final Map<String, String> mAdditionalSettingsVideo = new ArrayMap();
    private ExecutorService mBackWorker = null;
    private int mCurrentFocusRangeIntValue = FocusRange.MF.getInitialIntValue();
    private boolean mIsDialogShown = false;
    private boolean mIsRecording = false;
    private boolean mIsExternalMic = false;
    private String mCaptureTrigger = "";
    private float mZoomRatio = 0.0f;
    private String mMeteredManual = MeteredManual.ON.toString();

    private ResearchUtil() {
    }

    public static ResearchUtil getInstance() {
        return sInstance;
    }

    public void init() {
        if (CamLog.VERBOSE) {
            CamLog.m77d("init()");
        }
        if (this.mBackWorker == null) {
            this.mBackWorker = ThreadUtil.buildExecutor(CinemaProApplication.getContext(), "R-Thread", 1);
        }
        IddUtil.setIddEnabled(((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_ACCEPT_CTA_PRIVACY_POLICY)).booleanValue());
    }

    public void sendLaunchEvent(Event.LaunchedBy launchedBy, String str) {
        IddUtil.sendLaunchEvent(launchedBy.toString(), str);
    }

    public void sendThermalEvent(Event.ThermalMitigation thermalMitigation, boolean z) {
        this.mBackWorker.execute(new SendThermalEventTask(thermalMitigation, Event.ForceQuit.getType(z)));
    }

    private static class SendThermalEventTask implements Runnable {
        private final String mForceQuit;
        private final String mThermalMitigation;

        private SendThermalEventTask(Event.ThermalMitigation thermalMitigation, Event.ForceQuit forceQuit) {
            this.mThermalMitigation = thermalMitigation.toString();
            this.mForceQuit = forceQuit.toString();
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendThermalEvent(this.mThermalMitigation, this.mForceQuit);
        }
    }

    public void sendRecordingEvent(Event.StopOperation stopOperation, int i) {
        this.mBackWorker.execute(new SendRecordingEventTask(stopOperation, i, getAllSettingsMapString()));
    }

    public void setFocusRangeIntValue(int i) {
        this.mCurrentFocusRangeIntValue = i;
    }

    private static class SendRecordingEventTask implements Runnable {
        private final int mRecTimeMillis;
        private final Map<String, String> mSettings;
        private final Event.StopOperation mStopOperation;

        private SendRecordingEventTask(Event.StopOperation stopOperation, int i, Map<String, String> map) {
            this.mStopOperation = stopOperation;
            this.mRecTimeMillis = i;
            this.mSettings = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            int i = this.mRecTimeMillis / 1000;
            if (i >= 0) {
                Map allEnvironmentMapString = ResearchUtil.getInstance().getAllEnvironmentMapString(i, this.mStopOperation);
                Map arrayMap = this.mSettings;
                if (arrayMap == null) {
                    arrayMap = new ArrayMap();
                }
                IddUtil.sendRecordingEvent(allEnvironmentMapString, arrayMap);
            }
        }
    }

    public void sendGrabEvent() {
        this.mBackWorker.execute(new SendGrabEventTask(getAllSettingsMapString()));
    }

    private static class SendGrabEventTask implements Runnable {
        private final Map<String, String> mSettings;

        private SendGrabEventTask(Map<String, String> map) {
            this.mSettings = map;
        }

        @Override // java.lang.Runnable
        public void run() {
            Map allEnvironmentMapString = ResearchUtil.getInstance().getAllEnvironmentMapString(0, Event.StopOperation.USER_STOP);
            Map arrayMap = this.mSettings;
            if (arrayMap == null) {
                arrayMap = new ArrayMap();
            }
            IddUtil.sendGrabEvent(allEnvironmentMapString, arrayMap);
        }
    }

    private void sendEventChangedSetting(String str, String str2, String str3, String str4, String str5) {
        this.mBackWorker.execute(new SendEventChangedSettingTask(str, str2, str3, str4, str5));
    }

    private static class SendEventChangedSettingTask implements Runnable {
        private final String mAction;
        private final String mAfter;
        private final String mBefore;
        private final String mChangeLocation;
        private final String mSetting;

        private SendEventChangedSettingTask(String str, String str2, String str3, String str4, String str5) {
            this.mSetting = str;
            this.mBefore = str2;
            this.mAfter = str3;
            this.mAction = str4;
            this.mChangeLocation = str5;
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendEventChangedSetting(this.mSetting, this.mBefore, this.mAfter, this.mAction, this.mChangeLocation);
        }
    }

    public void sendCreateProjectEvent(Event.CreateProjectAction createProjectAction, StorageType storageType) {
        if (createProjectAction == Event.CreateProjectAction.CANCEL || this.mCreateProjectStatus) {
            this.mBackWorker.execute(new SendCreateProjectEventTask(createProjectAction.toString(), storageType.toString()));
        }
        updateCreateProjectStatus(false);
    }

    private static class SendCreateProjectEventTask implements Runnable {
        private final String mAction;
        private final String mStorageType;

        private SendCreateProjectEventTask(String str, String str2) {
            this.mAction = str;
            this.mStorageType = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendCreateProjectEvent(this.mAction, this.mStorageType);
        }
    }

    public void updateCreateProjectStatus(boolean z) {
        this.mCreateProjectStatus = z;
    }

    private static class BasisAndChange<T> {
        private T mBasis;
        private T mChange;

        private BasisAndChange(T t, T t2) {
            this.mBasis = t;
            this.mChange = t2;
        }

        boolean hasChange() {
            return this.mBasis != this.mChange;
        }
    }

    public void clearAllSettings() {
        this.mAllSettingsVideo.clear();
    }

    public void setFocusRange(UserSettingValue userSettingValue, UserSettingValue userSettingValue2, int i, int i2, Event.ChangeSettingAction changeSettingAction, Event.ChangeLocation changeLocation) {
        UserSettingKey key = userSettingValue2.getKey();
        if (userSettingValue == null) {
            userSettingValue = getCurrentSetting(key);
        }
        BasisAndChange basisAndChange = new BasisAndChange(userSettingValue, userSettingValue2);
        BasisAndChange basisAndChange2 = new BasisAndChange(Integer.valueOf(i), Integer.valueOf(i2));
        if (!basisAndChange.hasChange() && !basisAndChange2.hasChange()) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("setSettingsValue() : Not changed.");
            }
        } else {
            getInstance().sendEventChangedSetting(key.toString(), basisAndChange.mBasis == FocusRange.MF ? String.valueOf(i) : ((UserSettingValue) basisAndChange.mBasis).toString(), basisAndChange.mChange == FocusRange.MF ? String.valueOf(i2) : ((UserSettingValue) basisAndChange.mChange).toString(), changeSettingAction.toString(), changeLocation.toString());
            if (changeSettingAction == Event.ChangeSettingAction.SET) {
                setAllSettingsValue((UserSettingValue) basisAndChange.mChange);
            }
        }
    }

    public void setSettingsValue(UserSettingValue userSettingValue, UserSettingValue userSettingValue2, Event.ChangeSettingAction changeSettingAction, Event.ChangeLocation changeLocation) {
        UserSettingKey key = userSettingValue2.getKey();
        BasisAndChange basisAndChange = new BasisAndChange(userSettingValue == null ? getCurrentSetting(key) : userSettingValue, userSettingValue2);
        if (!basisAndChange.hasChange()) {
            if (CamLog.VERBOSE) {
                CamLog.m77d("setSettingsValue() : Not changed.");
            }
            return;
        }
        switch (C11001.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[key.ordinal()]) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
                getInstance().sendEventChangedSetting(key.toString(), ((UserSettingValue) basisAndChange.mBasis).toString(), ((UserSettingValue) basisAndChange.mChange).toString(), changeSettingAction.toString(), changeLocation.toString());
                if (changeSettingAction == Event.ChangeSettingAction.SET) {
                    setAllSettingsValue((UserSettingValue) basisAndChange.mChange);
                }
                break;
            case 12:
                if (((UserSettingValue) basisAndChange.mBasis).toString().equals("LUMINANCE")) {
                    getInstance().sendEventChangedSetting(key.toString(), "ON", ((UserSettingValue) basisAndChange.mChange).toString(), changeSettingAction.toString(), changeLocation.toString());
                } else {
                    getInstance().sendEventChangedSetting(key.toString(), ((UserSettingValue) basisAndChange.mBasis).toString(), "ON", changeSettingAction.toString(), changeLocation.toString());
                }
                if (changeSettingAction == Event.ChangeSettingAction.SET) {
                    setAllSettingsValue((UserSettingValue) basisAndChange.mChange);
                }
                break;
            case 13:
                if (!this.mAutoShutterSpeed) {
                    getInstance().sendEventChangedSetting(key.toString(), ((UserSettingValue) basisAndChange.mBasis).toString(), ((UserSettingValue) basisAndChange.mChange).toString(), changeSettingAction.toString(), changeLocation.toString());
                    if (changeSettingAction == Event.ChangeSettingAction.SET) {
                        setAllSettingsValue((UserSettingValue) basisAndChange.mChange);
                    }
                } else {
                    getInstance().sendEventChangedSetting(key.toString(), ((UserSettingValue) basisAndChange.mBasis).toString(), Event.SetShutterSpeedType.AUTO.toString(), changeSettingAction.toString(), changeLocation.toString());
                    if (changeSettingAction == Event.ChangeSettingAction.SET) {
                        setAllSettingsValue(ShutterSpeed.AUTO);
                    }
                }
                break;
            case 14:
                getInstance().sendEventChangedSetting(key.toString(), convertLens(((UserSettingValue) basisAndChange.mBasis).toString()), convertLens(((UserSettingValue) basisAndChange.mChange).toString()), changeSettingAction.toString(), changeLocation.toString());
                if (changeSettingAction == Event.ChangeSettingAction.SET) {
                    setAllSettingsValue((UserSettingValue) basisAndChange.mChange);
                }
                break;
            default:
                if (CamLog.VERBOSE) {
                    CamLog.m77d("setSettingsValue() : Not supported : " + key);
                }
                break;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:17:0x0032  */
    private String convertLens(String str) {
        byte b;
        switch (str) {
            case "LENS_1":
                b = 3;
                break;
            case "LENS_2":
                b = 0;
                break;
            case "LENS_3":
                b = 1;
                break;
            case "LENS_4":
                b = 2;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return "LENS_TELE";
        }
        if (b == 1) {
            return "LENS_ULTRA_WIDE";
        }
        if (b == 2) {
            return "LENS_TELE_PERI";
        }
        return "LENS_WIDE";
    }

    public void setAllSettingsValue(UserSettingValue userSettingValue) {
        UserSettingKey key = userSettingValue.getKey();
        switch (C11001.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[key.ordinal()]) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
                setAllSettingsVideo(userSettingValue);
                break;
            default:
                if (CamLog.VERBOSE) {
                    CamLog.m77d("setAllSettingsValue() : Not supported : " + key);
                }
                break;
        }
    }

    public void setAdditionalSettingsValue(UserSettingKey userSettingKey, UserSettingValue userSettingValue, Object obj) {
        if (C11001.$SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[userSettingKey.ordinal()] == 6) {
            WbExtensionData wbExtensionData = (WbExtensionData) obj;
            float[] abGmValue = wbExtensionData.getAbGmValue(userSettingValue.getValue());
            String strConvertAbValue = convertAbValue(abGmValue);
            String strConvertGmValue = convertGmValue(abGmValue);
            String str = String.format(Locale.US, "%1$.0f", Float.valueOf(wbExtensionData.getTemperature(userSettingValue.getValue())));
            getAdditionalSettingsMap().put("white_balance_ab", strConvertAbValue);
            getAdditionalSettingsMap().put("white_balance_gm", strConvertGmValue);
            getAdditionalSettingsMap().put(ProjectDataStore.ContentMetadata.TEMPERATURE, str);
            return;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d("setAdditionalSettingsValue() : Not supported : " + userSettingKey);
        }
    }

    private void setAllSettingsVideo(UserSettingValue userSettingValue) {
        UserSettingKey key = userSettingValue.getKey();
        Map<UserSettingKey, UserSettingValue> allSettingsMap = getAllSettingsMap();
        if (allSettingsMap == null) {
            return;
        }
        allSettingsMap.put(key, userSettingValue);
    }

    private Map<UserSettingKey, UserSettingValue> getAllSettingsMap() {
        return this.mAllSettingsVideo;
    }

    private Map<String, String> getAdditionalSettingsMap() {
        return this.mAdditionalSettingsVideo;
    }

    private UserSettingValue getCurrentSetting(UserSettingKey userSettingKey) {
        Map<UserSettingKey, UserSettingValue> allSettingsMap = getAllSettingsMap();
        if (allSettingsMap != null) {
            return allSettingsMap.get(userSettingKey);
        }
        return null;
    }

    private Map<String, String> getAllSettingsMapString() {
        ArrayMap arrayMap = new ArrayMap();
        Map<UserSettingKey, UserSettingValue> allSettingsMap = getAllSettingsMap();
        Map<String, String> additionalSettingsMap = getAdditionalSettingsMap();
        if (allSettingsMap != null) {
            for (Map.Entry<UserSettingKey, UserSettingValue> entry : allSettingsMap.entrySet()) {
                String string = entry.getKey().toString();
                String string2 = entry.getValue().toString();
                if (entry.getValue() == FocusRange.MF) {
                    arrayMap.put(string, String.valueOf(this.mCurrentFocusRangeIntValue));
                } else {
                    arrayMap.put(string, string2);
                }
            }
        }
        arrayMap.put(ProjectDataStore.ContentMetadata.AUDIO_LEVEL, AudioDeviceManager.getInstance().getAudioLevel().toString());
        arrayMap.put("focus_marker", ((Boolean) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FOCUS_LABEL_ENABLED)).booleanValue() ? "On" : "Off");
        arrayMap.put("frame_line", ((FrameLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_FRAME_LINE)).toString());
        arrayMap.put("grid_line", ((GridLine) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_GRID_LINE)).toString());
        if (this.mAutoShutterSpeed) {
            arrayMap.put("shutter_speed", Event.SetShutterSpeedType.AUTO.toString());
        }
        arrayMap.put("metered_manual", this.mMeteredManual);
        String str = this.mWindNoiseReduction;
        if (str != null) {
            arrayMap.put("wind_noise_reduction", str);
        }
        arrayMap.put("volume_key", ((VolumeKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_VOLUME_KEY)).toString());
        arrayMap.put("camera_key", ((CameraKey) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_CAMERA_KEY)).toString());
        arrayMap.put("record_button_position", ((RecordButtonPosition) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_RECORD_BUTTON_POSITION)).toString());
        arrayMap.put("destination_to_save", ((StorageType) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_LAST_STORAGE_TYPE)).toString());
        arrayMap.put("remaining_memory", ((RemainingMemoryFormat) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_REMAINING_MEMORY_FORMAT)).toString());
        arrayMap.put("mic", this.mIsExternalMic ? "EXTERNAL" : ((Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC)).toString());
        arrayMap.put("talkback", AccessibilityUtil.INSTANCE.isTalkBackEnabled() ? "ON" : "OFF");
        arrayMap.put("disp", ((Disp) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_DISP)).toString());
        arrayMap.putAll(additionalSettingsMap);
        return arrayMap;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Map<String, String> getAllEnvironmentMapString(int i, Event.StopOperation stopOperation) {
        ArrayMap arrayMap = new ArrayMap();
        arrayMap.put("rec_time", String.valueOf(i));
        arrayMap.put("stop_factor", stopOperation.toString());
        if (this.mLock) {
            arrayMap.put("awb_lock", "ON");
        } else {
            arrayMap.put("awb_lock", "OFF");
        }
        if (this.mMark) {
            arrayMap.put("is_favorite", "TRUE");
        } else {
            arrayMap.put("is_favorite", "FALSE");
        }
        updateMarkInFlag(false);
        arrayMap.put("pull_focus", Integer.toString(this.mPullFocusTimes));
        clearPullFocusTimes();
        String str = this.mHistogramForFramedrop;
        if (str != null) {
            arrayMap.put("frame_statistics.histogram", str);
            clearHistogramForFramedrop();
        }
        String str2 = this.mDropInfoForFramedrop;
        if (str2 != null) {
            arrayMap.put("frame_statistics.long_frames", str2);
            clearDropInfoForFramedrop();
        }
        arrayMap.put("is_dialog_shown", String.valueOf(this.mIsDialogShown));
        arrayMap.put("capture_trigger", this.mCaptureTrigger);
        arrayMap.put("zoom", String.format(Locale.US, "%.2f", Float.valueOf(this.mZoomRatio)));
        arrayMap.put("zoom_times", String.valueOf(this.mZoomTimes));
        clearZoomTimes();
        return arrayMap;
    }

    public void updateAwbLockStatus(boolean z) {
        this.mLock = z;
    }

    public void sendAwbLockEvent() {
        this.mBackWorker.execute(new sendAwbLockEventTask());
    }

    private static class sendAwbLockEventTask implements Runnable {
        private sendAwbLockEventTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendAwbLockEvent("AWB_LOCK");
        }
    }

    public void updateMarkInFlag(boolean z) {
        this.mMark = z;
    }

    public void recordPullFocusTimes() {
        this.mPullFocusTimes++;
    }

    public void clearPullFocusTimes() {
        this.mPullFocusTimes = 0;
    }

    public void recordZoomTimes() {
        this.mZoomTimes++;
    }

    public void clearZoomTimes() {
        this.mZoomTimes = 0;
    }

    public void setAutoPowerOffWarning(boolean z) {
        this.mAutoPowerOffWarning = z;
    }

    public void sendAutoPowerOffEvent(boolean z) {
        if (this.mAutoPowerOffWarning) {
            this.mBackWorker.execute(new sendAutoPowerOffEventTask(z));
        }
    }

    private class sendAutoPowerOffEventTask implements Runnable {
        private boolean mAutoPowerOff;

        private sendAutoPowerOffEventTask(boolean z) {
            this.mAutoPowerOff = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (this.mAutoPowerOff) {
                IddUtil.sendAutoPowerOffEvent("true");
            } else {
                IddUtil.sendAutoPowerOffEvent("false");
            }
        }
    }

    public void setAudioLevelChange(AudioLevel audioLevel, AudioLevel audioLevel2, Event.ChangeSettingAction changeSettingAction, Event.ChangeLocation changeLocation) {
        if (audioLevel.equals(audioLevel2)) {
            return;
        }
        getInstance().sendEventChangedSetting(ProjectDataStore.ContentMetadata.AUDIO_LEVEL, audioLevel.toString(), audioLevel2.toString(), changeSettingAction.toString(), changeLocation.toString());
    }

    public void sendFocusMarkerChangeEvent(boolean z, boolean z2, Event.ChangeSettingAction changeSettingAction, Event.ChangeLocation changeLocation) {
        if (z == z2) {
            return;
        }
        getInstance().sendEventChangedSetting("focus_marker", z ? "On" : "Off", z2 ? "On" : "Off", changeSettingAction.toString(), changeLocation.toString());
    }

    public void sendFrameLineChangeEvent(String str, FrameLine frameLine, FrameLine frameLine2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, frameLine.toString(), frameLine2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendGridLineChangeEvent(String str, GridLine gridLine, GridLine gridLine2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, gridLine.toString(), gridLine2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendCameraKeyChangeEvent(String str, CameraKey cameraKey, CameraKey cameraKey2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, cameraKey.toString(), cameraKey2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendVolumeKeyChangeEvent(String str, VolumeKey volumeKey, VolumeKey volumeKey2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, volumeKey.toString(), volumeKey2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendRecordButtonPositionChangeEvent(String str, RecordButtonPosition recordButtonPosition, RecordButtonPosition recordButtonPosition2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, recordButtonPosition.toString(), recordButtonPosition2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendRemainingMemoryFormatChangeEvent(String str, RemainingMemoryFormat remainingMemoryFormat, RemainingMemoryFormat remainingMemoryFormat2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, remainingMemoryFormat.toString(), remainingMemoryFormat2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendMicChangeEvent(String str, String str2, String str3, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, str2, str3, Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendZoomChangeEvent(String str, float f, float f2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, String.format(Locale.US, "%.2f", Float.valueOf(f)), String.format(Locale.US, "%.2f", Float.valueOf(f2)), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void sendTemperatureChangeEvent(String str, String str2, String str3, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, str2, str3, Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }

    public void updateHistogramForFramedrop(String str) {
        this.mHistogramForFramedrop = str;
    }

    public void updateDropInfoForFramedrop(String str) {
        this.mDropInfoForFramedrop = str;
    }

    public void clearHistogramForFramedrop() {
        this.mHistogramForFramedrop = null;
    }

    public void clearDropInfoForFramedrop() {
        this.mDropInfoForFramedrop = null;
    }

    public void setFramedropProfiler(long[] jArr, List<Map<String, Long>> list) {
        this.mBackWorker.execute(new SetFramedropProfilerTask(jArr, list));
    }

    private class SetFramedropProfilerTask implements Runnable {
        List<Map<String, Long>> mDropInfoList;
        long[] mHistogram;

        private SetFramedropProfilerTask(long[] jArr, List<Map<String, Long>> list) {
            this.mHistogram = jArr;
            this.mDropInfoList = list;
        }

        @Override // java.lang.Runnable
        public void run() {
            int i = 1;
            while (true) {
                long[] jArr = this.mHistogram;
                if (i >= jArr.length) {
                    break;
                }
                if (jArr[i] > 0) {
                    ResearchUtil.this.updateHistogramForFramedrop(Arrays.toString(jArr));
                    break;
                }
                i++;
            }
            StringBuilder sb = new StringBuilder();
            if (!this.mDropInfoList.isEmpty()) {
                sb.append("[");
                for (Map<String, Long> map : this.mDropInfoList) {
                    sb.append("{");
                    for (Map.Entry<String, Long> entry : map.entrySet()) {
                        sb.append(entry.getKey());
                        sb.append(StorageUtil.COLON_CHAR);
                        sb.append(entry.getValue());
                        sb.append(",");
                    }
                    sb.deleteCharAt(sb.length() - 1);
                    sb.append("},");
                }
                sb.deleteCharAt(sb.length() - 1);
                sb.append("]");
            }
            if (sb.length() > 0) {
                ResearchUtil.this.updateDropInfoForFramedrop(sb.toString());
            }
        }
    }

    public void sendCalibrationFinishEvent() {
        this.mBackWorker.execute(new sendCalibrationFinishEventTask());
    }

    private class sendCalibrationFinishEventTask implements Runnable {
        private sendCalibrationFinishEventTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendCalibrationFinishEvent();
        }
    }

    public void setAutoShutterSpeed() {
        this.mAutoShutterSpeed = true;
    }

    public void clearAutoShutterSpeed() {
        this.mAutoShutterSpeed = false;
    }

    public void sendSetCwbEvent() {
        this.mBackWorker.execute(new sendSetCwbEventTask());
    }

    private static class sendSetCwbEventTask implements Runnable {
        private sendSetCwbEventTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendSetCwbEvent();
        }
    }

    public void setChangeAbGm() {
        this.mChangeAbGm = true;
    }

    public boolean isAbGmChanged() {
        return this.mChangeAbGm;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String convertAbValue(float[] fArr) {
        float f = fArr[0];
        if (f < 0.0f) {
            return "B".concat(Float.toString(Math.abs(f)).replace(".", Constants.CINEMA_FILENAME_SEPARATOR));
        }
        if (f > 0.0f) {
            return ExifInterface.GPS_MEASUREMENT_IN_PROGRESS.concat(Float.toString(Math.abs(f)).replace(".", Constants.CINEMA_FILENAME_SEPARATOR));
        }
        return Integer.toString((int) Math.abs(f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String convertGmValue(float[] fArr) {
        float f = fArr[1];
        if (f < 0.0f) {
            return "G".concat(Float.toString(Math.abs(f)).replace(".", Constants.CINEMA_FILENAME_SEPARATOR));
        }
        if (f > 0.0f) {
            return "M".concat(Float.toString(Math.abs(f)).replace(".", Constants.CINEMA_FILENAME_SEPARATOR));
        }
        return Integer.toString((int) Math.abs(f));
    }

    public void sendChangeAbGmEvent(float[] fArr, UserSettingValue userSettingValue) {
        this.mBackWorker.execute(new sendChangeAbGmEventTask(fArr, userSettingValue));
        this.mChangeAbGm = false;
    }

    private class sendChangeAbGmEventTask implements Runnable {
        private float[] mAbGm;
        private String mTarget;

        private sendChangeAbGmEventTask(float[] fArr, UserSettingValue userSettingValue) {
            this.mAbGm = fArr;
            if (userSettingValue instanceof WhiteBalance) {
                switch (C11001.f273x49f54a9f[((WhiteBalance) userSettingValue).ordinal()]) {
                    case 1:
                        this.mTarget = "INCANDESCENT";
                        break;
                    case 2:
                        this.mTarget = "FLUORESCENT";
                        break;
                    case 3:
                        this.mTarget = "DAYLIGHT";
                        break;
                    case 4:
                        this.mTarget = "CLOUDY";
                        break;
                    case 5:
                        this.mTarget = "SHADE";
                        break;
                    case 6:
                        this.mTarget = "AUTO";
                        break;
                    case 7:
                        this.mTarget = "CUSTOM1";
                        break;
                    case 8:
                        this.mTarget = "CUSTOM2";
                        break;
                    case 9:
                        this.mTarget = "CUSTOM3";
                        break;
                    case 10:
                        this.mTarget = "TEMPERATURE1";
                        break;
                    case 11:
                        this.mTarget = "TEMPERATURE2";
                        break;
                    case 12:
                        this.mTarget = "TEMPERATURE3";
                        break;
                    default:
                        this.mTarget = "";
                        break;
                }
            }
            this.mTarget = "";
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendChangeAbGmEvent(ResearchUtil.this.convertAbValue(this.mAbGm), ResearchUtil.this.convertGmValue(this.mAbGm), this.mTarget);
        }
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.research.ResearchUtil$1 */
    static /* synthetic */ class C11001 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey;

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$configuration$parameters$WhiteBalance */
        static final /* synthetic */ int[] f273x49f54a9f;

        static {
            int[] iArr = new int[WhiteBalance.values().length];
            f273x49f54a9f = iArr;
            try {
                iArr[WhiteBalance.INCANDESCENT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f273x49f54a9f[WhiteBalance.FLUORESCENT.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f273x49f54a9f[WhiteBalance.DAYLIGHT.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                f273x49f54a9f[WhiteBalance.CLOUDY_DAYLIGHT.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                f273x49f54a9f[WhiteBalance.SHADE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                f273x49f54a9f[WhiteBalance.AUTO.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                f273x49f54a9f[WhiteBalance.CUSTOM.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                f273x49f54a9f[WhiteBalance.CUSTOM2.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                f273x49f54a9f[WhiteBalance.CUSTOM3.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                f273x49f54a9f[WhiteBalance.TEMPERATURE1.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                f273x49f54a9f[WhiteBalance.TEMPERATURE2.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                f273x49f54a9f[WhiteBalance.TEMPERATURE3.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            int[] iArr2 = new int[UserSettingKey.values().length];
            $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey = iArr2;
            try {
                iArr2[UserSettingKey.FPS.ordinal()] = 1;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.ISO.ordinal()] = 2;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LOOK.ordinal()] = 3;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_SIZE.ordinal()] = 4;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_STABILIZER.ordinal()] = 5;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WHITE_BALANCE.ordinal()] = 6;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.IRIS.ordinal()] = 7;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.VIDEO_MFHDR.ordinal()] = 8;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.WB_MODE.ordinal()] = 9;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING.ordinal()] = 10;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.PEAKING_COLOR.ordinal()] = 11;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.HISTOGRAM.ordinal()] = 12;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.SHUTTER_SPEED.ordinal()] = 13;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.LENS.ordinal()] = 14;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$configuration$UserSettingKey[UserSettingKey.FOCUS_RANGE.ordinal()] = 15;
            } catch (NoSuchFieldError unused27) {
            }
        }
    }

    public void sendResetAbGmEvent() {
        this.mBackWorker.execute(new sendResetAbGmEventTask());
    }

    private class sendResetAbGmEventTask implements Runnable {
        private sendResetAbGmEventTask() {
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendResetAbGmEvent();
        }
    }

    public void sendChangeWindNoiseEvent() {
        sendEventChangedSetting(Event.GlobalMenuSetting.WIND_NOISE_REDUCTION.toString(), Event.WindNoiseReduction.START.toString(), Event.WindNoiseReduction.START.toString(), Event.ChangeSettingAction.SET.toString(), Event.ChangeLocation.MENU.toString());
        this.mWindNoiseReduction = Event.WindNoiseReduction.START.toString();
    }

    public void sendDialogClosedEvent(int i) {
        this.mBackWorker.execute(new sendDialogClosedEventTask(i));
    }

    private class sendDialogClosedEventTask implements Runnable {
        private int mDialogNum;

        private sendDialogClosedEventTask(int i) {
            this.mDialogNum = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendDialogClosedEvent(this.mDialogNum);
        }
    }

    public void initMeteredManual(MeteredManual meteredManual) {
        this.mMeteredManual = meteredManual.toString();
    }

    public void sendChangeMeteredManualEvent(String str, MeteredManual meteredManual, MeteredManual meteredManual2) {
        sendEventChangedSetting(str, meteredManual.toString(), meteredManual2.toString(), Event.ChangeSettingAction.SET.toString(), Event.ChangeLocation.MENU.toString());
        this.mMeteredManual = meteredManual2.toString();
    }

    public void sendChangeTipsEvent() {
        sendEventChangedSetting(Event.GlobalMenuSetting.TIPS.toString(), Event.Tips.START.toString(), Event.Tips.START.toString(), Event.ChangeSettingAction.SET.toString(), Event.ChangeLocation.MENU.toString());
    }

    public void sendFocusChangedEvent(Event.Afkey afkey) {
        this.mBackWorker.execute(new sendFocusChangedEventTask(afkey));
    }

    private static class sendFocusChangedEventTask implements Runnable {
        private final String mAfkey;

        private sendFocusChangedEventTask(Event.Afkey afkey) {
            this.mAfkey = afkey.toString();
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendFocusChangedEvent(this.mAfkey, ResearchUtil.getInstance().mIsRecording);
        }
    }

    public void setIsDialogShown(boolean z) {
        this.mIsDialogShown = z;
    }

    public void setCaptureTrigger(String str) {
        if (this.mIsRecording) {
            return;
        }
        this.mCaptureTrigger = str;
    }

    public void setIsRecording(boolean z) {
        this.mIsRecording = z;
    }

    public void setIsExternalMic(boolean z) {
        this.mIsExternalMic = z;
        Mic mic = (Mic) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_MIC);
        if (this.mIsExternalMic) {
            getInstance().sendMicChangeEvent(Event.Mic.MIC.toString(), mic.toString(), Event.Mic.EXTERNAL.toString(), Event.ChangeLocation.MENU);
        } else {
            getInstance().sendMicChangeEvent(Event.Mic.MIC.toString(), Event.Mic.EXTERNAL.toString(), mic.toString(), Event.ChangeLocation.MENU);
        }
    }

    public void setZoomRatio(Float f) {
        this.mZoomRatio = f.floatValue();
    }

    public void sendMemoryEvent(String str, String str2) {
        this.mBackWorker.execute(new sendMemoryEventTask(getAllSettingsMapString(), str, str2));
    }

    private static class sendMemoryEventTask implements Runnable {
        private final String mAction;
        private final String mMemoryOrRecall;
        private final Map<String, String> mSettings;

        private sendMemoryEventTask(Map<String, String> map, String str, String str2) {
            this.mSettings = map;
            this.mAction = str;
            this.mMemoryOrRecall = str2;
        }

        @Override // java.lang.Runnable
        public void run() {
            IddUtil.sendEventMemory(this.mSettings, this.mAction, this.mMemoryOrRecall);
        }
    }

    public void sendChangeDispEvent(String str, Disp disp, Disp disp2, Event.ChangeLocation changeLocation) {
        getInstance().sendEventChangedSetting(str, disp.toString(), disp2.toString(), Event.ChangeSettingAction.SET.toString(), changeLocation.toString());
    }
}
