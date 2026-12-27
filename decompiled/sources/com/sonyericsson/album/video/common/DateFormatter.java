package com.sonyericsson.album.video.common;

import android.content.Context;
import android.text.TextUtils;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public class DateFormatter {
    private static final String STRING_DATE_DEFAULT_VALUE = "--/--/--";
    private static final String STRING_SPACE = " ";
    private static final String STRING_TIME_DEFAULT_VALUE = "--:--";

    public static String formatDateAndTime(Context context, Date date) {
        return formatDateAndTime(context, date, null);
    }

    public static String formatDateAndTime(Context context, Date date, String str) {
        return formatDateAndTime(context, date, null, str);
    }

    private static String formatDateAndTime(Context context, Date date, String str, String str2) {
        if (context != null && date != null) {
            String date2 = formatDate(context, date, str, str2);
            String time = formatTime(context, date, str2);
            if (!STRING_DATE_DEFAULT_VALUE.equals(date2) && !STRING_TIME_DEFAULT_VALUE.equals(time)) {
                return date2 + STRING_SPACE + time;
            }
        }
        return STRING_DATE_DEFAULT_VALUE;
    }

    private static String formatDate(Context context, Date date, String str, String str2) {
        DateFormat simpleDateFormat;
        if (TextUtils.isEmpty(str)) {
            simpleDateFormat = android.text.format.DateFormat.getDateFormat(context);
        } else {
            simpleDateFormat = new SimpleDateFormat(str, Locale.getDefault());
        }
        SimpleDateFormat simpleDateFormat2 = new SimpleDateFormat("'('E')'", Locale.getDefault());
        if (!TextUtils.isEmpty(str2)) {
            TimeZone timeZone = TimeZone.getTimeZone(str2);
            simpleDateFormat.setTimeZone(timeZone);
            simpleDateFormat2.setTimeZone(timeZone);
        }
        if (simpleDateFormat != null && date != null) {
            return simpleDateFormat.format(date) + STRING_SPACE + simpleDateFormat2.format(date);
        }
        return STRING_DATE_DEFAULT_VALUE;
    }

    public static String formatTime(Context context, Date date, String str) {
        DateFormat timeFormat = android.text.format.DateFormat.getTimeFormat(context);
        if (timeFormat == null || date == null) {
            return STRING_TIME_DEFAULT_VALUE;
        }
        if (!TextUtils.isEmpty(str)) {
            timeFormat.setTimeZone(TimeZone.getTimeZone(str));
        }
        return timeFormat.format(date);
    }
}
