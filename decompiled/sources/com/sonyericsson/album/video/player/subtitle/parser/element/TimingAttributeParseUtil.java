package com.sonyericsson.album.video.player.subtitle.parser.element;

import com.sonyericsson.album.video.player.subtitle.model.TimedTextRoot;
import com.sonyericsson.album.video.player.subtitle.model.Timing;

/* JADX INFO: loaded from: classes.dex */
class TimingAttributeParseUtil {
    public static void handle(String str, String str2, TimingInfo timingInfo, TimedTextRoot.Profile profile) {
        if (str.equals("begin")) {
            timingInfo.begin = ElementUtil.getTimeExpression(str2, profile);
        } else if (str.equals("dur")) {
            timingInfo.dur = ElementUtil.getTimeExpression(str2, profile);
        } else if (str.equals("end")) {
            timingInfo.end = ElementUtil.getTimeExpression(str2, profile);
        }
    }

    public static Timing getTiming(TimingInfo timingInfo, Timing timing, Integer num, TimedTextRoot.Profile profile) {
        int startedTime = profile.getStartedTime();
        int duration = profile.getDuration() + startedTime;
        if (timing != null) {
            startedTime = timing.begin;
            duration = timing.end;
        }
        if (num != null) {
            startedTime = num.intValue();
        }
        return timingInfo.get(startedTime, duration, profile.getPeriodStartOffsetTime());
    }

    private TimingAttributeParseUtil() {
    }
}
