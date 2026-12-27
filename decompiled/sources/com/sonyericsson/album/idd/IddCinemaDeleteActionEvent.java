package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaDeleteActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveDeleteEvent";
    private String mContentType;
    private int mNumberOfContents;
    private String mScreenName;

    public static IddCinemaDeleteActionEvent create() {
        return new IddCinemaDeleteActionEvent(null, 0, null);
    }

    public IddCinemaDeleteActionEvent(IddCinemaScreenName iddCinemaScreenName, int i, IddCinemaContentType iddCinemaContentType) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        this.mNumberOfContents = i;
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
    }

    public IddCinemaDeleteActionEvent from(IddCinemaScreenName iddCinemaScreenName) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        return this;
    }

    public IddCinemaDeleteActionEvent contents(IddCinemaContentType iddCinemaContentType, int i) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveContentsDeleted.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveContentsDeleted.newBuilder();
            if (this.mScreenName != null) {
                builderNewBuilder.setScreen(DataSenderManager.getInstance().getProbeScreenName(this.mScreenName));
            } else {
                builderNewBuilder.setScreen(DataSenderManager.getInstance().getProbeScreenName("unknown"));
            }
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            if (this.mContentType != null) {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType(this.mContentType));
            } else {
                DataSenderManager dataSenderManager = DataSenderManager.getInstance();
                DataSenderManager.getInstance();
                builderNewBuilder.setContentType(dataSenderManager.getProbeContentType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchiveDeleteEvent build failure!");
            return CinemaProArchive.CinemaArchiveContentsDeleted.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveDeleteEvent \nIDD: screen: " + this.mScreenName + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: content_type: " + this.mContentType + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
