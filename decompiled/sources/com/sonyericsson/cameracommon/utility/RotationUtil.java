package com.sonyericsson.cameracommon.utility;

import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.util.capability.CameraStaticParameters;

/* JADX INFO: loaded from: classes.dex */
public class RotationUtil {
    public static final String TAG = "RotationUtil";

    public static float getAngle(int i) {
        return i == 1 ? -90.0f : 0.0f;
    }

    public static int getNormalizedRotation(int i) {
        int i2;
        if (CamLog.VERBOSE) {
            CamLog.m77d("ORIENTATION: sensor value " + i);
        }
        int i3 = i % 360;
        if (45 < i3 && i3 <= 135) {
            i2 = 90;
        } else if (135 > i3 || i3 > 225) {
            i2 = (225 > i3 || i3 > 315) ? 0 : 270;
        } else {
            i2 = 180;
        }
        if (CamLog.VERBOSE) {
            CamLog.m77d(TAG, "ORIENTATION: normalized value is " + i2);
        }
        return i2;
    }

    public static String orientationToString(int i) {
        if (i == 1) {
            return "PORTRAIT";
        }
        if (i == 2) {
            return "LANDSCAPE";
        }
        return CameraStaticParameters.SENSOR_NAME_UNKNOWN;
    }
}
