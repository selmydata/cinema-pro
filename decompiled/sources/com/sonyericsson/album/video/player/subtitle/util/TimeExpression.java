package com.sonyericsson.album.video.player.subtitle.util;

/* JADX INFO: loaded from: classes.dex */
public class TimeExpression {
    public final boolean isOffset;
    public int value;

    public TimeExpression(int i, boolean z) {
        this.value = i;
        this.isOffset = z;
    }

    public String toString() {
        return this.value + " (offset=" + this.isOffset + ")";
    }
}
