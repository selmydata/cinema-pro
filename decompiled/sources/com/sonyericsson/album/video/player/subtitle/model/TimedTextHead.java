package com.sonyericsson.album.video.player.subtitle.model;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class TimedTextHead extends TimedTextItem {
    private final List<Region> mRegions;
    private final List<Style> mStyles;

    public TimedTextHead(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.mStyles = new ArrayList();
        this.mRegions = new ArrayList();
    }

    public List<Style> getStyles() {
        return this.mStyles;
    }

    public List<Region> getRegions() {
        return this.mRegions;
    }

    public void add(Style style) {
        this.mStyles.add(style);
    }

    public void add(Region region) {
        this.mRegions.add(region);
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    TimedTextItem find(String str) {
        TimedTextItem timedTextItemFind = super.find(str);
        if (timedTextItemFind != null) {
            return timedTextItemFind;
        }
        TimedTextItem timedTextItemFind2 = find(this.mStyles, str);
        return timedTextItemFind2 == null ? find(this.mRegions, str) : timedTextItemFind2;
    }

    private <T extends TimedTextItem> TimedTextItem find(List<T> list, String str) {
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            TimedTextItem timedTextItemFind = it.next().find(str);
            if (timedTextItemFind != null) {
                return timedTextItemFind;
            }
        }
        return null;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("container(head)", i);
        int i2 = i + 1;
        super.dump(i2);
        Iterator<Style> it = this.mStyles.iterator();
        while (it.hasNext()) {
            it.next().dump(i2);
        }
        Iterator<Region> it2 = this.mRegions.iterator();
        while (it2.hasNext()) {
            it2.next().dump(i2);
        }
    }
}
