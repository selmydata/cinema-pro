package com.sonyericsson.album.video.player.service;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class VideoPlayerServiceListenerHolder {
    private List<VideoPlayerServiceListener> mListeners = new ArrayList();

    VideoPlayerServiceListenerHolder() {
    }

    synchronized void add(VideoPlayerServiceListener videoPlayerServiceListener) {
        if (!this.mListeners.contains(videoPlayerServiceListener)) {
            this.mListeners.add(videoPlayerServiceListener);
        }
    }

    synchronized void remove(VideoPlayerServiceListener videoPlayerServiceListener) {
        if (this.mListeners.contains(videoPlayerServiceListener)) {
            this.mListeners.remove(videoPlayerServiceListener);
        }
    }

    List<VideoPlayerServiceListener> getAll() {
        ArrayList arrayList = new ArrayList();
        synchronized (this) {
            arrayList.addAll(this.mListeners);
        }
        return arrayList;
    }

    synchronized void clear() {
        this.mListeners.clear();
    }

    synchronized boolean isEmpty() {
        return this.mListeners.isEmpty();
    }
}
