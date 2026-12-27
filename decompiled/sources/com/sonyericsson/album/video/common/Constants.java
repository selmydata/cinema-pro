package com.sonyericsson.album.video.common;

/* JADX INFO: loaded from: classes.dex */
public final class Constants {
    public static final int ASPECT_RATIO_CHECK_CLEARANCE_FACTOR = 10;
    public static final String ASSETS_FONT_DIR = "fonts/";
    public static final String CAPABILITY_PREFS = "capability_prefs";
    public static final String CHARSET_UTF8 = "UTF-8";
    public static final int DEFAULT_CONTROLLERS_DELAY = 3000;
    public static final float DEFAULT_SCALE_RATE = 1.0f;
    public static final long DEFAULT_TIMEOUT = 30000;
    public static final String EXTENSION_SRT = ".srt";
    public static final String HTTPS_SCHEME = "https";
    public static final String HTTP_SCHEME = "http";
    public static final int INDEX_OF_STREAM_OFF = -1;
    public static final String INTENT = "intent";
    public static final String IS_ENABLED_SUBTITLE_CUSTOM_VALUES_PREFS = "is_enabled_subtitle_custom_values_prefs";
    public static final String IS_OPEN_PLAYER_CONTROLLER_EXPAND_PREFS = "is_open_player_controller_expand_prefs";
    public static final String KEY_SUBTITLE_BG_COLOR = "subtitle_bg_color";
    public static final String KEY_SUBTITLE_BG_OPACITY = "subtitle_bg_opacity";
    public static final String KEY_SUBTITLE_EDGE_COLOR = "subtitle_edge_color";
    public static final String KEY_SUBTITLE_EDGE_TYPE = "subtitle_edge_type";
    public static final String KEY_SUBTITLE_FG_COLOR = "subtitle_fg_color";
    public static final String KEY_SUBTITLE_FG_OPACITY = "subtitle_fg_opacity";
    public static final String KEY_SUBTITLE_FONT = "subtitle_font";
    public static final String KEY_SUBTITLE_PENSIZE = "subtitle_pensize";
    public static final int NOT_VALID = -1;
    public static final float NOT_VALID_FLOAT = -1.0f;
    public static final long NOT_VALID_LONG = -1;
    public static final int NO_DELAY = 0;
    public static final String NULL_STRING = "";
    public static final int ONE_HOUR_IN_SEC = 3600;
    public static final int ONE_MINUTE = 60000;
    public static final int ONE_MIN_IN_SEC = 60;
    public static final int ONE_SEC_IN_MILLS = 1000;
    public static final String PLAYLIST_SEED = "playlist_seed";
    public static final String PLAY_MODE_PREFS = "play_mode_prefs";
    public static final String PREFS_KEY = "VIDEO_USER_PREFERENCES";
    public static final int PROGRESS_REFRESH_INTERVAL = 16;
    public static final int PROGRESS_REFRESH_INTERVAL_WHEN_HIDE = 3000;
    public static final int PROGRESS_REFRESH_INTERVAL_WHEN_SUBTITLE_RENDERING = 100;
    public static final String RTSP_SCHEME = "rtsp";
    public static final String STR_OFF_SETTING = "OFF";
    public static final int UNUSED = 0;
    public static final String[] EMPTY_STRING_ARRAY = new String[0];
    public static final int[] EMPTY_INT_ARRAY = new int[0];

    private Constants() {
    }

    public static final class Intent {
        private static final String ACTION_BASE = "com.sonyericsson.album.video.action";
        public static final String ACTION_FINISH_PLAYER = "com.sonyericsson.album.video.action.FINISH_PLAYER";
        public static final String ACTION_SHOW_TOAST = "com.sonyericsson.album.video.action.SHOW_TOAST";
        public static final String ACTION_SOUND_SETTINGS = "com.sonyericsson.album.video.action.SOUND_SETTINGS";
        public static final String ACTION_VIEW = "com.sonyericsson.album.video.action.VIEW";
        public static final String KEY_AUDIO_SESSION_ID = "key_audio_session_id";
        public static final String KEY_AUTO_START = "key_auto_start";
        public static final String KEY_CHECK_REMOTE_PLAYBACK = "key_check_remote_playback";
        public static final String KEY_EXTRA_ACCEPT_CTA_PRIVACY_POLICY = "accept_cta_privacy_policy";
        public static final String KEY_SCREEN_ORIENTATION_SENSOR = "screen_orientation_sensor";
        public static final String KEY_SHOW_TOAST_DURATION = "show_toast_duration";
        public static final String KEY_SHOW_TOAST_STRING_ID = "show_toast_string_id";
        public static final String KEY_TITLE = "android.intent.extra.TITLE";
        public static final String KEY_TITLE_OLD = "title";
        public static final String KEY_VIEW_MODE = "view_mode";
        public static final String VIEW_MODE_CINEMA_REVIEW = "cinema_review";
        public static final String VIEW_MODE_CINEMA_VIEW = "cinema_view";

        private Intent() {
        }
    }
}
