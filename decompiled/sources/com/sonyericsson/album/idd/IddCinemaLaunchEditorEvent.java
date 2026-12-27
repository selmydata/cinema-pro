package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaLaunchEditorEvent {
    private static final String EVENT_NAME = "CinemaArchiveLaunchEditor";
    public static final String TRIMMED_VIDEO = "-edited-";
    private boolean mIsFirstTrim;

    public static IddCinemaLaunchEditorEvent create() {
        return new IddCinemaLaunchEditorEvent(true);
    }

    public IddCinemaLaunchEditorEvent(boolean z) {
        this.mIsFirstTrim = z;
    }

    public IddCinemaLaunchEditorEvent setIsFirstTrim(boolean z) {
        this.mIsFirstTrim = z;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveEditorLaunched.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveEditorLaunched.newBuilder();
            builderNewBuilder.setIsFirstTrim(this.mIsFirstTrim);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchiveLaunchEditorEvent build failure!");
            return CinemaProArchive.CinemaArchiveEditorLaunched.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveLaunchEditor \nIDD: is_first_trim: " + this.mIsFirstTrim + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
