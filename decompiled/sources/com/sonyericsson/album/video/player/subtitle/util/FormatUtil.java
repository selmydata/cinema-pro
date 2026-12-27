package com.sonyericsson.album.video.player.subtitle.util;

import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.Logger;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;

/* JADX INFO: loaded from: classes.dex */
public class FormatUtil {
    public static TimeExpression getTimeExpression(String str, float f, int i, int i2) {
        Integer integer;
        Integer milliSeconds;
        if (str == null) {
            return null;
        }
        String[] strArrSplit = str.split(StorageUtil.COLON_CHAR);
        if (strArrSplit.length >= 3) {
            Integer integer2 = getInteger(strArrSplit[0]);
            if (integer2 == null || (integer = getInteger(strArrSplit[1])) == null || (milliSeconds = getMilliSeconds(strArrSplit[2])) == null) {
                return null;
            }
            int iIntValue = (((integer2.intValue() * 60) + integer.intValue()) * Constants.ONE_MINUTE) + milliSeconds.intValue();
            if (strArrSplit.length == 4) {
                Float frames = getFrames(strArrSplit[3], i);
                if (frames == null) {
                    return null;
                }
                float fFloatValue = frames.floatValue();
                if (fFloatValue >= 0.0f && fFloatValue < f) {
                    iIntValue += (int) ((fFloatValue / f) * 1000.0f);
                }
            }
            return new TimeExpression(iIntValue, false);
        }
        Float valueByMetric = getValueByMetric(str, "ms");
        if (valueByMetric != null) {
            return new TimeExpression(valueByMetric.intValue(), true);
        }
        Float valueByMetric2 = getValueByMetric(str, "s");
        if (valueByMetric2 != null) {
            return new TimeExpression((int) (valueByMetric2.floatValue() * 1000.0f), true);
        }
        Float valueByMetric3 = getValueByMetric(str, "m");
        if (valueByMetric3 != null) {
            return new TimeExpression((int) (valueByMetric3.floatValue() * 60.0f * 1000.0f), true);
        }
        Float valueByMetric4 = getValueByMetric(str, "h");
        if (valueByMetric4 != null) {
            return new TimeExpression((int) (valueByMetric4.floatValue() * 60.0f * 60.0f * 1000.0f), true);
        }
        Float valueByMetric5 = getValueByMetric(str, "f");
        if (valueByMetric5 != null && f != 0.0f) {
            return new TimeExpression((int) ((valueByMetric5.floatValue() / f) * 1000.0f), true);
        }
        Float valueByMetric6 = getValueByMetric(str, "t");
        if (valueByMetric6 == null || i2 == 0) {
            return null;
        }
        return new TimeExpression((int) ((valueByMetric6.floatValue() / i2) * 1000.0f), true);
    }

    private static Integer getMilliSeconds(String str) {
        Float f;
        int iIndexOf = str.indexOf(".");
        if (iIndexOf != -1) {
            if (str.substring(iIndexOf + 1).indexOf(".") != -1 || (f = getFloat(str)) == null) {
                return null;
            }
            return Integer.valueOf((int) (f.floatValue() * 1000.0f));
        }
        Integer integer = getInteger(str);
        if (integer != null) {
            return Integer.valueOf(integer.intValue() * 1000);
        }
        return null;
    }

    private static Float getFrames(String str, int i) {
        int iIndexOf = str.indexOf(".");
        if (iIndexOf == -1) {
            return getFloat(str);
        }
        Integer integer = getInteger(str.substring(0, iIndexOf));
        Integer integer2 = getInteger(str.substring(iIndexOf + 1));
        if (integer == null || integer2 == null) {
            return null;
        }
        float fIntValue = integer.intValue();
        int iIntValue = integer2.intValue();
        if (iIntValue >= 0 && iIntValue < i) {
            fIntValue += iIntValue / i;
        }
        return Float.valueOf(fIntValue);
    }

    public static float getLength(String str, float f, int i, int i2, int i3, float f2, float f3, boolean z) {
        float fFloatValue;
        float f4;
        if (str == null) {
            return 0.0f;
        }
        Float valueByMetric = getValueByMetric(str, "px");
        if (valueByMetric == null) {
            Float valueByMetric2 = getValueByMetric(str, "em");
            if (valueByMetric2 != null) {
                return f2 * valueByMetric2.floatValue();
            }
            Float valueByMetric3 = getValueByMetric(str, "c");
            if (valueByMetric3 == null) {
                Float valueByMetric4 = getValueByMetric(str, UserSettingValueHolder.REPLACEMENT_MINUS);
                if (valueByMetric4 == null) {
                    return 0.0f;
                }
                float fFloatValue2 = (f3 * valueByMetric4.floatValue()) / 100.0f;
                return (!z || i2 == 0) ? fFloatValue2 : (fFloatValue2 * i) / i2;
            }
            if (i3 == 0) {
                return 0.0f;
            }
            fFloatValue = valueByMetric3.floatValue() * f;
            f4 = i3;
        } else {
            if (i2 == 0) {
                return 0.0f;
            }
            fFloatValue = valueByMetric.floatValue() * i;
            f4 = i2;
        }
        return fFloatValue / f4;
    }

    private static Float getValueByMetric(String str, String str2) {
        int iIndexOf = str.indexOf(str2);
        if (iIndexOf == -1 || iIndexOf != str.length() - str2.length()) {
            return null;
        }
        return getFloat(str.substring(0, iIndexOf));
    }

    public static Integer getInteger(String str) {
        if (str == null) {
            return null;
        }
        try {
            return Integer.valueOf(str);
        } catch (NumberFormatException e) {
            Logger.m70w("get integer failed : " + e);
            return null;
        }
    }

    public static Integer getInteger(String str, int i) {
        if (str == null) {
            return null;
        }
        try {
            return Integer.valueOf(str, i);
        } catch (NumberFormatException e) {
            Logger.m70w("get integer failed : " + e);
            return null;
        }
    }

    public static Float getFloat(String str) {
        if (str == null) {
            return null;
        }
        try {
            return Float.valueOf(str);
        } catch (NumberFormatException e) {
            Logger.m70w("get float failed : " + e);
            return null;
        }
    }

    private FormatUtil() {
    }
}
