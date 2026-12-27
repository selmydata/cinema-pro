package com.sonyericsson.album.video.common;

import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CharsetLocaleMap {
    private static final String[] CHARSET_JPN;
    private static final String[] CHARSET_RUS;
    private static final String[] CHARSET_SWE;
    private static final String[] CHARSET_ZHO;
    public static final Map<String, String[]> LOCALE_MAP;

    private CharsetLocaleMap() {
    }

    static {
        HashMap map = new HashMap();
        LOCALE_MAP = map;
        String[] strArr = {"GBK", "Big5"};
        CHARSET_ZHO = strArr;
        String[] strArr2 = {"EUC-JP", "Shift_JIS"};
        CHARSET_JPN = strArr2;
        String[] strArr3 = {"KOI8-U", "KOI8-R"};
        CHARSET_RUS = strArr3;
        String[] strArr4 = {"ISO-8859-1"};
        CHARSET_SWE = strArr4;
        map.put("zho", strArr);
        map.put("jpn", strArr2);
        map.put("rus", strArr3);
        map.put("swe", strArr4);
    }
}
