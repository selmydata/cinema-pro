package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.AnimationSet;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextContents;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import com.sonyericsson.album.video.player.subtitle.model.Timing;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
class DivElement extends TimedTextContentsElement<TimedTextContents> {
    public DivElement(TimedTextContents timedTextContents, TimedTextRoot timedTextRoot, Timing timing, Integer num) {
        super(timedTextContents, timedTextRoot, timing, num);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
    public Element<?> onNewTag(XmlPullParser xmlPullParser, TimedTextContents timedTextContents, TimedTextRoot timedTextRoot) {
        if (xmlPullParser.getName().equals("div")) {
            Integer previousChildEndTime = getPreviousChildEndTime();
            TimedTextContents timedTextContents2 = new TimedTextContents(timedTextContents, TimedTextContents.Type.Div);
            timedTextContents.add(timedTextContents2);
            setLastTimingItem(timedTextContents2);
            return new DivElement(timedTextContents2, timedTextRoot, timedTextContents.getTiming(), previousChildEndTime);
        }
        if (xmlPullParser.getName().equals("p")) {
            Integer previousChildEndTime2 = getPreviousChildEndTime();
            TimedTextContents timedTextContents3 = new TimedTextContents(timedTextContents, TimedTextContents.Type.Paragraph);
            timedTextContents.add(timedTextContents3);
            setLastTimingItem(timedTextContents3);
            return new ParagraphElement(timedTextContents3, timedTextRoot, timedTextContents.getTiming(), previousChildEndTime2);
        }
        if (!xmlPullParser.getName().equals("set")) {
            return null;
        }
        Integer previousChildEndTime3 = getPreviousChildEndTime();
        AnimationSet animationSet = new AnimationSet(timedTextContents);
        timedTextContents.animations.add(animationSet);
        setLastTimingItem(animationSet);
        return new SetElement(animationSet, timedTextRoot, timedTextContents.getTiming(), previousChildEndTime3);
    }
}
