package com.sonyericsson.album.idd;

import android.content.ComponentName;
import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaShareActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveShareEvent";
    private static final String UNKNOWN_PACKAGE = "unknown";
    private String mContentType;
    private int mNumberOfContents;
    private String mPackageName;
    private String mScreenName;

    public static IddCinemaShareActionEvent create() {
        return new IddCinemaShareActionEvent(null, null, null, 0);
    }

    public IddCinemaShareActionEvent(IddCinemaScreenName iddCinemaScreenName, String str, IddCinemaContentType iddCinemaContentType, int i) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        this.mPackageName = IddCinemaHelper.toString(str, "unknown");
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        this.mNumberOfContents = i;
    }

    public IddCinemaShareActionEvent from(IddCinemaScreenName iddCinemaScreenName) {
        this.mScreenName = IddCinemaHelper.toString(iddCinemaScreenName, IddCinemaScreenName.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: to */
    public IddCinemaShareActionEvent m64to(ComponentName componentName) {
        this.mPackageName = componentName != null ? componentName.getPackageName() : "unknown";
        return this;
    }

    public IddCinemaShareActionEvent contents(IddCinemaContentType iddCinemaContentType, int i) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveContentsShared.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveContentsShared.newBuilder();
            if (this.mScreenName != null) {
                builderNewBuilder.setScreen(DataSenderManager.getInstance().getProbeScreenName(this.mScreenName));
            } else {
                DataSenderManager dataSenderManager = DataSenderManager.getInstance();
                DataSenderManager.getInstance();
                builderNewBuilder.setScreen(dataSenderManager.getProbeScreenName("unknown"));
            }
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            String str = this.mPackageName;
            if (str == null) {
                str = "";
            }
            builderNewBuilder.setShareTo(str);
            if (this.mContentType != null) {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType(this.mContentType));
            } else {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchiveShareEvent build failure!");
            return CinemaProArchive.CinemaArchiveContentsShared.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveShareEvent \nIDD: screen: " + this.mScreenName + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: share_to: " + this.mPackageName + " \nIDD: content_type: " + this.mContentType + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
