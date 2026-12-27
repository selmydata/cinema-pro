package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
public abstract class Element<T extends TimedTextItem> {
    private final T mModel;
    private final TimedTextRoot mRoot;

    protected void onEnterTag(XmlPullParser xmlPullParser, T t) {
    }

    protected void onExitTag(XmlPullParser xmlPullParser, T t) {
    }

    protected void onHandleText(XmlPullParser xmlPullParser, T t) {
    }

    protected abstract Element<?> onNewTag(XmlPullParser xmlPullParser, T t, TimedTextRoot timedTextRoot);

    protected Element(T t, TimedTextRoot timedTextRoot) {
        this.mRoot = timedTextRoot;
        this.mModel = t;
    }

    public Element<?> enterTag(XmlPullParser xmlPullParser) {
        Element<?> elementOnNewTag = onNewTag(xmlPullParser, this.mModel, this.mRoot);
        if (elementOnNewTag == null) {
            return null;
        }
        elementOnNewTag.setAttributeIfNecessary(xmlPullParser);
        elementOnNewTag.onEnterTag(xmlPullParser);
        return elementOnNewTag;
    }

    public void exitTag(XmlPullParser xmlPullParser) {
        onExitTag(xmlPullParser, this.mModel);
    }

    public void handleText(XmlPullParser xmlPullParser) {
        onHandleText(xmlPullParser, this.mModel);
    }

    protected T getModel() {
        return this.mModel;
    }

    protected TimedTextRoot.Profile getProfile() {
        return this.mRoot.profile;
    }

    private void onEnterTag(XmlPullParser xmlPullParser) {
        onEnterTag(xmlPullParser, getModel());
    }

    private void setAttributeIfNecessary(XmlPullParser xmlPullParser) {
        if (this.mModel == null) {
            return;
        }
        int attributeCount = xmlPullParser.getAttributeCount();
        for (int i = 0; i < attributeCount; i++) {
            if (xmlPullParser.getAttributeName(i).equals("xml:id")) {
                this.mModel.f140id = xmlPullParser.getAttributeValue(i);
            }
            if (xmlPullParser.getAttributeName(i).equals("xml:lang")) {
                this.mModel.lang = xmlPullParser.getAttributeValue(i);
            }
            if (xmlPullParser.getAttributeName(i).equals("xml:space")) {
                this.mModel.space = getSpace(xmlPullParser.getAttributeValue(i));
            }
        }
    }

    private TimedTextItem.Space getSpace(String str) {
        if (str.equals("default")) {
            return TimedTextItem.Space.Default;
        }
        if (str.equals("preserve")) {
            return TimedTextItem.Space.Preserve;
        }
        return TimedTextItem.Space.Default;
    }
}
