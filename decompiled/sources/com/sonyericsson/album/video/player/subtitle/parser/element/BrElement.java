package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.AnimationSet;
import com.sonyericsson.album.video.player.subtitle.model.C0795Br;
import com.sonyericsson.album.video.player.subtitle.model.Ref;
import com.sonyericsson.album.video.player.subtitle.model.Style;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
class BrElement extends Element<C0795Br> {
    public BrElement(C0795Br c0795Br, TimedTextRoot timedTextRoot) {
        super(c0795Br, timedTextRoot);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
    public Element<?> onNewTag(XmlPullParser xmlPullParser, C0795Br c0795Br, TimedTextRoot timedTextRoot) {
        if (!xmlPullParser.getName().equals("set")) {
            return null;
        }
        AnimationSet animationSet = new AnimationSet(c0795Br);
        c0795Br.animations.add(animationSet);
        return new SetElement(animationSet, timedTextRoot, c0795Br.getTiming(), null);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
    public final void onEnterTag(XmlPullParser xmlPullParser, C0795Br c0795Br) {
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i = 0; i < attributeCount; i++) {
            String attributeName = xmlPullParser.getAttributeName(i);
            String attributeValue = xmlPullParser.getAttributeValue(i);
            if (attributeName.equals("style")) {
                c0795Br.styleRef = new Ref<>(attributeValue, Style.class);
            }
            c0795Br.style = StyleAttributeParseUtil.handle(attributeName, attributeValue, c0795Br.style);
        }
    }
}
