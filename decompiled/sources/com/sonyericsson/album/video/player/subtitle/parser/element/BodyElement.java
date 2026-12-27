package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.AnimationSet;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextContents;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
class BodyElement extends TimedTextContentsElement<TimedTextContents> {
    public BodyElement(TimedTextContents timedTextContents, TimedTextRoot timedTextRoot) {
        super(timedTextContents, timedTextRoot, null, null);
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
        if (!xmlPullParser.getName().equals("set")) {
            return null;
        }
        Integer previousChildEndTime2 = getPreviousChildEndTime();
        AnimationSet animationSet = new AnimationSet(timedTextContents);
        timedTextContents.animations.add(animationSet);
        setLastTimingItem(animationSet);
        return new SetElement(animationSet, timedTextRoot, timedTextContents.getTiming(), previousChildEndTime2);
    }
}
