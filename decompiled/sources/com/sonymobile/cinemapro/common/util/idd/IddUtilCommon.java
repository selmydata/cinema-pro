package com.sonymobile.cinemapro.common.util.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.api.Idd;
import com.sonyericsson.idd.probe.android.camera.CinemaPro;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.storage.DialogType;

/* JADX INFO: loaded from: classes.dex */
public class IddUtilCommon {
    public static final int DIALOG_NUM_UNKNOWN = 9999;
    private static final String EMPTY_STRING = "";
    private static final String IDD_CLASS_NAME = "com.sonyericsson.idd.api.Idd";
    private static final boolean IDD_DUMP_ENABLE = true;
    private static final String IDD_METHOD_NAME = "addEvent";
    private static final String KEY_DLG_NUMBER = "dlg_number";
    private static final String KEY_LAUNCHEDBY = "launched_by";
    private static final String KEY_MODE = "mode";
    private static final String KEY_TYPE = "type";
    private static final String TYPE_DIALOG_CLOSED_EVENT = "DIALOG_CLOSED";
    private static final String VALUE_MODE = "CINEMA";
    private static boolean mEnableSendIdd = true;
    private static boolean mIsIddSupportAlreadyChecked = false;
    private static boolean mIsIddSupported = false;
    private static String mLaunchedBy = "";

    public enum ClosedBy {
        SWIPE,
        BACK_KEY
    }

    private IddUtilCommon() {
    }

    private static boolean checkIddSupported() {
        if (mIsIddSupportAlreadyChecked) {
            return mIsIddSupported;
        }
        mIsIddSupported = false;
        try {
            Class.forName(IDD_CLASS_NAME).getMethod(IDD_METHOD_NAME, Object.class);
            mIsIddSupported = true;
            if (CamLog.VERBOSE) {
                CamLog.m77d("Idd.addEvent is supported");
            }
        } catch (ClassNotFoundException | LinkageError | NoSuchMethodException unused) {
            if (CamLog.VERBOSE) {
                CamLog.m85w("Idd.addEvent is not supported");
            }
        }
        mIsIddSupportAlreadyChecked = true;
        return mIsIddSupported;
    }

    private static boolean canSendIdd() {
        return mEnableSendIdd && checkIddSupported();
    }

    public static void setLaunchedBy(String str) {
        mLaunchedBy = str;
    }

    public static void sendDialogClosedEvent(int i) {
        if (canSendIdd()) {
            if (CamLog.DEBUG) {
                CamLog.m77d("sendDialogClosedEvent(): dialogNum = " + i);
            }
            try {
                CinemaPro.CinemaProDialogClosed.Builder builderNewBuilder = CinemaPro.CinemaProDialogClosed.newBuilder();
                builderNewBuilder.setMode(VALUE_MODE);
                if (!mLaunchedBy.equals("")) {
                    builderNewBuilder.setLaunchedBy(getProbeLaunchBy(mLaunchedBy));
                }
                builderNewBuilder.setDlgNumber(i);
                CamLog.m77d("IDD:start");
                CamLog.m77d("IDD: type: DIALOG_CLOSED");
                CamLog.m77d("IDD: mode: CINEMA");
                CamLog.m77d("IDD: launched_by: " + mLaunchedBy);
                CamLog.m77d("IDD: dlg_number: " + i);
                CamLog.m77d("IDD:end");
                sendProbeData(builderNewBuilder.build());
            } catch (Throwable th) {
                if (CamLog.DEBUG) {
                    CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
                }
            }
        }
    }

    private static void sendProbeData(GeneratedMessageLite generatedMessageLite) {
        try {
            Idd.addEvent(generatedMessageLite);
        } catch (Throwable th) {
            if (CamLog.DEBUG) {
                CamLog.m85w("sendProbeData(): Could not send event: " + th.getMessage());
            }
        }
    }

    private static CinemaPro.CinemaProCommon.LaunchedBy getProbeLaunchBy(String str) {
        CamLog.m77d("IDD: getProbeLaunchBy launchBy = " + str);
        int iHashCode = str.hashCode();
        if (iHashCode == 2223327) {
            str.equals("HOME");
        } else if (iHashCode == 1147697492 && str.equals("CINEMA_ARCHIVE")) {
            return CinemaPro.CinemaProCommon.LaunchedBy.CINEMA_ARCHIVE;
        }
        return CinemaPro.CinemaProCommon.LaunchedBy.HOME;
    }

    /* JADX INFO: renamed from: com.sonymobile.cinemapro.common.util.idd.IddUtilCommon$1 */
    static /* synthetic */ class C10131 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$storage$DialogType */
        static final /* synthetic */ int[] f225xc2c47574;

        static {
            int[] iArr = new int[DialogType.values().length];
            f225xc2c47574 = iArr;
            try {
                iArr[DialogType.NOT_AVAILABLE_STORAGE_INTERNAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f225xc2c47574[DialogType.NOT_AVAILABLE_STORAGE_SD_CARD.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f225xc2c47574[DialogType.RECOMMEND_SD_CARD.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public static int getErrorDialogNumber(DialogType dialogType) {
        int i = C10131.f225xc2c47574[dialogType.ordinal()];
        if (i == 1) {
            return 30;
        }
        if (i != 2) {
            return i != 3 ? Integer.MAX_VALUE : 33;
        }
        return 32;
    }

    public static void setIddEnabled(boolean z) {
        mEnableSendIdd = z;
    }
}
