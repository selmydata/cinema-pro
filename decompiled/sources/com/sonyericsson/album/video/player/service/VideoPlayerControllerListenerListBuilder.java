package com.sonyericsson.album.video.player.service;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class VideoPlayerControllerListenerListBuilder {
    private static VideoPlayerControllerListener mListenerForTest;
    private List<VideoPlayerControllerListener> mListeners = new ArrayList();

    public VideoPlayerControllerListenerListBuilder add(VideoPlayerControllerListener videoPlayerControllerListener) {
        this.mListeners.add(videoPlayerControllerListener);
        return this;
    }

    public List<VideoPlayerControllerListener> build() {
        VideoPlayerControllerListener videoPlayerControllerListener = mListenerForTest;
        if (videoPlayerControllerListener != null) {
            this.mListeners.add(videoPlayerControllerListener);
        }
        List<VideoPlayerControllerListener> list = this.mListeners;
        this.mListeners = null;
        return list;
    }

    public static void setListenerForTest(VideoPlayerControllerListener videoPlayerControllerListener) {
        mListenerForTest = videoPlayerControllerListener;
    }
}
