package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddCombineEventType;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddCombineActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveCreateFilmEvent";
    private String mEventType;
    private int mNumberOfContents;

    public static IddCombineActionEvent create() {
        return new IddCombineActionEvent(null, 0);
    }

    public IddCombineActionEvent(IddCombineEventType iddCombineEventType, int i) {
        this.mEventType = IddValues.toString(iddCombineEventType, IddCombineEventType.UNKNOWN);
        this.mNumberOfContents = i;
    }

    public IddCombineActionEvent events(IddCombineEventType iddCombineEventType, int i) {
        this.mEventType = IddValues.toString(iddCombineEventType, IddCombineEventType.UNKNOWN);
        this.mNumberOfContents = i;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveFilmCreated.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveFilmCreated.newBuilder();
            builderNewBuilder.setNumberOfContents(this.mNumberOfContents);
            String str = this.mEventType;
            if (str != null) {
                builderNewBuilder.setEventType(getProbeEventType(str));
            } else {
                builderNewBuilder.setEventType(getProbeEventType("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveCreateFilmEvent build failure!");
            return CinemaProArchive.CinemaArchiveFilmCreated.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveCreateFilmEvent \nIDD: number_of_contents: " + this.mNumberOfContents + " \nIDD: event_type: " + this.mEventType + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:20:0x0041  */
    private CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType getProbeEventType(String str) {
        byte b;
        switch (str.toLowerCase()) {
            case "cancel":
                b = 1;
                break;
            case "finish":
                b = 2;
                break;
            case "unknown":
                b = 4;
                break;
            case "error":
                b = 3;
                break;
            case "start":
                b = 0;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.START;
        }
        if (b == 1) {
            return CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.CANCEL;
        }
        if (b == 2) {
            return CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.FINISH;
        }
        if (b == 3) {
            return CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.ERROR;
        }
        return CinemaProArchive.CinemaArchiveFilmCreated.CombineEventType.UNKNOWN;
    }
}
