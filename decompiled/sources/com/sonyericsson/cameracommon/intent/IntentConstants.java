package com.sonyericsson.cameracommon.intent;

import android.content.ComponentName;

/* JADX INFO: loaded from: classes.dex */
public class IntentConstants {
    public static final ComponentName CAMERA_UI_COMPONENT_NAME = new ComponentName("com.sonymobile.cinemapro", "com.sonymobile.cinemapro.CinemaProActivity");
    public static final String EXTRA_PERMISSIONS_LIST = "permissions_list";
    public static final String EXTRA_PERMISSIONS_THEME_RES_ID = "permissions_theme_res_id";
    public static final String TAG = "IntentConstants";

    public static class BroadcastIntent {
        public static final String ACTION_CAMERA_FINISH = "com.sonymobile.cinemapro.intent.action.FINISH";
        public static final String ACTION_CAMERA_FINISH_CAMERAACTIVITY = "com.sonymobile.cinemapro.intent.action.FINISH_CAMERAACTIVITY";
        public static final String ACTION_CAMERA_LAUNCH = "com.sonymobile.cinemapro.intent.action.LAUNCH";
        public static final String ACTION_CAMERA_NEW_PICT = "com.android.camera.NEW_PICTURE";
        public static final String ACTION_MUSICSERVICE_COMMAND = "com.android.music.musicservicecommand";
        public static final String MUSICSERVICE_COMMAND = "command";
        public static final String MUSICSERVICE_COMMAND_PAUSE = "pause";
    }
}
