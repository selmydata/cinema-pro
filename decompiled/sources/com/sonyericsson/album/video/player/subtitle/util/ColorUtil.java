package com.sonyericsson.album.video.player.subtitle.util;

import android.graphics.Color;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.InputDeviceCompat;
import androidx.core.view.ViewCompat;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ColorUtil {
    private static final int DEFAULT_COLOR = -1;
    private static final Map<String, Integer> sColorMap;

    static {
        HashMap map = new HashMap();
        sColorMap = map;
        map.put("transparent", 0);
        map.put("black", Integer.valueOf(ViewCompat.MEASURED_STATE_MASK));
        map.put("silver", -4144960);
        map.put("gray", -8355712);
        map.put("white", -1);
        map.put("maroon", -8388608);
        map.put("red", Integer.valueOf(SupportMenu.CATEGORY_MASK));
        map.put("purple", -8388480);
        map.put("fuchsia", -65281);
        map.put("magenta", -65281);
        map.put("green", -16744448);
        map.put("lime", -16711936);
        map.put("olive", -8355840);
        map.put("yellow", Integer.valueOf(InputDeviceCompat.SOURCE_ANY));
        map.put("navy", -16777088);
        map.put("blue", -16776961);
        map.put("teal", -16744320);
        map.put("aqua", -16711681);
        map.put("cyan", -16711681);
    }

    public static int get(String str) {
        if (str.indexOf("#") == 0) {
            if (str.length() != 7 && str.length() != 9) {
                return -1;
            }
            int color = getColor(str.substring(1, 3), 16);
            int color2 = getColor(str.substring(3, 5), 16);
            int color3 = getColor(str.substring(5, 7), 16);
            if (str.length() == 7) {
                return Color.rgb(color, color2, color3);
            }
            return Color.argb(getColor(str.substring(7, 9), 16), color, color2, color3);
        }
        if (str.indexOf("rgb(") == 0 && str.charAt(str.length() - 1) == ')') {
            String[] strArrSplit = str.substring(4, str.length() - 1).split(",");
            if (strArrSplit.length == 3) {
                return Color.rgb(getColor(strArrSplit[0], 10), getColor(strArrSplit[1], 10), getColor(strArrSplit[2], 10));
            }
            return -1;
        }
        if (str.indexOf("rgba(") == 0 && str.charAt(str.length() - 1) == ')') {
            String[] strArrSplit2 = str.substring(5, str.length() - 1).split(",");
            if (strArrSplit2.length != 4) {
                return -1;
            }
            return Color.argb(getColor(strArrSplit2[3], 10), getColor(strArrSplit2[0], 10), getColor(strArrSplit2[1], 10), getColor(strArrSplit2[2], 10));
        }
        Integer namedColor = getNamedColor(str);
        if (namedColor != null) {
            return namedColor.intValue();
        }
        return -1;
    }

    public static int get(int i, Float f) {
        if (f == null) {
            return i;
        }
        if (f.floatValue() > 1.0f) {
            f = Float.valueOf(1.0f);
        }
        return (i & ViewCompat.MEASURED_SIZE_MASK) | (((int) (((((-16777216) & i) >> 24) & 255) * f.floatValue())) << 24);
    }

    public static boolean isColorString(String str) {
        int length = str.length();
        return (str.indexOf("#") == 0 && (length == 7 || length == 9)) || (str.indexOf("rgb(") == 0 && str.charAt(length + (-1)) == ')') || ((str.indexOf("rgba(") == 0 && str.charAt(length - 1) == ')') || getNamedColor(str) != null);
    }

    private static int getColor(String str, int i) {
        Integer integer = FormatUtil.getInteger(str, i);
        if (integer != null) {
            return integer.intValue();
        }
        return 0;
    }

    private static Integer getNamedColor(String str) {
        return sColorMap.get(str.toLowerCase(Locale.US));
    }

    private ColorUtil() {
    }
}
