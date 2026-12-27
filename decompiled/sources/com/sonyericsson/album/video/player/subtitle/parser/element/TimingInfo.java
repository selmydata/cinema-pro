package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.Timing;
import com.sonyericsson.album.video.player.subtitle.util.TimeExpression;

/* JADX INFO: loaded from: classes.dex */
public class TimingInfo {
    public TimeExpression begin = null;
    public TimeExpression dur = null;
    public TimeExpression end = null;

    /* JADX WARN: Code duplicated, block: B:30:0x003f  */
    public Timing get(int i, int i2, int i3) {
        int i4;
        TimeExpression timeExpression = this.begin;
        if (timeExpression != null) {
            i4 = timeExpression.isOffset ? this.begin.value + i : this.begin.value + i3;
            if (i >= i4) {
                i4 = i;
            }
            if (i2 < i4) {
                i4 = i2;
            }
        } else {
            i4 = i;
        }
        TimeExpression timeExpression2 = this.end;
        if (timeExpression2 != null) {
            boolean z = timeExpression2.isOffset;
            int i5 = this.end.value;
            int i6 = z ? i + i5 : i5 + i3;
            if (i6 < i2) {
                i2 = i6;
            }
            if (i2 < i4) {
                i2 = i4;
            }
        } else {
            TimeExpression timeExpression3 = this.dur;
            if (timeExpression3 != null) {
                int i7 = timeExpression3.value + i4;
                if (i7 < i2) {
                    i2 = i7;
                }
                if (i2 < i4) {
                    i2 = i4;
                }
            }
        }
        return new Timing(i4, i2);
    }
}
