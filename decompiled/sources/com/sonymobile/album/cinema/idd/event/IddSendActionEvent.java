package com.sonymobile.album.cinema.idd.event;

import android.content.ComponentName;
import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddSendActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveShareEvent";
    private static final String UNKNOWN_PACKAGE = "unknown";
    private String mContentType;
    private int mNumberOfContents;
    private String mPackageName;
    private String mScreenName;

    public static IddSendActionEvent create() {
        return new IddSendActionEvent(null, null, null, 0);
    }

    public IddSendActionEvent(IddScreenName iddScreenName, String str, IddContentType iddContentType, int i) {
        this.mScreenName = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        this.mPackageName = IddValues.toString(str, "unknown");
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
        this.mNumberOfContents = i;
    }

    public IddSendActionEvent from(IddScreenName iddScreenName) {
        this.mScreenName = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: to */
    public IddSendActionEvent m75to(ComponentName componentName) {
        this.mPackageName = componentName != null ? componentName.getPackageName() : "unknown";
        return this;
    }

    public IddSendActionEvent contents(IddContentType iddContentType, int i) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveContentsShared.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveContentsShared.newBuilder();
            String str = this.mScreenName;
            if (str != null) {
                builderNewBuilder.setScreen(IddManager.getProbeScreenName(str));
            } else {
                builderNewBuilder.setScreen(IddManager.getProbeScreenName("unknown"));
            }
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            String str2 = this.mPackageName;
            if (str2 == null) {
                str2 = "";
            }
            builderNewBuilder.setShareTo(str2);
            String str3 = this.mContentType;
            if (str3 != null) {
                builderNewBuilder.setContentType(IddManager.getProbeContentType(str3));
            } else {
                builderNewBuilder.setContentType(IddManager.getProbeContentType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveShareEvent build failure!");
            return CinemaProArchive.CinemaArchiveContentsShared.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveShareEvent \nIDD: screen: " + this.mScreenName + " \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: share_to: " + this.mPackageName + " \nIDD: content_type: " + this.mContentType + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
