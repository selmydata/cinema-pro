package com.sonyericsson.album.video.player.subtitle.model;

import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: renamed from: com.sonyericsson.album.video.player.subtitle.model.Br */
/* JADX INFO: loaded from: classes.dex */
public class C0795Br extends TimedTextContent {
    public List<AnimationSet> animations;
    public Style style;
    public Ref<Style> styleRef;

    public C0795Br(TimedTextItem timedTextItem) {
        super(timedTextItem);
        this.styleRef = null;
        this.style = null;
        this.animations = new ArrayList();
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected boolean accept(Visitor visitor) {
        return visitor.visit(this);
    }

    public void mergeStyle(Style style, int i, boolean z) {
        Style linkedStyle = getLinkedStyle();
        if (linkedStyle != null) {
            linkedStyle.merge(style, z);
        }
        Style style2 = this.style;
        if (style2 != null) {
            style2.merge(style, z);
        }
        for (AnimationSet animationSet : this.animations) {
            if (animationSet.getTiming().isInRange(i) && animationSet.style != null) {
                animationSet.style.merge(style, z);
            }
        }
    }

    protected Style getLinkedStyle() {
        Ref<Style> ref = this.styleRef;
        if (ref != null) {
            return (Style) ref.find(getRoot());
        }
        return null;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.TimingItem, com.sonyericsson.album.video.player.subtitle.model.TimedTextItem
    protected void dump(int i) {
        dump("br", i);
        int i2 = i + 1;
        super.dump(i2);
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
