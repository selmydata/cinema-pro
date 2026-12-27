package com.sonymobile.cinemapro.configuration.parameters;

import android.content.Context;
import com.google.gson.Gson;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CameraParameters;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r4v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance, still in use, count: 1, list:
  (r4v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance) from 0x00e8: FILLED_NEW_ARRAY 
  (r9v0 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r1v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r2v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r3v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r4v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r5v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r12v4 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r13v2 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
  (r14v1 com.sonymobile.cinemapro.configuration.parameters.WhiteBalance)
 A[WRAPPED] (LINE:136) elemType: com.sonymobile.cinemapro.configuration.parameters.WhiteBalance
	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
	at jadx.core.utils.InsnRemover.removeAllAndUnbind(InsnRemover.java:257)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:187)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes.dex */
public final class WhiteBalance implements UserSettingStringValue {
    AUTO(-1, -1, "auto", -1),
    INCANDESCENT(-1, -1, CameraParameters.WHITE_BALANCE_INCANDESCENT, -1),
    FLUORESCENT(-1, -1, CameraParameters.WHITE_BALANCE_FLUORESCENT, -1),
    DAYLIGHT(-1, -1, CameraParameters.WHITE_BALANCE_DAYLIGHT, -1),
    CLOUDY_DAYLIGHT(-1, -1, CameraParameters.WHITE_BALANCE_CLOUDY_DAYLIGHT, -1),
    SHADE(-1, -1, CameraParameters.WHITE_BALANCE_SHADE, -1),
    TEMPERATURE1(-1, -1, CameraParameters.WHITE_BALANCE_TEMPERATURE1, -1),
    TEMPERATURE2(-1, -1, CameraParameters.WHITE_BALANCE_TEMPERATURE2, -1),
    TEMPERATURE3(-1, -1, CameraParameters.WHITE_BALANCE_TEMPERATURE3, -1),
    CUSTOM(-1, -1, CameraParameters.WHITE_BALANCE_CUSTOM1, -1),
    CUSTOM2(-1, -1, CameraParameters.WHITE_BALANCE_CUSTOM2, -1),
    CUSTOM3(-1, -1, CameraParameters.WHITE_BALANCE_CUSTOM3, -1);

    public static final float AB_FLOAT_ONE_STEP_VALUE = 0.5f;
    public static final int AB_VALUE_ARRAY_NUMBER = 0;
    public static final float DEFAULT_CUSTOM_GM = 0.0f;
    public static final float DEFAULT_TEMPERATURE = 5500.0f;
    private static final String DELIMITER = ",";
    public static final float GM_FLOAT_ONE_STEP_VALUE = 0.25f;
    public static final int GM_VALUE_ARRAY_NUMBER = 1;
    public static final float[] INITIAL_AB_GM_VALUE;
    public static final int[] INITIAL_TEMPERATURE_WB_RATIO;
    public static final int[] INITIAL_WB_RATIO;
    public static final String TAG = "WhiteBalance";
    public static final float TEMPERATURE_INTERVAL = 100.0f;
    private static final int sParameterTextId = -1;
    private static final WhiteBalance[] sPresetTable;
    private static final WhiteBalance[] sTemperatureTable;
    private final int mIconId;
    private final int mTabIconId;
    private final int mTextId;
    private final String mValue;

    public static int convertAbToProgress(float f, boolean z) {
        return z ? (int) (f / 0.5f) : (int) f;
    }

    public static int convertGmToProgress(float f, boolean z) {
        return z ? (int) (f / 0.25f) : (int) f;
    }

    public static float convertProgressToAb(int i, boolean z) {
        return z ? i * 0.5f : i;
    }

