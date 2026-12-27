package com.sonyericsson.album.idd;

import android.text.TextUtils;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class IddUtil {
    private static final String DATE_FORMAT = "yyyy-MM-dd'T'HH:mm:ss.SSSZZZZZ";
    public static final boolean IDD_DUMP_ENABLE = false;

    public static Integer formatIntegerData(int i) {
        if (i > 0) {
            return Integer.valueOf(i);
        }
        return null;
    }

    public static String formatStringData(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        return str;
    }

    public static String formatTimeData(long j) {
        SimpleDateFormat simpleDateFormat = new SimpleDateFormat(DATE_FORMAT);
        Calendar calendar = Calendar.getInstance(Locale.getDefault());
        calendar.setTimeInMillis(j);
        return simpleDateFormat.format(calendar.getTime());
    }

    public static String formatRationalAsFraction(float f) {
        return "1/" + Math.round(1.0f / f);
    }
}
