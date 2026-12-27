package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;

/* JADX INFO: loaded from: classes.dex */
public class IddEditProjectTitleEvent {
    private static final String EVENT_NAME = "CinemaArchiveEditProjectTitle";
    private boolean mIsEditCompleted;

    public static IddEditProjectTitleEvent create() {
        return new IddEditProjectTitleEvent(false);
    }

    public IddEditProjectTitleEvent(boolean z) {
        this.mIsEditCompleted = z;
    }

    public IddEditProjectTitleEvent isEditCompleted(boolean z) {
        this.mIsEditCompleted = z;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveProjectTitleEdited.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveProjectTitleEdited.newBuilder();
            builderNewBuilder.setIsEditCompleted(this.mIsEditCompleted);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveEditProjectTitleEvent build failure!");
            return CinemaProArchive.CinemaArchiveProjectTitleEdited.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveEditProjectTitle \nIDD: is_edit_completed: " + this.mIsEditCompleted + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
