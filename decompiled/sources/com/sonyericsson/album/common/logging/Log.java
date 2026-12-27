package com.sonyericsson.album.common.logging;

import android.os.SystemClock;
import com.sonymobile.cinemapro.common.util.storage.StorageUtil;
import com.sonymobile.cinemapro.configuration.parameters.UserSettingValueHolder;

/* JADX INFO: loaded from: classes.dex */
public final class Log {
    private static final int LOGGER_CALLER_INFO_STACK_INDEX = 6;

    private enum Lvl {
        d,
        i,
        w,
        e
    }

    private Log() {
    }

    /* JADX INFO: renamed from: d */
    public static void m40d(String str, LogCategory logCategory, String str2, long j) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2 + ", took " + ((SystemClock.uptimeMillis() - j) / 1000.0f) + " secs.", null, 6);
    }

    /* JADX INFO: renamed from: d */
    public static void m41d(String str, LogCategory logCategory, String str2, long j, int i) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2 + ", took " + ((SystemClock.uptimeMillis() - j) / 1000.0f) + " secs.", null, i);
    }

    /* JADX INFO: renamed from: d */
    public static void m42d(String str, LogCategory logCategory, String str2, Throwable th) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2, th, 6);
    }

    /* JADX INFO: renamed from: d */
    public static void m43d(String str, LogCategory logCategory, String str2, Throwable th, int i) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2, th, i);
    }

    /* JADX INFO: renamed from: d */
    public static void m38d(String str, LogCategory logCategory, String str2) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2, null, 6);
    }

    /* JADX INFO: renamed from: d */
    public static void m39d(String str, LogCategory logCategory, String str2, int i) {
        log(Lvl.d, str, logCategory.toString() + UserSettingValueHolder.DELIMITER + str2, null, i);
    }

    /* JADX INFO: renamed from: d */
    public static void m44d(String str, String str2) {
        log(Lvl.d, str, str2, null, 6);
    }

    /* JADX INFO: renamed from: d */
    public static void m45d(String str, String str2, int i) {
        log(Lvl.d, str, str2, null, i);
    }

    /* JADX INFO: renamed from: d */
    public static void m46d(String str, String str2, Throwable th) {
        log(Lvl.d, str, str2, th, 6);
    }

    /* JADX INFO: renamed from: d */
    public static void m47d(String str, String str2, Throwable th, int i) {
        log(Lvl.d, str, str2, th, i);
    }

    /* JADX INFO: renamed from: e */
    public static void m48e(String str, String str2) {
        log(Lvl.e, str, str2, null, 6);
    }

    /* JADX INFO: renamed from: e */
    public static void m49e(String str, String str2, int i) {
        log(Lvl.e, str, str2, null, i);
    }

    /* JADX INFO: renamed from: e */
    public static void m50e(String str, String str2, Throwable th) {
        log(Lvl.e, str, str2, th, 6);
    }

    /* JADX INFO: renamed from: e */
    public static void m51e(String str, String str2, Throwable th, int i) {
        log(Lvl.e, str, str2, th, i);
    }

    /* JADX INFO: renamed from: i */
    public static void m52i(String str, String str2, int i) {
        log(Lvl.i, str, str2, null, i);
    }

    /* JADX INFO: renamed from: i */
    public static void m53i(String str, String str2, Throwable th) {
        log(Lvl.i, str, str2, th, 6);
    }

    /* JADX INFO: renamed from: i */
    public static void m54i(String str, String str2, Throwable th, int i) {
        log(Lvl.i, str, str2, th, i);
    }

    /* JADX INFO: renamed from: w */
    public static void m55w(String str, String str2) {
        log(Lvl.w, str, str2, null, 6);
    }

    /* JADX INFO: renamed from: w */
    public static void m56w(String str, String str2, int i) {
        log(Lvl.w, str, str2, null, i);
    }

    /* JADX INFO: renamed from: w */
    public static void m57w(String str, String str2, Throwable th) {
        log(Lvl.w, str, str2, th, 6);
    }

    /* JADX INFO: renamed from: w */
    public static void m58w(String str, String str2, Throwable th, int i) {
        log(Lvl.w, str, str2, th, i);
    }

    public static long getUptimeMillis() {
        return SystemClock.uptimeMillis();
    }

    private static String getClassAndLine(int i) {
        StackTraceElement currentStackElementAt = getCurrentStackElementAt(i);
        if (currentStackElementAt != null) {
            return "[" + currentStackElementAt.getFileName() + StorageUtil.COLON_CHAR + currentStackElementAt.getLineNumber() + "] ";
        }
        return "";
    }

    private static StackTraceElement getCurrentStackElementAt(int i) {
        if (Thread.currentThread().getStackTrace().length > i) {
            return Thread.currentThread().getStackTrace()[i];
        }
        return null;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.common.logging.Log$1 */
    static /* synthetic */ class C06691 {
        static final /* synthetic */ int[] $SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl;

        static {
            int[] iArr = new int[Lvl.values().length];
            $SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl = iArr;
            try {
                iArr[Lvl.d.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl[Lvl.i.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl[Lvl.w.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl[Lvl.e.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private static void log(Lvl lvl, String str, String str2, Throwable th, int i) {
        String str3 = getClassAndLine(i) + str2;
        int i2 = C06691.$SwitchMap$com$sonyericsson$album$common$logging$Log$Lvl[lvl.ordinal()];
        if (i2 == 1) {
            if (th == null) {
                android.util.Log.d(str, str3);
                return;
            } else {
                android.util.Log.d(str, str3, th);
                return;
            }
        }
        if (i2 == 2) {
            if (th == null) {
                android.util.Log.i(str, str3);
                return;
            } else {
                android.util.Log.i(str, str3, th);
                return;
            }
        }
        if (i2 == 3) {
            if (th == null) {
                android.util.Log.w(str, str3);
                return;
            } else {
                android.util.Log.w(str, str3, th);
                return;
            }
        }
        if (i2 != 4) {
            throw new IllegalArgumentException("Unknown log level: " + lvl);
        }
        if (th == null) {
            android.util.Log.e(str, str3);
        } else {
            android.util.Log.e(str, str3, th);
        }
    }
}
