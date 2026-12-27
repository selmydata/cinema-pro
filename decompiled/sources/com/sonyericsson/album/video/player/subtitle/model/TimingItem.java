package com.sonyericsson.album.video.player.subtitle.model;

/* JADX INFO: loaded from: classes.dex */
public class TimingItem extends TimedTextItem {
    private Timing mTiming;

    public TimingItem(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.mTiming = null;
    }

    public void setTiming(Timing timing) {
        this.mTiming = timing;
    }

    public Timing getTiming() {
        return this.mTiming;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        super.dump(i);
        dump("timing=" + this.mTiming, i);
    }
}
