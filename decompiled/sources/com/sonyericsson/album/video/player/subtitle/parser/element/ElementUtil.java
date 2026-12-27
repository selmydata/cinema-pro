package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextItem;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import com.sonyericsson.album.video.player.subtitle.util.FormatUtil;
import com.sonyericsson.album.video.player.subtitle.util.TimeExpression;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
class ElementUtil {
    public static TimeExpression getTimeExpression(String str, TimedTextRoot.Profile profile) {
        return FormatUtil.getTimeExpression(str, profile.getFrameRate(), profile.getSubFrameRate(), profile.getTickRate());
    }

    public static String[] getValues(String str) {
        return getValues(str, " ");
    }

    public static String[] getValues(String str, String str2) {
        String strTrim = str.trim();
        if (strTrim.indexOf(str2) == -1) {
            return new String[]{strTrim};
        }
        return strTrim.replaceAll(" +", " ").split(str2);
    }

    public static boolean isEmptyText(XmlPullParser xmlPullParser, TimedTextItem timedTextItem) {
        if (timedTextItem.getSpace() != TimedTextItem.Space.Default) {
            return false;
        }
        try {
            return xmlPullParser.isWhitespace();
        } catch (XmlPullParserException e) {
            Logger.m70w("check isWhitespace failed : " + e);
            return false;
        }
    }

    private ElementUtil() {
    }
}
