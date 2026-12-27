package com.sonyericsson.album.video.player.subtitle.model;

import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class NextChangedTimingFinder extends DefaultVisitor {
    private int mPosition = 0;
    private int mNextChangedTiming = -1;

    public int find(TimedTextContent timedTextContent, int i) {
        this.mPosition = i;
        Timing timing = timedTextContent.getTiming();
        if (i < timing.begin) {
            return timing.begin;
        }
        if (i >= timing.end) {
            return -1;
        }
        this.mNextChangedTiming = -1;
        timedTextContent.acceptAscendant(this, true);
        int i2 = this.mNextChangedTiming;
        return i2 == -1 ? timing.end : i2;
    }

    public int find(Region region, int i) {
        this.mPosition = i;
        Timing timing = region.getTiming();
        if (i < timing.begin) {
            return timing.begin;
        }
        if (i >= timing.end) {
            return -1;
        }
        this.mNextChangedTiming = -1;
        find(region.animations);
        int i2 = this.mNextChangedTiming;
        return i2 == -1 ? timing.end : i2;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.DefaultVisitor, com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(TimedTextContents timedTextContents) {
        Region linkedRegion = timedTextContents.getLinkedRegion();
        if (linkedRegion != null) {
            find(linkedRegion.animations);
        }
        find(timedTextContents.animations);
        return false;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.model.DefaultVisitor, com.sonyericsson.album.video.player.subtitle.model.Visitor
    public boolean visit(C0795Br c0795Br) {
        find(c0795Br.animations);
        return false;
    }

    private void find(List<AnimationSet> list) {
        Iterator<AnimationSet> it = list.iterator();
        while (it.hasNext()) {
            Timing timing = it.next().getTiming();
            if (this.mPosition < timing.begin) {
                updateNextChangedTiming(timing.begin);
            } else if (this.mPosition < timing.end) {
                updateNextChangedTiming(timing.end);
            }
        }
    }

    private void updateNextChangedTiming(int i) {
        int i2 = this.mNextChangedTiming;
        if (i2 == -1 || i < i2) {
            this.mNextChangedTiming = i;
        }
    }
}
