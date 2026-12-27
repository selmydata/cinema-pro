package com.sonyericsson.album.video.player;

/* JADX INFO: loaded from: classes.dex */
public interface IPlayerControllerViewListener {

    public enum Event {
        EVENT_START_SEEK,
        EVENT_STOP_SEEK,
        EVENT_START_WIND,
        EVENT_STOP_WIND,
        EVENT_SHOW_CONTROLLER,
        EVENT_SHOW_PLAY_MODE,
        EVENT_KEEP_SHOWING_CONTROLLER,
        EVENT_MANUAL_ROTATE
    }

    void onEvent(Event event, int i, boolean z);

    void onTogglePlayPause(boolean z);
}
