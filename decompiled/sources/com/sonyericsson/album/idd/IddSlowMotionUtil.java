package com.sonyericsson.album.idd;

import android.text.TextUtils;
import com.sonymobile.cinemapro.common.util.Constants;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public class IddSlowMotionUtil {
    public static final String LEGACY_HIGH_FRAME_RATE = "120F";
    private static final String SLOW_MOTION_PATTERN_PREFIX = ".*\\/MOV_";
    private static final String SLOW_MOTION_PATTERN_SUFFIX = "_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$";
    public static final String TIMESHIFT_FRAME_RATE = "P120F";

    /* JADX INFO: renamed from: SM */
    private static final Pattern f93SM = Pattern.compile(".*\\/MOV_SM_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$");
    private static final Pattern HFR = Pattern.compile(".*\\/MOV_HFR_P?[0-9]*F_\\d{14}\\.([mM][pP]4)$");

    public static boolean isSlowMotion(String str) {
        return f93SM.matcher(str).matches();
    }

    public static boolean isHighFrameRate(String str) {
        return HFR.matcher(str).matches();
    }

    public static String getCaptureRateType(String str) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        if (!isHighFrameRate(str) && !isSlowMotion(str)) {
            return null;
        }
        String[] strArrSplit = str.split(Constants.CINEMA_FILENAME_SEPARATOR, 0);
        if (strArrSplit.length > 3) {
            return strArrSplit[strArrSplit.length - 2];
        }
        return null;
    }
}
