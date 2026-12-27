package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class TextDecoration {
    public static final int LINE_THROUGH = 4;
    public static final int NONE = 0;
    public static final int NO_LINE_THROUGH = 8;
    public static final int NO_OVERLINE = 32;
    public static final int NO_UNDERLINE = 2;
    public static final int OVERLINE = 16;
    public static final int UNDERLINE = 1;

    public static boolean hasLineThrough(int i) {
        return (i & 4) != 0 && (i & 8) == 0;
    }

    public static boolean hasOverline(int i) {
        return false;
    }

    public static boolean hasUnderline(int i) {
        return (i & 1) != 0 && (i & 2) == 0;
    }

    public static int get(String str) {
        if (str.equals("none")) {
            return 0;
        }
        if (str.equals("underline")) {
            return 1;
        }
        if (str.equals("noUnderline")) {
            return 2;
        }
        if (str.equals("lineThrough")) {
            return 4;
        }
        if (str.equals("noLineThrough")) {
            return 8;
        }
        if (str.equals("overline")) {
            return 16;
        }
        return str.equals("noOverline") ? 32 : 0;
    }

    public static int merge(Integer num, Integer num2) {
        int iIntValue = num != null ? num.intValue() : 0;
        if (num2 == null) {
            return iIntValue;
        }
        if ((num2.intValue() & 1) != 0) {
            iIntValue &= -3;
        }
        if ((num2.intValue() & 2) != 0) {
            iIntValue &= -2;
        }
        if ((num2.intValue() & 4) != 0) {
            iIntValue &= -9;
        }
        if ((num2.intValue() & 8) != 0) {
            iIntValue &= -5;
        }
        if ((num2.intValue() & 16) != 0) {
            iIntValue &= -33;
        }
        if ((num2.intValue() & 32) != 0) {
            iIntValue &= -17;
        }
        return iIntValue | num2.intValue();
    }

    private TextDecoration() {
    }
}