    public static float convertProgressToGm(int i, boolean z) {
        return z ? i * 0.25f : i;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getKeyTextId() {
        return -1;
    }

    public static WhiteBalance valueOf(String str) {
        return (WhiteBalance) Enum.valueOf(WhiteBalance.class, str);
    }

    public static WhiteBalance[] values() {
        return (WhiteBalance[]) $VALUES.clone();
    }

    static {
        WhiteBalance whiteBalance = AUTO;
        WhiteBalance whiteBalance2 = CUSTOM;
        WhiteBalance whiteBalance3 = CUSTOM2;
        WhiteBalance whiteBalance4 = CUSTOM3;
        INITIAL_WB_RATIO = new int[]{0, 0};
        INITIAL_TEMPERATURE_WB_RATIO = new int[]{11936, 24616};
        INITIAL_AB_GM_VALUE = new float[]{0.0f, 0.0f};
        sPresetTable = new WhiteBalance[]{whiteBalance, whiteBalance, whiteBalance, whiteBalance, whiteBalance, whiteBalance, whiteBalance2, whiteBalance3, whiteBalance4};
        sTemperatureTable = new WhiteBalance[]{whiteBalance, whiteBalance, whiteBalance, whiteBalance, whiteBalance2, whiteBalance3, whiteBalance4};
    }

    private WhiteBalance(int i, int i2, String str, int i3) {
        super(str, i);
        this.mIconId = i;
        this.mTextId = i2;
        this.mValue = str;
        this.mTabIconId = i3;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public void apply(UserSettingApplicable userSettingApplicable) {
        userSettingApplicable.set(this);
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public UserSettingKey getKey() {
        return UserSettingKey.WHITE_BALANCE;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getIconId() {
        return this.mIconId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public int getTextId() {
        return this.mTextId;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getValue() {
        return this.mValue;
    }

    public static WhiteBalance[] getOptions(CapturingMode capturingMode, WbMode wbMode) {
        WhiteBalance[] whiteBalanceArr;
        ArrayList arrayList = new ArrayList();
        if (PlatformCapability.isPrepared()) {
            List<String> list = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode)).WHITE_BALANCE.get();
            if (wbMode == WbMode.TEMPERATURE && PlatformCapability.isWbTemperatureSupported(CameraInfoUtil.getCameraId(capturingMode))) {
                whiteBalanceArr = sTemperatureTable;
            } else {
                whiteBalanceArr = sPresetTable;
            }
            if (!list.isEmpty()) {
                for (WhiteBalance whiteBalance : whiteBalanceArr) {
                    Iterator<String> it = list.iterator();
                    while (it.hasNext()) {
                        if (whiteBalance.getValue().equals(it.next())) {
                            arrayList.add(whiteBalance);
                            break;
                        }
                    }
                }
            }
        } else {
            arrayList.add(AUTO);
        }
        return (WhiteBalance[]) arrayList.toArray(new WhiteBalance[0]);
    }

    public boolean isWhiteBalanceCustom() {
        return this == CUSTOM || this == CUSTOM2 || this == CUSTOM3;
    }

    public boolean isWhiteBalanceTemperature() {
        return this == TEMPERATURE1 || this == TEMPERATURE2 || this == TEMPERATURE3;
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingValue
    public String getName() {
        return getClass().getName();
    }

    public int getTabIconId() {
        return this.mTabIconId;
    }

    public static WhiteBalance getDefaultValue(CapturingMode capturingMode, WbMode wbMode) {
        if (wbMode == WbMode.TEMPERATURE) {
            return AUTO;
        }
        List<String> list = PlatformCapability.getCameraCapability(CameraInfoUtil.getCameraId(capturingMode)).WHITE_BALANCE.get();
        WhiteBalance whiteBalance = DAYLIGHT;
        return list.contains(whiteBalance.getValue()) ? whiteBalance : AUTO;
    }

    public static float convertAbGmValuesToAbValue(String str) {
        if (str == null) {
            return INITIAL_AB_GM_VALUE[0];
        }
        return ((float[]) new Gson().fromJson(str, float[].class))[0];
    }

    public static float convertAbGmValuesToGmValue(String str) {
        if (str == null) {
            return INITIAL_AB_GM_VALUE[1];
        }
        return ((float[]) new Gson().fromJson(str, float[].class))[1];
    }

    public static float constrainCustomGmFloatValue(CameraInfo.CameraId cameraId, float f) {
        float fFloatValue = ((Float) PlatformCapability.getAwbColorCompensationGmFloat(cameraId).getUpper()).floatValue() / 2.0f;
        float fFloatValue2 = ((Float) PlatformCapability.getAwbColorCompensationGmFloat(cameraId).getLower()).floatValue() / 2.0f;
        if (f >= fFloatValue - 0.125f) {
            return fFloatValue;
        }
        if (f < fFloatValue2 + 0.125f) {
            return fFloatValue2;
        }
        if (f % 0.25f == 0.0f) {
            return f;
        }
        return ((int) ((f >= 0.0f ? f + 0.125f : (f - 0.125f) + 1.0E-4f) / 0.25f)) * 0.25f;
    }

    public static String getTemperatureDisplayText(Context context, CameraInfo.CameraId cameraId, float f, int i) {
        return getTemperatureText(context, cameraId, f, i);
    }

    public static String getTemperatureContentDescriptionText(Context context, CameraInfo.CameraId cameraId, float f, int i) {
        return getTemperatureText(context, cameraId, f, i);
    }

    public static String getTemperatureText(Context context, CameraInfo.CameraId cameraId, float f, int i) {
        if (context == null) {
            return "";
        }
        StringBuilder sb = new StringBuilder();
        float fFloatValue = ((Float) PlatformCapability.getSupportedWbTemperatureRange(cameraId).getUpper()).floatValue();
        float fFloatValue2 = ((Float) PlatformCapability.getSupportedWbTemperatureRange(cameraId).getLower()).floatValue();
        if (f < fFloatValue2 - 50.0f) {
            sb.append("<");
            f = fFloatValue2;
        } else if (f >= fFloatValue + 50.0f) {
            sb.append(">");
            f = fFloatValue;
        } else if (f % 100.0f != 0.0f) {
            f = ((int) ((f + 50.0f) / 100.0f)) * 100.0f;
        }
        if (context.getString(i).contains("%d")) {
            sb.append(context.getString(i, Integer.valueOf((int) f))).append(")");
            return sb.toString();
        }
        sb.append(context.getString(i, Float.valueOf(f)));
        return sb.toString();
    }

    public static String getDefaultExtensionValue() {
        HashMap map = new HashMap();
        HashMap map2 = new HashMap();
        HashMap map3 = new HashMap();
        HashMap map4 = new HashMap();
        for (WhiteBalance whiteBalance : values()) {
            map.put(whiteBalance.getValue(), Arrays.toString(INITIAL_AB_GM_VALUE));
            if (whiteBalance.isWhiteBalanceCustom()) {
                if (PlatformCapability.isAwbAbGmCompensationFloatSupported(CameraInfoUtil.getCameraId(Lens.getDefaultValue().getCapturingMode()))) {
                    map2.put(whiteBalance.getValue(), INITIAL_TEMPERATURE_WB_RATIO);
                } else {
                    map2.put(whiteBalance.getValue(), INITIAL_WB_RATIO);
                }
                map4.put(whiteBalance.getValue(), Float.valueOf(0.0f));
            }
            if (whiteBalance.isWhiteBalanceCustom() || whiteBalance.isWhiteBalanceTemperature()) {
                map3.put(whiteBalance.getValue(), Float.valueOf(5500.0f));
            }
        }
        return new WbExtensionData(map2, map, map3, map4).serialize();
    }

    @Override // com.sonymobile.cinemapro.configuration.parameters.UserSettingStringValue
    public String getInitialStringValue() {
        return getDefaultExtensionValue();
    }
}
