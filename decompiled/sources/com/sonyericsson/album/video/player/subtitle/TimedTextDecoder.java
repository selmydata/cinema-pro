package com.sonyericsson.album.video.player.subtitle;

import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import com.sonyericsson.album.video.player.subtitle.parser.SubSampleParser;
import com.sonyericsson.album.video.player.subtitle.parser.TTMLParser;
import com.sonyericsson.album.video.player.subtitle.timedtext.TimedText;
import com.sonyericsson.album.video.player.subtitle.timedtext.TimedTextInfo;

/* JADX INFO: loaded from: classes.dex */
public class TimedTextDecoder {
    public static SubtitleData decode(TimedTextInfo timedTextInfo) {
        if (timedTextInfo == null) {
            return null;
        }
        TimedText timedText = timedTextInfo.getTimedText();
        if (timedText == null) {
            Logger.m66e("mdat is not found");
            return null;
        }
        int startTime = timedTextInfo.getStartTime();
        int duration = timedTextInfo.getDuration();
        int periodStartOffsetTime = timedTextInfo.getPeriodStartOffsetTime();
        if (duration == -1) {
            Logger.m66e("duration is invalid");
            return null;
        }
        SubSampleParser.Result result = new SubSampleParser().parse(timedText, timedTextInfo.getSubSamplesInfo());
        if (result == null) {
            Logger.m66e("subsample parse failed");
            return null;
        }
        TimedTextRoot timedTextRoot = new TTMLParser(startTime, duration, periodStartOffsetTime, timedTextInfo.getFrameRate()).parse(timedText.getText(), result.ttmlOffset, result.ttmlLength);
        if (timedTextRoot == null) {
            Logger.m66e("ttml parse failed");
            return null;
        }
        return new SubtitleData.Builder(startTime, duration, timedTextInfo.getWidth(), timedTextInfo.getHeight(), SubtitleData.Type.TIMED_TEXT).setTimedTextData(new TimedTextData(timedTextRoot, result.bitmaps)).build();
    }

    private TimedTextDecoder() {
    }
}
