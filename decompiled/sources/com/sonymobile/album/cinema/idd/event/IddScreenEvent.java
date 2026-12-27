package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddScreenEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveScreenEvent";
    private Integer mNumberOfContents;
    private String mScreenFrom;
    private String mScreenTo;

    public static IddScreenEvent create() {
        return new IddScreenEvent(null, null);
    }

    public IddScreenEvent(IddScreenName iddScreenName, Integer num) {
        this.mScreenTo = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        this.mNumberOfContents = num;
    }

    /* JADX INFO: renamed from: to */
    public IddScreenEvent m74to(IddScreenName iddScreenName) {
        this.mScreenTo = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        return this;
    }

    public IddScreenEvent from(IddScreenName iddScreenName) {
        this.mScreenFrom = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        return this;
    }

    public IddScreenEvent contentNum(Integer num) {
        this.mNumberOfContents = num;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveScreenChanged.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveScreenChanged.newBuilder();
            String str = this.mScreenTo;
            if (str != null) {
                builderNewBuilder.setScreenTo(IddManager.getProbeScreenName(str));
            } else {
                builderNewBuilder.setScreenTo(IddManager.getProbeScreenName("unknown"));
            }
            String str2 = this.mScreenFrom;
            if (str2 != null) {
                builderNewBuilder.setScreenFrom(IddManager.getProbeScreenName(str2));
            } else {
                builderNewBuilder.setScreenFrom(IddManager.getProbeScreenName("unknown"));
            }
            Integer num = this.mNumberOfContents;
            if (num != null) {
                builderNewBuilder.setNumberOfContents(num.intValue());
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveScreenEvent build failure!");
            return CinemaProArchive.CinemaArchiveScreenChanged.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveScreenEvent \nIDD: screen_to: " + this.mScreenTo + " \nIDD: screen_from: " + this.mScreenFrom + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
