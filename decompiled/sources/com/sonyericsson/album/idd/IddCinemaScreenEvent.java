package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaScreenEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveScreenEvent";
    private static final String UNKNOWN_PACKAGE = "unknown";
    private Integer mNumberOfContents;
    private String mScreenFrom;
    private String mScreenTo;

    public static IddCinemaScreenEvent create() {
        return new IddCinemaScreenEvent(null, null);
    }

    public IddCinemaScreenEvent(IddCinemaScreenName iddCinemaScreenName, Integer num) {
        this.mScreenTo = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        this.mNumberOfContents = num;
    }

    /* JADX INFO: renamed from: to */
    public IddCinemaScreenEvent m63to(IddCinemaScreenName iddCinemaScreenName) {
        this.mScreenTo = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        return this;
    }

    public IddCinemaScreenEvent from(IddCinemaScreenName iddCinemaScreenName) {
        this.mScreenFrom = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        return this;
    }

    public IddCinemaScreenEvent contentNum(Integer num) {
        this.mNumberOfContents = num;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveScreenChanged.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveScreenChanged.newBuilder();
            if (this.mScreenTo != null) {
                builderNewBuilder.setScreenTo(DataSenderManager.getInstance().getProbeScreenName(this.mScreenTo));
            } else {
                builderNewBuilder.setScreenTo(DataSenderManager.getInstance().getProbeScreenName("unknown"));
            }
            if (this.mScreenFrom != null) {
                builderNewBuilder.setScreenFrom(DataSenderManager.getInstance().getProbeScreenName(this.mScreenFrom));
            } else {
                builderNewBuilder.setScreenFrom(DataSenderManager.getInstance().getProbeScreenName("unknown"));
            }
            Integer num = this.mNumberOfContents;
            if (num != null) {
                builderNewBuilder.setNumberOfContents(num.intValue());
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchiveScreenEvent build failure!");
            return CinemaProArchive.CinemaArchiveScreenChanged.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveScreenEvent \nIDD: screen_to: " + this.mScreenTo + " \nIDD: screen_from: " + this.mScreenFrom + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
