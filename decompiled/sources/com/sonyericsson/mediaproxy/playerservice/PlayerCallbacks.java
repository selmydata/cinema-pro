package com.sonyericsson.mediaproxy.playerservice;

/* JADX INFO: loaded from: classes.dex */
public class PlayerCallbacks {
    public static final String ACTION_PLAYBACK_INFO = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.ACTION_PLAYBACK_INFO";
    public static final String ACTION_PLAYER_STATE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.ACTION_PLAYER_STATE";
    public static final int BUFFERING_STARTED = -101;
    public static final int BUFFERING_STOPPED = -102;
    public static final int ERROR_FATAL = 1;
    public static final int ERROR_UNSUPPORTED = 0;
    public static final String EXTRA_BUFFERING_PROGRESS = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_BUFFERING_PROGRESS";
    public static final String EXTRA_ERROR_CODE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_ERROR_CODE";
    public static final String EXTRA_ERROR_MESSAGE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_ERROR_MESSAGE";
    public static final String EXTRA_ERROR_PLAYING = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_ERROR_PLAYING";
    public static final String EXTRA_ERROR_TITLE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_ERROR_TITLE";
    public static final String EXTRA_PAUSED_REASON = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_PAUSED_REASON";
    public static final String EXTRA_PLAYBACK_POSITION_CHANGED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_PLAYBACK_POSITION_CHANGED";
    public static final String EXTRA_PLAYER_ID = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_PLAYER_ID";
    public static final String EXTRA_PLAYLIST_POSITION = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_PLAYLIST_POSITION";
    public static final String EXTRA_STATE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_STATE";
    public static final String EXTRA_TRACK_COMPLETED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_TRACK_COMPLETED";
    public static final String EXTRA_TRACK_URI = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.EXTRA_TRACK_URI";
    public static final int PAUSED_REASON_GENERIC = 0;
    public static final int PAUSED_REASON_PHONE_CALL = 1;
    public static final String STATE_BUFFERING = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_BUFFERING";
    public static final String STATE_ERROR = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_ERROR";
    public static final String STATE_IDLE = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_IDLE";
    public static final String STATE_OPENED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_OPENED";
    public static final String STATE_PAUSED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_PAUSED";
    public static final String STATE_PLAYING = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_PLAYING";
    public static final String STATE_RELEASED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_RELEASED";
    public static final String STATE_SKIPPED = "com.sonyericsson.mediaproxy.playerservice.playercallbacks.STATE_SKIPPED";

    private PlayerCallbacks() {
    }
}
