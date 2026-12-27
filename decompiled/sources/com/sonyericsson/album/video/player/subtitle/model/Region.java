package com.sonyericsson.album.video.player.subtitle.model;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class Region extends TimingItem {
    public List<AnimationSet> animations;
    public Style style;
    public Ref<Style> styleRef;
    public TimeContainer timeContainer;

    public Region(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.timeContainer = null;
        this.styleRef = null;
        this.style = null;
        this.animations = new ArrayList();
    }

    public void mergeStyle(Style style, int i, boolean z) {
        Style style2;
        Ref<Style> ref = this.styleRef;
        if (ref != null && (style2 = (Style) ref.find(getRoot())) != null) {
            style2.merge(style, z);
        }
        Style style3 = this.style;
        if (style3 != null) {
            style3.merge(style, z);
        }
        for (AnimationSet animationSet : this.animations) {
            if (animationSet.getTiming().isInRange(i) && animationSet.style != null) {
                animationSet.style.merge(style, z);
            }
        }
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimingItem, com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("region", i);
        int i2 = i + 1;
        super.dump(i2);
        dump("timeContainer=" + this.timeContainer, i2);
        StringBuilder sb = new StringBuilder("style=");
        Ref<Style> ref = this.styleRef;
        dump(sb.append(ref != null ? ref.getId() : "null").toString(), i2);
        Style style = this.style;
        if (style != null) {
            style.dump(i2);
        }
        Iterator<AnimationSet> it = this.animations.iterator();
        while (it.hasNext()) {
            it.next().dump(i2);
        }
    }
}
