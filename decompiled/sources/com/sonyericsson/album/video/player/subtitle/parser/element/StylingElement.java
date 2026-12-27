package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.Style;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextHead;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
class StylingElement extends Element<TimedTextHead> {
    public StylingElement(TimedTextHead timedTextHead, TimedTextRoot timedTextRoot) {
        super(timedTextHead, timedTextRoot);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
    public Element<?> onNewTag(XmlPullParser xmlPullParser, TimedTextHead timedTextHead, TimedTextRoot timedTextRoot) {
        if (!xmlPullParser.getName().equals("style")) {
            return null;
        }
        Style style = new Style(timedTextHead);
        timedTextHead.add(style);
        return new StyleElement(style, timedTextRoot);
    }
}
