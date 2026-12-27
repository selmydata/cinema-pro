package com.sonyericsson.album.video.player.subtitle;

/* JADX INFO: loaded from: classes.dex */
public interface ISubtitleAdapter {
    void clear();

    SubtitleData.Type getDataType();

    SubtitleData getSubtitleData(int i);

    boolean isClosedCaptionSubtitle(int i);
}
