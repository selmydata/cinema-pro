package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddFavoriteActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveAddFlagsEvent";
    private String mContentType;
    private int mNumberOfContents;
    private String mScreenName;

    public static IddFavoriteActionEvent create() {
        return new IddFavoriteActionEvent(null, 0, null);
    }

    public IddFavoriteActionEvent(IddScreenName iddScreenName, int i, IddContentType iddContentType) {
        this.mScreenName = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        this.mNumberOfContents = i;
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
    }

    public IddFavoriteActionEvent from(IddScreenName iddScreenName) {
        this.mScreenName = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        return this;
    }

    public IddFavoriteActionEvent contents(IddContentType iddContentType, int i) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveFlagAdded.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveFlagAdded.newBuilder();
            String str = this.mScreenName;
            if (str != null) {
                builderNewBuilder.setScreen(IddManager.getProbeScreenName(str));
            } else {
                builderNewBuilder.setScreen(IddManager.getProbeScreenName("unknown"));
            }
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            String str2 = this.mContentType;
            if (str2 != null) {
                builderNewBuilder.setContentType(IddManager.getProbeContentType(str2));
            } else {
                builderNewBuilder.setContentType(IddManager.getProbeContentType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveAddFlagsEvent build failure!");
            return CinemaProArchive.CinemaArchiveFlagAdded.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveAddFlagsEvent \nIDD: screen: " + this.mScreenName + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: content_type: " + this.mContentType + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
