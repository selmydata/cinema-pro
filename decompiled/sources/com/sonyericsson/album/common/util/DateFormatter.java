package com.sonyericsson.album.common.util;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Paint;
import android.text.TextUtils;
import android.text.format.DateUtils;
import com.sonyericsson.album.common.logging.Log;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.MissingResourceException;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public class DateFormatter {
    private static final String MONTH_FORMAT = "LLLL";
    private static final String MONTH_YEAR_FORMAT = "LLLL yyyy";
    private static final String TAG = "DateFormatter";
    private static final String YEAR_FORMAT = "yyyy";
    private static Map<Locale, Integer> sMonthLengthMap = new HashMap();
    private final DateFormat mDateFormat;
    private final DateFormat mLocalDateFormat;
    private final DateFormat mLocalTimeFormat;
    private SimpleDateFormat mMonthFormat;
    private SimpleDateFormat mMonthYearFormat;
    private final DateFormat mTimeFormat;
    private SimpleDateFormat mYearFormat;

    public DateFormatter(Context context, Locale locale) {
        String iSO3Language;
        this.mDateFormat = DateFormat.getDateInstance(1, locale);
        this.mTimeFormat = android.text.format.DateFormat.getTimeFormat(context);
        DateFormat dateInstance = DateFormat.getDateInstance(1);
        this.mLocalDateFormat = dateInstance;
        dateInstance.setTimeZone(TimeZone.getTimeZone("UTC"));
        DateFormat timeFormat = android.text.format.DateFormat.getTimeFormat(context);
        this.mLocalTimeFormat = timeFormat;
        timeFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
        this.mMonthFormat = new SimpleDateFormat(MONTH_FORMAT, Locale.getDefault());
        this.mYearFormat = new SimpleDateFormat(YEAR_FORMAT, Locale.getDefault());
        this.mMonthYearFormat = null;
        try {
            iSO3Language = locale.getISO3Language();
        } catch (MissingResourceException e) {
            Log.m57w(TAG, "Cannot get ISO3 language for locale: " + locale, e);
            iSO3Language = "";
        }
        if (TextUtils.isEmpty(iSO3Language) || !(iSO3Language.equals(Locale.CHINESE.getISO3Language()) || iSO3Language.equals(Locale.JAPANESE.getISO3Language()) || iSO3Language.equals(Locale.KOREAN.getISO3Language()))) {
            this.mMonthYearFormat = new SimpleDateFormat(MONTH_YEAR_FORMAT, Locale.getDefault());
        }
    }

    public DateFormatter(Context context) {
        this(context, Locale.getDefault());
    }

    public String getDateTime(long j) {
        return this.mDateFormat.format(Long.valueOf(j)) + " " + this.mTimeFormat.format(Long.valueOf(j));
    }

    public String getDateTimeWithoutTimezone(long j) {
        return this.mLocalDateFormat.format(Long.valueOf(j)) + " " + this.mLocalTimeFormat.format(Long.valueOf(j));
    }

    public String getDate(String str) {
        return this.mDateFormat.format(Long.valueOf(Long.parseLong(str)));
    }

    public String getDate(long j) {
        return this.mDateFormat.format(Long.valueOf(j));
    }

    public String getLocalizedMonthYear(Context context, long j) {
        SimpleDateFormat simpleDateFormat = this.mMonthYearFormat;
        if (simpleDateFormat != null) {
            return simpleDateFormat.format(Long.valueOf(j));
        }
        return DateUtils.formatDateTime(context, j, 36);
    }

    public String getLocalizedMonth(long j) {
        return this.mMonthFormat.format(Long.valueOf(j));
    }

    public int getLongestMonthPixels(Context context, int i) {
        Resources resources = context.getResources();
        Locale locale = resources.getConfiguration().locale;
        if (sMonthLengthMap.containsKey(locale)) {
            return sMonthLengthMap.get(locale).intValue();
        }
        Map<String, Integer> displayNames = Calendar.getInstance(locale).getDisplayNames(2, 2, locale);
        if (displayNames == null) {
            return 0;
        }
        int dimensionPixelSize = resources.getDimensionPixelSize(i);
        Paint paint = new Paint();
        paint.setTextSize(dimensionPixelSize);
        Iterator<Map.Entry<String, Integer>> it = displayNames.entrySet().iterator();
        float f = 0.0f;
        while (it.hasNext()) {
            float fMeasureText = paint.measureText(it.next().getKey());
            if (fMeasureText > f) {
                f = fMeasureText;
            }
        }
        int i2 = (int) f;
        sMonthLengthMap.put(locale, Integer.valueOf(i2));
        return i2;
    }

    public String getLocalizedYear(long j) {
        return this.mYearFormat.format(Long.valueOf(j));
    }

    public String formatTime(long j) {
        return this.mTimeFormat.format(Long.valueOf(j));
    }

    public String getLongDateFormatFromPattern(String str, String str2) {
        try {
            return this.mDateFormat.format(new SimpleDateFormat(str).parse(str2));
        } catch (ParseException unused) {
            throw new IllegalArgumentException("Invalidate date");
        }
    }
}
