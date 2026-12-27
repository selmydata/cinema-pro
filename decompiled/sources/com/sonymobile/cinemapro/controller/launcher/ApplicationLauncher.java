package com.sonymobile.cinemapro.controller.launcher;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import com.sonyericsson.cameracommon.utility.CommonUtility;
import com.sonymobile.cinemapro.common.util.CamLog;

/* JADX INFO: loaded from: classes.dex */
public final class ApplicationLauncher {
    public static final String TAG = "ApplicationLauncher";
    public static final String WIND_NR_PANEL_OPEN = "com.sonyericsson.soundenhancement.extra.WIND_NR_PANEL_OPEN";

    private ApplicationLauncher() {
    }

    public static void launchAudioSettings(Activity activity) {
        Intent intent = new Intent("android.media.action.DISPLAY_AUDIO_EFFECT_CONTROL_PANEL");
        intent.putExtra(WIND_NR_PANEL_OPEN, true);
        intent.addCategory("android.intent.category.DEFAULT");
        if (CommonUtility.isActivityAvailable(activity.getApplicationContext(), intent)) {
            try {
                activity.startActivity(intent);
                if (CamLog.VERBOSE) {
                    CamLog.m77d(TAG, "launchAudioSettings: " + intent);
                }
            } catch (ActivityNotFoundException e) {
                CamLog.m78e("launchAudioSettings: failed.", e);
            }
        }
    }
}
