package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaFavoriteActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveAddFlagsEvent";
    private String mContentType;
    private int mNumberOfContents;
    private String mScreenName;

    public static IddCinemaFavoriteActionEvent create() {
        return new IddCinemaFavoriteActionEvent(null, 0, null);
    }

    public IddCinemaFavoriteActionEvent(IddCinemaScreenName iddCinemaScreenName, int i, IddCinemaContentType iddCinemaContentType) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        this.mNumberOfContents = i;
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
    }

    public IddCinemaFavoriteActionEvent from(IddCinemaScreenName iddCinemaScreenName) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        return this;
    }

    public IddCinemaFavoriteActionEvent contents(IddCinemaContentType iddCinemaContentType, int i) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveFlagAdded.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveFlagAdded.newBuilder();
            if (this.mScreenName != null) {
                builderNewBuilder.setScreen(DataSenderManager.getInstance().getProbeScreenName(this.mScreenName));
            } else {
                builderNewBuilder.setScreen(DataSenderManager.getInstance().getProbeScreenName("unknown"));
            }
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            if (this.mContentType != null) {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType(this.mContentType));
            } else {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchiveAddFlagsEvent build failure!");
            return CinemaProArchive.CinemaArchiveFlagAdded.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveAddFlagsEvent \nIDD: screen: " + this.mScreenName + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: content_type: " + this.mContentType + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
