package com.sonyericsson.album.video.player.subtitle.parser;

import com.sonyericsson.album.video.common.Constants;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import com.sonyericsson.album.video.player.subtitle.parser.element.Element;
import com.sonyericsson.album.video.player.subtitle.parser.element.TTElement;
import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Stack;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public class TTMLParser {
    private final TimedTextRoot mResult;
    private final Stack<Element<?>> mStack = new Stack<>();
    private final EmptyElement mEmptyElement = new EmptyElement();

    public TTMLParser(int i, int i2, int i3, float f) {
        this.mResult = new TimedTextRoot(i, i2, i3, f);
        if (f <= 0.0f) {
            Logger.m70w("frame rate is illegal (" + f + ")");
        }
    }

    public TimedTextRoot parse(byte[] bArr, int i, int i2) {
        if (bArr == null || i < 0 || i2 <= 0) {
            Logger.m66e("parameter is illegal: offset=" + i + ", length= " + i2);
            return null;
        }
        return parse(new ByteArrayInputStream(bArr, i, i2));
    }

    public TimedTextRoot parse(InputStream inputStream) {
        try {
            XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, Constants.CHARSET_UTF8);
            return parse(xmlPullParserNewPullParser);
        } catch (IOException e) {
            Logger.m66e("parse error : " + e);
            return null;
        } catch (XmlPullParserException e2) {
            Logger.m66e("parse error : " + e2);
            return null;
        }
    }

    private TimedTextRoot parse(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        this.mStack.clear();
        this.mStack.push(new RootElement(this.mResult));
        int eventType = xmlPullParser.getEventType();
        while (eventType != 1) {
            if (eventType == 2) {
                Element<?> elementEnterTag = this.mStack.peek().enterTag(xmlPullParser);
                if (elementEnterTag == null) {
                    elementEnterTag = this.mEmptyElement;
                }
                this.mStack.push(elementEnterTag);
            } else if (eventType == 3) {
                this.mStack.pop().exitTag(xmlPullParser);
            } else if (eventType == 4) {
                this.mStack.peek().handleText(xmlPullParser);
            }
            eventType = xmlPullParser.next();
        }
        if (this.mStack.size() != 1) {
            Logger.m70w("tag handling is invalid");
        }
        this.mStack.clear();
        return this.mResult;
    }

    private static class RootElement extends Element<TimedTextRoot> {
        public RootElement(TimedTextRoot timedTextRoot) {
            super(timedTextRoot, timedTextRoot);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
        public Element<?> onNewTag(XmlPullParser xmlPullParser, TimedTextRoot timedTextRoot, TimedTextRoot timedTextRoot2) {
            if (xmlPullParser.getName().equals("tt")) {
                return new TTElement(timedTextRoot2);
            }
            return null;
        }
    }

    private static class EmptyElement extends Element<TimedTextItem> {
        @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
        protected void onEnterTag(XmlPullParser xmlPullParser, TimedTextItem timedTextItem) {
        }

        @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
        protected void onExitTag(XmlPullParser xmlPullParser, TimedTextItem timedTextItem) {
        }

        @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
        protected void onHandleText(XmlPullParser xmlPullParser, TimedTextItem timedTextItem) {
        }

        @Override // com.sonyericsson.album.video.player.subtitle.parser.element.Element
        protected Element<?> onNewTag(XmlPullParser xmlPullParser, TimedTextItem timedTextItem, TimedTextRoot timedTextRoot) {
            return this;
        }

        public EmptyElement() {
            super(null, null);
        }
    }
}
