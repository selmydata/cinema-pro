package com.sonymobile.cinemapro.research.idd;

import android.util.ArrayMap;
import android.util.JsonWriter;
import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.api.Idd;
import com.sonyericsson.idd.probe.android.camera.CinemaPro;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.view.messagedialog.DialogId;
import java.io.IOException;
import java.io.StringWriter;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class IddUtil {
    private static final String EMPTY_STRING = "";
    private static final String IDD_CLASS_NAME = "com.sonyericsson.idd.api.Idd";
    private static final boolean IDD_DUMP_ENABLE = false;
    private static final String IDD_LUMINANCE = "LUMINANCE";
    private static final String IDD_METHOD_NAME = "addEvent";
    private static final String IDD_ON = "ON";
    private static final String IDD_TRUE = "true";
    private static final String KEY_ABGM_AB = "AB";
    private static final String KEY_ABGM_GM = "GM";
    private static final String KEY_ACTION = "action";
    private static final String KEY_AFKEY = "afkey";
    private static final String KEY_CHANGELOCATION = "change_location";
    private static final String KEY_DESTINATIONTO_SAVE = "destination_to_save";
    private static final String KEY_ENVIRONMENT = "environment";
    private static final String KEY_IS_RECORDING = "is_recording";
    private static final String KEY_IS_RESUMED = "is_resumed";
    private static final String KEY_LABEL = "label";
    private static final String KEY_LAUNCHEDBY = "launched_by";
    private static final String KEY_MEMORYORRECALL = "memory_or_recall";
    private static final String KEY_MODE = "mode";
    private static final String KEY_SETTING = "setting";
    private static final String KEY_TALKBACK = "talkback";
    private static final String KEY_TARGET = "target";
    private static final String KEY_TYPE = "type";
    private static final String KEY_VALUE_AFTER = "after";
    private static final String KEY_VALUE_BEFORE = "before";
    public static final String TAG = "IddUtil";
    private static final String TYPE_AUTO_POWER_OFF_EVENT = "AUTO_POWER_OFF_NOTIFICATION";
    private static final String TYPE_AWB_LOCK_EVENT = "AWB_LOCK";
    private static final String TYPE_CALIBRATION_FINISH_EVENT = "CALIBRATION_FINISH";
    private static final String TYPE_CHANGE_ABGM_EVENT = "CHANGE_ABGM";
    private static final String TYPE_CHANGE_SETTING_EVENT = "CHANGE_SETTING_EVENT";
    private static final String TYPE_CREATE_PROJECT_EVENT = "CREATE_PROJECT_EVENT";
    private static final String TYPE_FOCUS_CHANGED_EVENT = "FOCUS_CHANGED_EVENT";
    private static final String TYPE_GRAB_EVENT = "GRAB_EVENT";
    private static final String TYPE_LAUNCH_EVENT = "LAUNCH_EVENT";
    private static final String TYPE_MEMORY_EVENT = "MEMORY_EVENT";
    private static final String TYPE_RESET_ABGM_EVENT = "RESET_ABGM";
    private static final String TYPE_SET_CWB_EVENT = "SET_CWB";
    private static final String TYPE_THERMAL_ERROR_EVENT = "THERMAL_ERROR";
    private static final String TYPE_VIDEO_EVENT = "VIDEO_EVENT";
    private static final String VALUE_MODE = "CINEMA";
    private static boolean mEnableSendIdd = true;
    private static boolean mIsIddSupportAlreadyChecked = false;
    private static boolean mIsIddSupported = false;
    private static String mLaunchedBy = "";
    private static String mPackageName = "";
    private static int mVersionCode = 0;
    private static String mVersionName = "";

    private IddUtil() {
    }

    private static boolean checkIddSupported() {
        if (mIsIddSupportAlreadyChecked) {
            return mIsIddSupported;
        }
        mIsIddSupported = false;
        try {
            Class.forName(IDD_CLASS_NAME).getMethod(IDD_METHOD_NAME, Object.class);
            mIsIddSupported = true;
            if (CamLog.VERBOSE) {
                CamLog.m77d("Idd.addEvent is supported");
            }
        } catch (ClassNotFoundException | LinkageError | NoSuchMethodException unused) {
            if (CamLog.VERBOSE) {
                CamLog.m85w("Idd.addEvent is not supported");
            }
        }
        mIsIddSupportAlreadyChecked = true;
        return mIsIddSupported;
    }

    private static boolean canSendIdd() {
        return mEnableSendIdd && checkIddSupported();
    }

    public static void sendLaunchEvent(String str, String str2) {
        CinemaPro.CinemaProCommon.OnOff onOff;
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendLaunchEvent(): launchedBy = " + str + ",TalkBack = " + str2);
            }
            mLaunchedBy = str;
            IddUtilCommon.setLaunchedBy(str);
            try {
                CinemaPro.CinemaProLaunched.Builder builderNewBuilder = CinemaPro.CinemaProLaunched.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str2.toUpperCase().equals(IDD_ON)) {
                    onOff = CinemaPro.CinemaProCommon.OnOff.ON;
                } else {
                    onOff = CinemaPro.CinemaProCommon.OnOff.OFF;
                }
                builderNewBuilder.setTalkback(onOff);
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendThermalEvent(String str, String str2) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendEvent(): action = " + str + ", label = " + str2);
            }
            try {
                CinemaPro.CinemaProThermalError.Builder builderNewBuilder = CinemaPro.CinemaProThermalError.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                if (str != null) {
                    builderNewBuilder.setAction(getProbeThermalErrorAction(str));
                }
                if (str2 != null) {
                    builderNewBuilder.setLabel(getProbeThermalErrorLabel(str2));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendRecordingEvent(Map<String, String> map, Map<String, String> map2) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendRecordingEvent(): env = " + map + ", settings = " + map2);
            }
            try {
                CinemaPro.CinemaProVideoRecorded.Builder builderNewBuilder = CinemaPro.CinemaProVideoRecorded.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (map2 != null) {
                    builderNewBuilder.setSetting(getProbeSetting(map2));
                }
                if (map != null) {
                    builderNewBuilder.setEnvironment(getProbeEnvironment(map));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendGrabEvent(Map<String, String> map, Map<String, String> map2) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendGrabEvent(): env = " + map + ", settings = " + map2);
            }
            try {
                CinemaPro.CinemaProPhotoGrabbed.Builder builderNewBuilder = CinemaPro.CinemaProPhotoGrabbed.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (map2 != null) {
                    builderNewBuilder.setSetting(getProbeSetting(map2));
                }
                if (map != null) {
                    builderNewBuilder.setEnvironment(getProbeEnvironment(map));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendEventChangedSetting(String str, String str2, String str3, String str4, String str5) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendEventChangedSetting(): setting = " + str + ", before = " + str2 + ", after = " + str3 + ", action = " + str4 + ", changeLocation = " + str5);
            }
            try {
                CinemaPro.CinemaProSettingChanged.Builder builderNewBuilder = CinemaPro.CinemaProSettingChanged.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str == null) {
                    str = "";
                }
                builderNewBuilder.setSetting(str);
                if (str2 == null) {
                    str2 = "";
                }
                builderNewBuilder.setBefore(str2);
                if (str3 == null) {
                    str3 = "";
                }
                builderNewBuilder.setAfter(str3);
                if (str4 != null) {
                    builderNewBuilder.setAction(getProbeChangeSettingAction(str4));
                }
                if (str5 != null) {
                    builderNewBuilder.setChangeLocation(getProbeChangeLocation(str5));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendCreateProjectEvent(String str, String str2) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendEventChangedSetting(): action = " + str);
            }
            try {
                CinemaPro.CinemaProProjectCreated.Builder builderNewBuilder = CinemaPro.CinemaProProjectCreated.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str != null) {
                    builderNewBuilder.setAction(getProbeCreateProjectAction(str));
                }
                if (str2 != null) {
                    builderNewBuilder.setDestinationToSave(getProbeDestinationToSave(str2));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendAwbLockEvent(String str) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendEventChangedSetting(): " + str);
            }
            try {
                CinemaPro.CinemaProAwbLocked.Builder builderNewBuilder = CinemaPro.CinemaProAwbLocked.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendAutoPowerOffEvent(String str) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendAutoPowerOffEvent(): " + str);
            }
            try {
                CinemaPro.CinemaProAutoPowerOffNotification.Builder builderNewBuilder = CinemaPro.CinemaProAutoPowerOffNotification.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str != null && str.toLowerCase().equals(IDD_TRUE)) {
                    builderNewBuilder.setIsResumed(true);
                } else {
                    builderNewBuilder.setIsResumed(false);
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendCalibrationFinishEvent() {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendCalibrationFinishEvent()");
            }
            try {
                CinemaPro.CinemaProCalibrationFinished.Builder builderNewBuilder = CinemaPro.CinemaProCalibrationFinished.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendSetCwbEvent() {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendSetCwbEvent()");
            }
            try {
                CinemaPro.CinemaProCwbSet.Builder builderNewBuilder = CinemaPro.CinemaProCwbSet.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendChangeAbGmEvent(String str, String str2, String str3) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendChangeAbGmEvent(): AB = " + str + ", GB = " + str2 + ", target = " + str3);
            }
            try {
                CinemaPro.CinemaProAbgmChanged.Builder builderNewBuilder = CinemaPro.CinemaProAbgmChanged.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str == null) {
                    str = "";
                }
                builderNewBuilder.setAb(str);
                if (str2 == null) {
                    str2 = "";
                }
                builderNewBuilder.setGm(str2);
                if (str3 != null) {
                    builderNewBuilder.setTarget(getProbeChangeAbGmTarget(str3));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendResetAbGmEvent() {
        if (canSendIdd()) {
            try {
                CinemaPro.CinemaProAbgmReset.Builder builderNewBuilder = CinemaPro.CinemaProAbgmReset.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    public static void sendDialogClosedEvent(int i) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendDialogClosedEvent(): dialogNum = " + i);
            }
            IddUtilCommon.sendDialogClosedEvent(i);
        }
    }

    public static void sendFocusChangedEvent(String str, boolean z) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendFocusChangedEvent(): afkey = " + str + ", isRecording = " + z);
            }
            try {
                CinemaPro.CinemaProFocusChanged.Builder builderNewBuilder = CinemaPro.CinemaProFocusChanged.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (str != null) {
                    builderNewBuilder.setAfKey(getProbeAfkey(str));
                }
                builderNewBuilder.setIsRecording(z);
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    private static void sendProbeData(GeneratedMessageLite generatedMessageLite) {
        try {
            Idd.addEvent(generatedMessageLite);
        } catch (Throwable th) {
            if (CamLog.DEBUG) {
                CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
            }
        }
    }

    private static class ValueMap {
        private final Map<String, ValueMap> mMap;
        private final String mValue;

        private ValueMap(String str) {
            this.mMap = null;
            this.mValue = str;
        }

        private ValueMap(Map<String, String> map) {
            this.mMap = new ArrayMap();
            this.mValue = null;
            for (Map.Entry<String, String> entry : map.entrySet()) {
                this.mMap.put(entry.getKey(), new ValueMap(entry.getValue()));
            }
        }

        public String getValue() {
            return this.mValue;
        }

        public Map<String, ValueMap> getMap() {
            return this.mMap;
        }
    }

    private static class JsonStringBuilder {
        private final Map<String, ValueMap> mMap;

        private JsonStringBuilder(String str) {
            ArrayMap arrayMap = new ArrayMap();
            this.mMap = arrayMap;
            arrayMap.put(IddUtil.KEY_TYPE, new ValueMap(str));
            arrayMap.put(IddUtil.KEY_MODE, new ValueMap(IddUtil.VALUE_MODE));
            arrayMap.put(IddUtil.KEY_LAUNCHEDBY, new ValueMap(IddUtil.mLaunchedBy));
        }

        public JsonStringBuilder set(String str, String str2) {
            this.mMap.put(str, new ValueMap(str2));
            return this;
        }

        public JsonStringBuilder set(String str, Map<String, String> map) {
            this.mMap.put(str, new ValueMap(map));
            return this;
        }

        public String build() {
            StringWriter stringWriter = new StringWriter();
            JsonWriter jsonWriter = new JsonWriter(stringWriter);
            try {
                jsonWriter.setIndent(" ");
                write(jsonWriter, this.mMap);
                return stringWriter.toString();
            } catch (IOException e) {
                CamLog.m78e("failed to write", e);
                try {
                    return "";
                } catch (IOException unused) {
                    return "";
                }
            } finally {
                try {
                    jsonWriter.close();
                } catch (IOException unused2) {
                }
            }
        }

        private void write(JsonWriter jsonWriter, Map<String, ValueMap> map) throws IOException {
            jsonWriter.beginObject();
            for (Map.Entry<String, ValueMap> entry : map.entrySet()) {
                write(jsonWriter, entry.getKey(), entry.getValue());
            }
            jsonWriter.endObject();
        }

        private void write(JsonWriter jsonWriter, String str, ValueMap valueMap) throws IOException {
            String value = valueMap.getValue();
            if (value == null) {
                jsonWriter.name(str.toLowerCase(Locale.ROOT));
                write(jsonWriter, valueMap.getMap());
            } else {
                jsonWriter.name(str.toLowerCase(Locale.ROOT)).value(value);
            }
        }
    }

    private static CinemaPro.CinemaProCommon.LaunchedBy getProbeLaunchBy(String str) {
        CamLog.m77d("IDD: getProbeLaunchBy launchBy = " + str);
        int iHashCode = str.hashCode();
        if (iHashCode == 2223327) {
            str.equals("HOME");
        } else if (iHashCode == 1147697492 && str.equals("CINEMA_ARCHIVE")) {
            return CinemaPro.CinemaProCommon.LaunchedBy.CINEMA_ARCHIVE;
        }
        return CinemaPro.CinemaProCommon.LaunchedBy.HOME;
    }

    private static CinemaPro.CinemaProThermalError.ThermalErrorAction getProbeThermalErrorAction(String str) {
        str.hashCode();
        switch (str) {
            case "HEATED_OVER_COOLING_ULTRA_LOW":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.HEATED_OVER_COOLING_ULTRA_LOW;
            case "HEATED_OVER_COOLING_LOW_ON_STARTUP":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.HEATED_OVER_COOLING_LOW_ON_STARTUP;
            case "FORCE_QUIT":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.FORCE_QUIT;
            case "HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.HEATED_OVER_COOLING_ULTRA_LOW_ON_STARTUP;
            case "FAIL_TO_START":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.FAIL_TO_START;
            case "HEATED_OVER_COOLING_LOW":
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.HEATED_OVER_COOLING_LOW;
            default:
                CamLog.m77d("IDD: getProbeThermalErrorAction return  default");
                return CinemaPro.CinemaProThermalError.ThermalErrorAction.FORCE_QUIT;
        }
    }

    private static CinemaPro.CinemaProThermalError.ThermalErrorLabel getProbeThermalErrorLabel(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode != 1226843475) {
            if (iHashCode == 1313341354) {
                str.equals("DURING_PREVIEW");
            }
        } else if (str.equals("DURING_RECORDING")) {
            return CinemaPro.CinemaProThermalError.ThermalErrorLabel.DURING_RECORDING;
        }
        return CinemaPro.CinemaProThermalError.ThermalErrorLabel.DURING_PREVIEW;
    }

    private static CinemaPro.CinemaProSettingChanged.ChangeSettingAction getProbeChangeSettingAction(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == 81986) {
            str.equals("SET");
        } else if (iHashCode == 1980572282 && str.equals("CANCEL")) {
            return CinemaPro.CinemaProSettingChanged.ChangeSettingAction.CANCEL;
        }
        return CinemaPro.CinemaProSettingChanged.ChangeSettingAction.SET;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0053  */
    private static CinemaPro.CinemaProSettingChanged.ChangeLocation getProbeChangeLocation(String str) {
        byte b;
        switch (str) {
            case "T_W_BUTTON":
                b = 2;
                break;
            case "AUTO_BUTTON":
                b = 3;
                break;
            case "VOLUME_KEY":
                b = 0;
                break;
            case "ZOOM_SLIDER":
                b = 1;
                break;
            case "MENU":
                b = 6;
                break;
            case "PREVIEW_FOOTER":
                b = 4;
                break;
            case "PREVIEW_TAB":
                b = 5;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.VOLUME_KEY;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.ZOOM_SLIDER;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.T_W_BUTTON;
        }
        if (b == 3) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.AUTO_BUTTON;
        }
        if (b == 4) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.PREVIEW_FOOTER;
        }
        if (b == 5) {
            return CinemaPro.CinemaProSettingChanged.ChangeLocation.PREVIEW_TAB;
        }
        return CinemaPro.CinemaProSettingChanged.ChangeLocation.MENU;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0033  */
    private static CinemaPro.CinemaProProjectCreated.CreateProjectAction getProbeCreateProjectAction(String str) {
        byte b;
        int iHashCode = str.hashCode();
        if (iHashCode != 2342118) {
            if (iHashCode != 1980572282) {
                if (iHashCode == 1996002556 && str.equals("CREATE")) {
                    b = 2;
                } else {
                    b = -1;
                }
            } else if (str.equals("CANCEL")) {
                b = 0;
            } else {
                b = -1;
            }
        } else if (str.equals("LOAD")) {
            b = 1;
        } else {
            b = -1;
        }
        if (b == 0) {
            return CinemaPro.CinemaProProjectCreated.CreateProjectAction.CANCEL;
        }
        if (b == 1) {
            return CinemaPro.CinemaProProjectCreated.CreateProjectAction.LOAD;
        }
        return CinemaPro.CinemaProProjectCreated.CreateProjectAction.CREATE;
    }

    private static CinemaPro.CinemaProSetting.DestinationToSave getProbeDestinationToSave(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode != -1153532156) {
            if (iHashCode == 1353037501) {
                str.equals("INTERNAL");
            }
        } else if (str.equals("EXTERNAL_CARD")) {
            return CinemaPro.CinemaProSetting.DestinationToSave.SDCARD;
        }
        return CinemaPro.CinemaProSetting.DestinationToSave.EMMC;
    }

    private static CinemaPro.CinemaProSetting.RemainingMemory getProbeRemainingMemory(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == 2575053) {
            str.equals("TIME");
        } else if (iHashCode == 714802362 && str.equals("CAPACITY")) {
            return CinemaPro.CinemaProSetting.RemainingMemory.FILE_SIZE;
        }
        return CinemaPro.CinemaProSetting.RemainingMemory.REMAIN_TIME;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0032  */
    private static CinemaPro.CinemaProSetting.Mic getProbeMic(String str) {
        byte b;
        int iHashCode = str.hashCode();
        if (iHashCode != -1038134325) {
            if (iHashCode != 2438) {
                if (iHashCode == 2511268 && str.equals("REAR")) {
                    b = 1;
                } else {
                    b = -1;
                }
            } else if (str.equals("LR")) {
                b = 2;
            } else {
                b = -1;
            }
        } else if (str.equals("EXTERNAL")) {
            b = 0;
        } else {
            b = -1;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.Mic.EXTERNAL;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.Mic.INTERNAL_REAR;
        }
        return CinemaPro.CinemaProSetting.Mic.INTERNAL_LR;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:47:0x0099  */
    /* JADX WARN: Failed to clean up code after switch over string restore
    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 int, still in use, count: 4, list:
      (r0v0 int) from 0x0007: IF  (r0v0 int) != (67526706 int)  -> B:4:0x0009 A[HIDDEN]
      (r0v0 int) from 0x000c: IF  (r0v0 int) != (67527658 int)  -> B:6:0x000e A[HIDDEN]
      (r0v0 int) from 0x0011: IF  (r0v0 int) != (67529580 int)  -> B:8:0x0013 A[HIDDEN]
      (r0v0 int) from 0x0016: SWITCH (r0v0 int)
     case 67527660: goto B:29:0x005c
     case 67527661: goto B:26:0x0052
     case 67527662: goto B:23:0x0048
     case 67527663: goto B:20:0x003d
     case 67527664: goto B:17:0x0032
     case 67527665: goto B:14:0x0026
     case 67527666: goto B:11:0x001b
     default: goto B:47:0x0099 A[RegionRef:SW:9]
    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
    	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:226)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:215)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.replaceWithMergedSwitch(SwitchOverStringVisitor.java:355)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:111)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:72)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:140)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:47)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:66)
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private static CinemaPro.CinemaProSetting.Iris getProbeIris(String str) {
        byte b;
        if (iHashCode != 67526706) {
            if (iHashCode != 67527658) {
                if (iHashCode != 67529580) {
                    switch (str) {
                        case "F_1_6":
                            b = 0;
                            break;
                        case "F_1_7":
                            b = 1;
                            break;
                        default:
                            switch (str) {
                                case 67527660:
                                    if (!str.equals("F_2_2")) {
                                        b = -1;
                                    } else {
                                        b = 2;
                                    }
                                    break;
                                case 67527661:
                                    if (!str.equals("F_2_3")) {
                                        b = -1;
                                    } else {
                                        b = 3;
                                    }
                                    break;
                                case 67527662:
                                    if (!str.equals("F_2_4")) {
                                        b = -1;
                                    } else {
                                        b = 4;
                                    }
                                    break;
                                case 67527663:
                                    if (!str.equals("F_2_5")) {
                                        b = -1;
                                    } else {
                                        b = 8;
                                    }
                                    break;
                                case 67527664:
                                    if (!str.equals("F_2_6")) {
                                        b = -1;
                                    } else {
                                        b = 9;
                                    }
                                    break;
                                case 67527665:
                                    if (!str.equals("F_2_7")) {
                                        b = -1;
                                    } else {
                                        b = 10;
                                    }
                                    break;
                                case 67527666:
                                    if (!str.equals("F_2_8")) {
                                        b = -1;
                                    } else {
                                        b = 5;
                                    }
                                    break;
                                default:
                                    b = -1;
                                    break;
                            }
                    }
                } else if (str.equals("F_4_0")) {
                    b = 6;
                } else {
                    b = -1;
                }
            } else if (str.equals("F_2_0")) {
                b = 11;
            } else {
                b = -1;
            }
        } else if (str.equals("F_1_9")) {
            b = 7;
        } else {
            b = -1;
        }
        switch (b) {
            case 0:
                return CinemaPro.CinemaProSetting.Iris.F_1_6;
            case 1:
                return CinemaPro.CinemaProSetting.Iris.F_1_7;
            case 2:
                return CinemaPro.CinemaProSetting.Iris.F_2_2;
            case 3:
                return CinemaPro.CinemaProSetting.Iris.F_2_3;
            case 4:
                return CinemaPro.CinemaProSetting.Iris.F_2_4;
            case 5:
                return CinemaPro.CinemaProSetting.Iris.F_2_8;
            case 6:
                return CinemaPro.CinemaProSetting.Iris.F_4_0;
            case 7:
                return CinemaPro.CinemaProSetting.Iris.F_1_9;
            case 8:
                return CinemaPro.CinemaProSetting.Iris.F_2_5;
            case 9:
                return CinemaPro.CinemaProSetting.Iris.F_2_6;
            case 10:
                return CinemaPro.CinemaProSetting.Iris.F_2_7;
            default:
                return CinemaPro.CinemaProSetting.Iris.F_2_0;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:35:0x006f  */
    private static CinemaPro.CinemaProSetting.WhiteBalance getProbeChangeAbGmTarget(String str) {
        switch (str) {
            case "CUSTOM":
                return CinemaPro.CinemaProSetting.WhiteBalance.CUSTOM;
            case "INCANDESCENT":
                return CinemaPro.CinemaProSetting.WhiteBalance.INCANDESCENT;
            case "FLUORESCENT":
                return CinemaPro.CinemaProSetting.WhiteBalance.FLUORESCENT;
            case "DAYLIGHT":
                return CinemaPro.CinemaProSetting.WhiteBalance.DAYLIGHT;
            case "CLOUDY":
                return CinemaPro.CinemaProSetting.WhiteBalance.CLOUDY_DAYLIGHT;
            case "SHADE":
                return CinemaPro.CinemaProSetting.WhiteBalance.SHADE;
            case "TEMP_1":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_1;
            case "TEMP_2":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_2;
            case "TEMP_3":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_3;
            case "AUTO":
            default:
                return CinemaPro.CinemaProSetting.WhiteBalance.WHITEBALANCE_AUTO;
        }
    }

    /* JADX WARN: Code duplicated, block: B:107:0x01a6  */
    private static CinemaPro.CinemaProSetting getProbeSetting(Map<String, String> map) {
        CinemaPro.CinemaProCommon.OnOff onOff;
        CinemaPro.CinemaProCommon.OnOff onOff2;
        CinemaPro.CinemaProCommon.OnOff onOff3;
        CinemaPro.CinemaProCommon.OnOff onOff4;
        CinemaPro.CinemaProCommon.OnOff onOff5;
        CinemaPro.CinemaProCommon.OnOff onOff6;
        CinemaPro.CinemaProCommon.OnOff onOff7;
        CinemaPro.CinemaProCommon.OnOff onOff8;
        CinemaPro.CinemaProCommon.OnOff onOff9;
        try {
            CinemaPro.CinemaProSetting.Builder builderNewBuilder = CinemaPro.CinemaProSetting.newBuilder();
            for (Map.Entry<String, String> entry : map.entrySet()) {
                switch (entry.getKey().toLowerCase()) {
                    case "audio_level":
                        builderNewBuilder.setAudioLevel(getProbeAudioLevel(entry.getValue()));
                        break;
                    case "frame_line":
                        builderNewBuilder.setFrameLine(getProbeFrameLine(entry.getValue()));
                        break;
                    case "focus_marker":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setFocusMarker(onOff);
                        break;
                    case "focus_range":
                        builderNewBuilder.setFocusRange(entry.getValue());
                        break;
                    case "fps":
                        builderNewBuilder.setFps(getProbeFps(entry.getValue()));
                        break;
                    case "grid_line":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff2 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff2 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setGridLine(onOff2);
                        break;
                    case "horizontal_level_meter":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff3 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff3 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setHorizontalLevelMeter(onOff3);
                        break;
                    case "iso":
                        builderNewBuilder.setIso(getProbeIso(entry.getValue()));
                        break;
                    case "lens":
                        builderNewBuilder.setLens(getProbeLens(entry.getValue()));
                        break;
                    case "look":
                        builderNewBuilder.setLook(getProbeLook(entry.getValue()));
                        break;
                    case "metered_manual":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff4 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff4 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setMeteredManual(onOff4);
                        break;
                    case "video_size":
                        builderNewBuilder.setVideoSize(getProbeVideoSize(entry.getValue()));
                        break;
                    case "shutter_speed":
                        builderNewBuilder.setShutterSpeed(getProbeShutterSpeed(entry.getValue()));
                        break;
                    case "video_stabilizer":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff5 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff5 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setVideoStabilizer(onOff5);
                        break;
                    case "white_balance":
                        builderNewBuilder.setWhiteBalance(getProbeWhiteBalance(entry.getValue()));
                        break;
                    case "wind_noise_reduction":
                        builderNewBuilder.setWindNoiseReduction(entry.getValue());
                        break;
                    case "volume_key":
                        builderNewBuilder.setVolumeKey(getProbeVolumeKey(entry.getValue()));
                        break;
                    case "camera_key":
                        builderNewBuilder.setCameraKey(getProbeCameraKey(entry.getValue()));
                        break;
                    case "record_button_position":
                        builderNewBuilder.setRecordButtonPosition(getProbeRecordButtonPosition(entry.getValue()));
                        break;
                    case "destination_to_save":
                        builderNewBuilder.setDestinationToSave(getProbeDestinationToSave(entry.getValue()));
                        break;
                    case "remaining_memory":
                        builderNewBuilder.setRemainingMemory(getProbeRemainingMemory(entry.getValue()));
                        break;
                    case "mic":
                        builderNewBuilder.setMic(getProbeMic(entry.getValue()));
                        break;
                    case "iris":
                        builderNewBuilder.setIris(getProbeIris(entry.getValue()));
                        break;
                    case "video_mfhdr":
                        builderNewBuilder.setHdrQuality(getProbeHdrQuality(entry.getValue()));
                        break;
                    case "wb_mode":
                        builderNewBuilder.setWhiteBalanceMode(getProbeWhiteBalanceMode(entry.getValue()));
                        break;
                    case "temperature":
                        builderNewBuilder.setTemperature(Integer.parseInt(entry.getValue()));
                        break;
                    case "white_balance_ab":
                        builderNewBuilder.setWhiteBalanceAb(entry.getValue());
                        break;
                    case "white_balance_gm":
                        builderNewBuilder.setWhiteBalanceGm(entry.getValue());
                        break;
                    case "peaking":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff6 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff6 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setPeaking(onOff6);
                        break;
                    case "peaking_color":
                        builderNewBuilder.setPeakingColor(getProbePeakingColor(entry.getValue()));
                        break;
                    case "talkback":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff7 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff7 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setTalkback(onOff7);
                        break;
                    case "histogram":
                        if (entry.getValue().toUpperCase().equals(IDD_LUMINANCE)) {
                            onOff8 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff8 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setHistogram(onOff8);
                        break;
                    case "disp":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff9 = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff9 = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setDisp(onOff9);
                        break;
                }
            }
            return builderNewBuilder.build();
        } catch (Throwable th) {
            if (CamLog.DEBUG) {
                CamLog.m85w("getProbeSetting() found exception: " + th.getMessage());
            }
            return CinemaPro.CinemaProSetting.newBuilder().build();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:39:0x0080  */
    /* JADX WARN: Failed to clean up code after switch over string restore
    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 int, still in use, count: 1, list:
      (r0v0 int) from 0x0007: IF  (r0v0 int) != (-1348969254 int)  -> B:4:0x0009 A[HIDDEN]
    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
    	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:226)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:215)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.replaceWithMergedSwitch(SwitchOverStringVisitor.java:355)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:111)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:72)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:140)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:47)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:66)
     */
    private static CinemaPro.CinemaProSetting.AudioLevel getProbeAudioLevel(String str) {
        byte b;
        if (str.hashCode() != -1348969254) {
            switch (str) {
                case "LEVEL_0":
                    b = 0;
                    break;
                case "LEVEL_1":
                    b = 1;
                    break;
                case "LEVEL_2":
                    b = 2;
                    break;
                case "LEVEL_3":
                    b = 3;
                    break;
                case "LEVEL_4":
                    b = 4;
                    break;
                case "LEVEL_5":
                    b = 10;
                    break;
                case "LEVEL_6":
                    b = 5;
                    break;
                case "LEVEL_7":
                    b = 6;
                    break;
                case "LEVEL_8":
                    b = 7;
                    break;
                case "LEVEL_9":
                    b = 8;
                    break;
                default:
                    b = -1;
                    break;
            }
        } else if (str.equals("LEVEL_10")) {
            b = 9;
        } else {
            b = -1;
        }
        switch (b) {
            case 0:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_0;
            case 1:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_1;
            case 2:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_2;
            case 3:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_3;
            case 4:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_4;
            case 5:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_6;
            case 6:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_7;
            case 7:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_8;
            case 8:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_9;
            case 9:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_10;
            default:
                return CinemaPro.CinemaProSetting.AudioLevel.LEVEL_5;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:20:0x003d  */
    private static CinemaPro.CinemaProSetting.FrameLine getProbeFrameLine(String str) {
        byte b;
        switch (str) {
            case "_2_00_1":
                b = 1;
                break;
            case "_2_39_1":
                b = 0;
                break;
            case "OFF":
                b = 3;
                break;
            case "_4_3":
                b = 2;
                break;
            case "_16_9":
                b = 4;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.FrameLine._2_39_1;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.FrameLine._2_00_1;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSetting.FrameLine._4_3;
        }
        if (b == 3) {
            return CinemaPro.CinemaProSetting.FrameLine.FRAMELINE_OFF;
        }
        return CinemaPro.CinemaProSetting.FrameLine._16_9;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:20:0x003d  */
    private static CinemaPro.CinemaProSetting.Fps getProbeFps(String str) {
        byte b;
        switch (str) {
            case "FPS_119_88":
                b = 3;
                break;
            case "FPS_24":
                b = 4;
                break;
            case "FPS_25":
                b = 0;
                break;
            case "FPS_30":
                b = 1;
                break;
            case "FPS_60":
                b = 2;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.Fps.FPS_25;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.Fps.FPS_30;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSetting.Fps.FPS_60;
        }
        if (b == 3) {
            return CinemaPro.CinemaProSetting.Fps.FPS_120;
        }
        return CinemaPro.CinemaProSetting.Fps.FPS_24;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:74:0x010b  */
    private static CinemaPro.CinemaProSetting.Iso getProbeIso(String str) {
        switch (str) {
            case "ISO_AUTO":
                return CinemaPro.CinemaProSetting.Iso.ISO_AUTO;
            case "ISO_32":
                return CinemaPro.CinemaProSetting.Iso.ISO_32;
            case "ISO_40":
                return CinemaPro.CinemaProSetting.Iso.ISO_40;
            case "ISO_50":
                return CinemaPro.CinemaProSetting.Iso.ISO_50;
            case "ISO_64":
                return CinemaPro.CinemaProSetting.Iso.ISO_64;
            case "ISO_80":
                return CinemaPro.CinemaProSetting.Iso.ISO_80;
            case "ISO_100":
                return CinemaPro.CinemaProSetting.Iso.ISO_100;
            case "ISO_125":
                return CinemaPro.CinemaProSetting.Iso.ISO_125;
            case "ISO_160":
                return CinemaPro.CinemaProSetting.Iso.ISO_160;
            case "ISO_200":
                return CinemaPro.CinemaProSetting.Iso.ISO_200;
            case "ISO_250":
                return CinemaPro.CinemaProSetting.Iso.ISO_250;
            case "ISO_320":
                return CinemaPro.CinemaProSetting.Iso.ISO_320;
            case "ISO_400":
                return CinemaPro.CinemaProSetting.Iso.ISO_400;
            case "ISO_500":
                return CinemaPro.CinemaProSetting.Iso.ISO_500;
            case "ISO_640":
                return CinemaPro.CinemaProSetting.Iso.ISO_640;
            case "ISO_800":
                return CinemaPro.CinemaProSetting.Iso.ISO_800;
            case "ISO_1000":
                return CinemaPro.CinemaProSetting.Iso.ISO_1000;
            case "ISO_1250":
                return CinemaPro.CinemaProSetting.Iso.ISO_1250;
            case "ISO_1600":
                return CinemaPro.CinemaProSetting.Iso.ISO_1600;
            case "ISO_2000":
                return CinemaPro.CinemaProSetting.Iso.ISO_2000;
            case "ISO_2500":
                return CinemaPro.CinemaProSetting.Iso.ISO_2500;
            case "ISO_3200":
                return CinemaPro.CinemaProSetting.Iso.ISO_3200;
            case "ISO_25":
            default:
                return CinemaPro.CinemaProSetting.Iso.ISO_25;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:17:0x0032  */
    private static CinemaPro.CinemaProSetting.Lens getProbeLens(String str) {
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
            return CinemaPro.CinemaProSetting.Lens.LENS_TELE;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.Lens.LENS_ULTRA_WIDE;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSetting.Lens.LENS_TELE_PERI;
        }
        return CinemaPro.CinemaProSetting.Lens.LENS_WIDE;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:33:0x0068  */
    /* JADX WARN: Failed to clean up code after switch over string restore
    jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 int, still in use, count: 1, list:
      (r0v0 int) from 0x0007: IF  (r0v0 int) != (78159 int)  -> B:4:0x0009 A[HIDDEN]
    	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
    	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
    	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:226)
    	at jadx.core.utils.InsnRemover.remove(InsnRemover.java:215)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.replaceWithMergedSwitch(SwitchOverStringVisitor.java:355)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:111)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:72)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:140)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:47)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:66)
     */
    private static CinemaPro.CinemaProSetting.Look getProbeLook(String str) {
        byte b;
        if (str.hashCode() != 78159) {
            switch (str) {
                case "LOOK_01":
                    b = 0;
                    break;
                case "LOOK_02":
                    b = 1;
                    break;
                case "LOOK_03":
                    b = 2;
                    break;
                case "LOOK_04":
                    b = 3;
                    break;
                case "LOOK_05":
                    b = 4;
                    break;
                case "LOOK_06":
                    b = 5;
                    break;
                case "LOOK_07":
                    b = 6;
                    break;
                case "LOOK_08":
                    b = 7;
                    break;
                default:
                    b = -1;
                    break;
            }
        } else if (str.equals("OFF")) {
            b = 8;
        } else {
            b = -1;
        }
        switch (b) {
            case 0:
                return CinemaPro.CinemaProSetting.Look.LOOK_01;
            case 1:
                return CinemaPro.CinemaProSetting.Look.LOOK_02;
            case 2:
                return CinemaPro.CinemaProSetting.Look.LOOK_03;
            case 3:
                return CinemaPro.CinemaProSetting.Look.LOOK_04;
            case 4:
                return CinemaPro.CinemaProSetting.Look.LOOK_05;
            case 5:
                return CinemaPro.CinemaProSetting.Look.LOOK_06;
            case 6:
                return CinemaPro.CinemaProSetting.Look.LOOK_07;
            case 7:
                return CinemaPro.CinemaProSetting.Look.LOOK_08;
            default:
                return CinemaPro.CinemaProSetting.Look.LOOK_OFF;
        }
    }

    private static CinemaPro.CinemaProSetting.VideoSize getProbeVideoSize(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode != -898703978) {
            if (iHashCode == 2318276) {
                str.equals("_3840_1644");
            }
        } else if (str.equals("_2520_1080")) {
            return CinemaPro.CinemaProSetting.VideoSize._2520_1080;
        }
        return CinemaPro.CinemaProSetting.VideoSize._3840_1644;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:89:0x0148  */
    private static CinemaPro.CinemaProSetting.ShutterSpeed getProbeShutterSpeed(String str) {
        switch (str) {
            case "AUTO":
                return CinemaPro.CinemaProSetting.ShutterSpeed.SHUTTERSPEED_AUTO;
            case "D360_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D360_0;
            case "D300_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D300_0;
            case "D225_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D225_0;
            case "D172_8":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D172_8;
            case "D150_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D150_0;
            case "D144_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D144_0;
            case "D112_5":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D112_5;
            case "D90_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D90_0;
            case "D72_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D72_0;
            case "D56_3":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D56_3;
            case "D45_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D45_0;
            case "D36_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D36_0;
            case "D28_1":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D28_1;
            case "D22_5":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D22_5;
            case "D18_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D18_0;
            case "D14_1":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D14_1;
            case "D11_2":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D11_2;
            case "D9_0":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D9_0;
            case "D7_2":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D7_2;
            case "D5_6":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D5_6;
            case "D4_5":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D4_5;
            case "D3_6":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D3_6;
            case "D2_8":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D2_8;
            case "D2_3":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D2_3;
            case "D1_8":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D1_8;
            case "D1_4":
                return CinemaPro.CinemaProSetting.ShutterSpeed.D1_4;
            case "D180_0":
            default:
                return CinemaPro.CinemaProSetting.ShutterSpeed.D180_0;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:35:0x006f  */
    private static CinemaPro.CinemaProSetting.WhiteBalance getProbeWhiteBalance(String str) {
        switch (str) {
            case "CUSTOM":
                return CinemaPro.CinemaProSetting.WhiteBalance.CUSTOM;
            case "INCANDESCENT":
                return CinemaPro.CinemaProSetting.WhiteBalance.INCANDESCENT;
            case "FLUORESCENT":
                return CinemaPro.CinemaProSetting.WhiteBalance.FLUORESCENT;
            case "DAYLIGHT":
                return CinemaPro.CinemaProSetting.WhiteBalance.DAYLIGHT;
            case "CLOUDY_DAYLIGHT":
                return CinemaPro.CinemaProSetting.WhiteBalance.CLOUDY_DAYLIGHT;
            case "SHADE":
                return CinemaPro.CinemaProSetting.WhiteBalance.SHADE;
            case "TEMPERATURE1":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_1;
            case "TEMPERATURE2":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_2;
            case "TEMPERATURE3":
                return CinemaPro.CinemaProSetting.WhiteBalance.TEMP_3;
            case "AUTO":
            default:
                return CinemaPro.CinemaProSetting.WhiteBalance.WHITEBALANCE_AUTO;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:17:0x0032  */
    private static CinemaPro.CinemaProSetting.VolumeKey getProbeVolumeKey(String str) {
        byte b;
        switch (str) {
            case "VOLUME":
                b = 1;
                break;
            case "RECORDING":
                b = 0;
                break;
            case "OFF":
                b = 3;
                break;
            case "FOCUS":
                b = 2;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.VolumeKey.VOLUMEKEY_RECORDING;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.VolumeKey.VOLUMEKEY_VOLUME;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSetting.VolumeKey.VOLUMEKEY_FOCUS;
        }
        return CinemaPro.CinemaProSetting.VolumeKey.VOLUMEKEY_OFF;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0033  */
    private static CinemaPro.CinemaProSetting.CameraKey getProbeCameraKey(String str) {
        byte b;
        int iHashCode = str.hashCode();
        if (iHashCode != -514814511) {
            if (iHashCode != 78159) {
                if (iHashCode == 2196044 && str.equals("GRAB")) {
                    b = 1;
                } else {
                    b = -1;
                }
            } else if (str.equals("OFF")) {
                b = 0;
            } else {
                b = -1;
            }
        } else if (str.equals("RECORDING")) {
            b = 2;
        } else {
            b = -1;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.CameraKey.CAMERAKEY_OFF;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.CameraKey.CAMERAKEY_GRAB;
        }
        return CinemaPro.CinemaProSetting.CameraKey.CAMERAKEY_RECORDING;
    }

    private static CinemaPro.CinemaProSetting.RecordButtonPosition getProbeRecordButtonPosition(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == 72626913) {
            str.equals("LOWER");
        } else if (iHashCode == 80961666 && str.equals("UPPER")) {
            return CinemaPro.CinemaProSetting.RecordButtonPosition.UPPER;
        }
        return CinemaPro.CinemaProSetting.RecordButtonPosition.LOWER;
    }

    private static CinemaPro.CinemaProSetting.HdrQuality getProbeHdrQuality(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode != 2527) {
            if (iHashCode == 78159) {
                str.equals("OFF");
            }
        } else if (str.equals(IDD_ON)) {
            return CinemaPro.CinemaProSetting.HdrQuality.HIGH;
        }
        return CinemaPro.CinemaProSetting.HdrQuality.STANDARD;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:17:0x0036  */
    private static CinemaPro.CinemaProSetting.PeakingColor getProbePeakingColor(String str) {
        byte b;
        switch (str.toUpperCase()) {
            case "YELLOW":
                b = 2;
                break;
            case "RED":
                b = 1;
                break;
            case "BLUE":
                b = 3;
                break;
            case "WHITE":
                b = 0;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProSetting.PeakingColor.WHITE;
        }
        if (b == 1) {
            return CinemaPro.CinemaProSetting.PeakingColor.RED;
        }
        if (b == 2) {
            return CinemaPro.CinemaProSetting.PeakingColor.YELLOW;
        }
        return CinemaPro.CinemaProSetting.PeakingColor.BLUE;
    }

    private static CinemaPro.CinemaProSetting.WhiteBalanceMode getProbeWhiteBalanceMode(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == -1926768929) {
            str.equals("PRESET");
        } else if (iHashCode == -1820305068 && str.equals("TEMPERATURE")) {
            return CinemaPro.CinemaProSetting.WhiteBalanceMode.TEMPERATURE;
        }
        return CinemaPro.CinemaProSetting.WhiteBalanceMode.PRESET;
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00a0  */
    private static CinemaPro.CinemaProEnvironment getProbeEnvironment(Map<String, String> map) {
        CinemaPro.CinemaProCommon.OnOff onOff;
        try {
            CinemaPro.CinemaProEnvironment.Builder builderNewBuilder = CinemaPro.CinemaProEnvironment.newBuilder();
            for (Map.Entry<String, String> entry : map.entrySet()) {
                switch (entry.getKey().toLowerCase()) {
                    case "awb_lock":
                        if (entry.getValue().toUpperCase().equals(IDD_ON)) {
                            onOff = CinemaPro.CinemaProCommon.OnOff.ON;
                        } else {
                            onOff = CinemaPro.CinemaProCommon.OnOff.OFF;
                        }
                        builderNewBuilder.setAwbLock(onOff);
                        break;
                    case "frame_statistics.histogram":
                        builderNewBuilder.setHistogram(entry.getValue());
                        break;
                    case "frame_statistics.long_frames":
                        builderNewBuilder.setLongFrames(entry.getValue());
                        break;
                    case "is_favorite":
                        if (entry.getValue() != null && entry.getValue().toLowerCase().equals(IDD_TRUE)) {
                            builderNewBuilder.setIsFavorite(true);
                            break;
                        } else {
                            builderNewBuilder.setIsFavorite(false);
                            break;
                        }
                        break;
                    case "pull_focus":
                        builderNewBuilder.setPullFocus(Integer.parseInt(entry.getValue()));
                        break;
                    case "rec_time":
                        builderNewBuilder.setRecTime(Integer.parseInt(entry.getValue()));
                        break;
                    case "stop_factor":
                        builderNewBuilder.setStopFactor(getProbeStopFactor(entry.getValue()));
                        break;
                    case "is_dialog_shown":
                        if (entry.getValue() != null && entry.getValue().toLowerCase().equals(IDD_TRUE)) {
                            builderNewBuilder.setIsDialogShown(true);
                            break;
                        } else {
                            builderNewBuilder.setIsDialogShown(false);
                            break;
                        }
                        break;
                    case "capture_trigger":
                        builderNewBuilder.setCaptureTrigger(getProbeCaptureTrigger(entry.getValue()));
                        break;
                    case "zoom":
                        builderNewBuilder.setZoom(entry.getValue());
                        break;
                    case "zoom_times":
                        builderNewBuilder.setZoomTimes(Integer.parseInt(entry.getValue()));
                        break;
                }
            }
            return builderNewBuilder.build();
        } catch (Throwable th) {
            if (CamLog.DEBUG) {
                CamLog.m85w("getProbeEnvironment() found exception: " + th.getMessage());
            }
            return CinemaPro.CinemaProEnvironment.newBuilder().build();
        }
    }

    private static CinemaPro.CinemaProEnvironment.StopOperation getProbeStopFactor(String str) {
        int iHashCode = str.hashCode();
        if (iHashCode == -1139311626) {
            str.equals("USER_STOP");
        } else if (iHashCode == -258660406 && str.equals("THERMAL_STOP")) {
            return CinemaPro.CinemaProEnvironment.StopOperation.THERMAL_STOP;
        }
        return CinemaPro.CinemaProEnvironment.StopOperation.USER_STOP;
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0033  */
    private static CinemaPro.CinemaProEnvironment.CaptureTrigger getProbeCaptureTrigger(String str) {
        byte b;
        int iHashCode = str.hashCode();
        if (iHashCode != -1525748187) {
            if (iHashCode != -1066201190) {
                if (iHashCode == 1989891437 && str.equals("SW_BUTTON")) {
                    b = 2;
                } else {
                    b = -1;
                }
            } else if (str.equals("VOLUME_KEY")) {
                b = 1;
            } else {
                b = -1;
            }
        } else if (str.equals("CAMERA_KEY")) {
            b = 0;
        } else {
            b = -1;
        }
        if (b == 0) {
            return CinemaPro.CinemaProEnvironment.CaptureTrigger.CAMERA_KEY;
        }
        if (b == 1) {
            return CinemaPro.CinemaProEnvironment.CaptureTrigger.VOLUME_KEY;
        }
        return CinemaPro.CinemaProEnvironment.CaptureTrigger.SW_BUTTON;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.research.idd.IddUtil$1 */
    static /* synthetic */ class C11011 {
        static final /* synthetic */ int[] $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId;

        static {
            int[] iArr = new int[DialogId.values().length];
            $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId = iArr;
            try {
                iArr[DialogId.ERROR_RECORDING_EXTERNAL_APP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MAX_CLIP_NUMBER_REACHED_FOR_RECORDING.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_FULL.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_UNAVAILABLE_FATAL.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_UNAVAILABLE.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.THERMAL_CRITICAL_ON_LAUNCH.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.THERMAL_CRITICAL.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.LOW_BATTERY_CRITICAL_ON_IDLE.ordinal()] = 8;
            } catch (NoSuchFieldError unused8) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.LOW_BATTERY_CRITICAL_ON_RECORDING.ordinal()] = 9;
            } catch (NoSuchFieldError unused9) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.ERROR_USE_OF_CAMERA_RESTRICTED.ordinal()] = 10;
            } catch (NoSuchFieldError unused10) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.ERROR_IN_USE_BY_ANOTHER_APPLICATION.ordinal()] = 11;
            } catch (NoSuchFieldError unused11) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.ERROR_UNKNOWN.ordinal()] = 12;
            } catch (NoSuchFieldError unused12) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MAX_DURATION_REACHED.ordinal()] = 13;
            } catch (NoSuchFieldError unused13) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MAX_FILESIZE_REACHED.ordinal()] = 14;
            } catch (NoSuchFieldError unused14) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MAX_CLIP_NUMBER_REACHED_FOR_CAPTURE.ordinal()] = 15;
            } catch (NoSuchFieldError unused15) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.PROJECT_LOAD_FAILED.ordinal()] = 16;
            } catch (NoSuchFieldError unused16) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING.ordinal()] = 17;
            } catch (NoSuchFieldError unused17) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_RESOLUTION_SETTING_AFTER_REC.ordinal()] = 18;
            } catch (NoSuchFieldError unused18) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_FPS_SETTING.ordinal()] = 19;
            } catch (NoSuchFieldError unused19) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING.ordinal()] = 20;
            } catch (NoSuchFieldError unused20) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_PROJECT_FPS_SETTING_AFTER_REC.ordinal()] = 21;
            } catch (NoSuchFieldError unused21) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_PROJECT_SETTING_DUE_TO_AFTER_REC.ordinal()] = 22;
            } catch (NoSuchFieldError unused22) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.SLOW_VIDEO_RESTRICTION.ordinal()] = 23;
            } catch (NoSuchFieldError unused23) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_RECORDING_DUE_TO_HIGH_SPEED.ordinal()] = 24;
            } catch (NoSuchFieldError unused24) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_FPS_DUE_TO_RECORDING_SD_CARD.ordinal()] = 25;
            } catch (NoSuchFieldError unused25) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNAVAILABLE_CHANGE_SETTINGS_DUE_TO_UNMOUNTED_SD.ordinal()] = 26;
            } catch (NoSuchFieldError unused26) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_FULL_SD.ordinal()] = 27;
            } catch (NoSuchFieldError unused27) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNMOUNTED_SD.ordinal()] = 28;
            } catch (NoSuchFieldError unused28) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_FPS_DUE_TO_PROJECT_FPS_120.ordinal()] = 29;
            } catch (NoSuchFieldError unused29) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_SELECT_SETTING_DUE_TO_EXTERNAL_MIC.ordinal()] = 30;
            } catch (NoSuchFieldError unused30) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_CHANGE_STABILIZER.ordinal()] = 31;
            } catch (NoSuchFieldError unused31) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.MEMORY_RECALL_SETTING_LOAD_FAILED.ordinal()] = 32;
            } catch (NoSuchFieldError unused32) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_CHANGE_HDR_QUALITY.ordinal()] = 33;
            } catch (NoSuchFieldError unused33) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_TAKE_GRAB_DUE_TO_PEAKING.ordinal()] = 34;
            } catch (NoSuchFieldError unused34) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.ERROR_IN_USE_BY_SD_CARD.ordinal()] = 35;
            } catch (NoSuchFieldError unused35) {
            }
            try {
                $SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[DialogId.UNABLE_TO_RECORDING_DUE_TO_4K_60FPS.ordinal()] = 36;
            } catch (NoSuchFieldError unused36) {
            }
        }
    }

    public static int getErrorDialogNumber(DialogId dialogId) {
        switch (C11011.$SwitchMap$com$sonymobile$cinemapro$view$messagedialog$DialogId[dialogId.ordinal()]) {
            case 1:
                return 1;
            case 2:
                return 2;
            case 3:
                return 3;
            case 4:
            case 5:
                return 4;
            case 6:
                return 5;
            case 7:
                return 6;
            case 8:
                return 7;
            case 9:
                return 8;
            case 10:
                return 9;
            case 11:
            case 12:
                return 10;
            case 13:
                return 12;
            case 14:
                return 13;
            case 15:
                return 15;
            case 16:
                return 17;
            case 17:
                return 18;
            case 18:
                return 19;
            case 19:
                return 20;
            case 20:
                return 21;
            case 21:
                return 22;
            case 22:
                return 23;
            case 23:
                return 24;
            case 24:
                return 34;
            case 25:
                return 35;
            case 26:
                return 37;
            case 27:
                return 38;
            case 28:
                return 39;
            case 29:
                return 40;
            case 30:
                return 41;
            case 31:
                return 42;
            case 32:
                return 45;
            case 33:
                return 47;
            case 34:
                return 49;
            case 35:
                return 50;
            case 36:
                return IddUtilCommon.DIALOG_NUM_UNKNOWN;
            default:
                return Integer.MAX_VALUE;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:26:0x0053  */
    private static CinemaPro.CinemaProFocusChanged.AfKey getProbeAfkey(String str) {
        byte b;
        switch (str) {
            case "VOL_PLUS":
                b = 2;
                break;
            case "UP":
                b = 4;
                break;
            case "DOWN":
                b = 5;
                break;
            case "POS_A":
                b = 0;
                break;
            case "POS_B":
                b = 1;
                break;
            case "VOL_MINUS":
                b = 3;
                break;
            case "CENTER":
                b = 6;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaPro.CinemaProFocusChanged.AfKey.POS_A;
        }
        if (b == 1) {
            return CinemaPro.CinemaProFocusChanged.AfKey.POS_B;
        }
        if (b == 2) {
            return CinemaPro.CinemaProFocusChanged.AfKey.VOL_PLUS;
        }
        if (b == 3) {
            return CinemaPro.CinemaProFocusChanged.AfKey.VOL_MINUS;
        }
        if (b == 4) {
            return CinemaPro.CinemaProFocusChanged.AfKey.UP;
        }
        if (b == 5) {
            return CinemaPro.CinemaProFocusChanged.AfKey.DOWN;
        }
        return CinemaPro.CinemaProFocusChanged.AfKey.CENTER;
    }

    public static void setIddEnabled(boolean z) {
        mEnableSendIdd = z;
        IddUtilCommon.setIddEnabled(z);
    }

    public static void sendEventMemory(Map<String, String> map, String str, String str2) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendEventMemory(): settings = " + map + ", action = " + str + ", memoryOrRecall = " + str2);
            }
            try {
                CinemaPro.CinemaProMemory.Builder builderNewBuilder = CinemaPro.CinemaProMemory.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                if (map != null) {
                    builderNewBuilder.setSetting(getProbeSetting(map));
                }
                if (str != null) {
                    builderNewBuilder.setAction(str);
                }
                if (str2 != null) {
                    builderNewBuilder.setMemoryOrRecall(str2);
                }
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }
}
