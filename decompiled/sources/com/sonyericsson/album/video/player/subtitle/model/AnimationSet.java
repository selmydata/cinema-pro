package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class AnimationSet extends TimingItem {
    public Style style;

    public AnimationSet(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.style = null;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimingItem, com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("set", i);
        int i2 = i + 1;
        super.dump(i2);
        Style style = this.style;
        if (style != null) {
            style.dump(i2);
        }
    }
}
