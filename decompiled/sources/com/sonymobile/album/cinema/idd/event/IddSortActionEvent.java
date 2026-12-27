package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddSortKey;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddSortActionEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveSort";
    private String mSortKey;

    public static IddSortActionEvent create() {
        return new IddSortActionEvent(null);
    }

    public IddSortActionEvent(IddSortKey iddSortKey) {
        this.mSortKey = IddValues.toString(iddSortKey, IddSortKey.UNKNOWN);
    }

    public IddSortActionEvent setSortKey(IddSortKey iddSortKey) {
        this.mSortKey = IddValues.toString(iddSortKey, IddSortKey.UNKNOWN);
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveClipListSorted.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveClipListSorted.newBuilder();
            String str = this.mSortKey;
            if (str != null) {
                builderNewBuilder.setSortBy(getProbeSortKey(str));
            } else {
                builderNewBuilder.setSortBy(getProbeSortKey("unknown"));
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveSortEvent build failure!");
            return CinemaProArchive.CinemaArchiveClipListSorted.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveSort \nIDD: sort_by: " + this.mSortKey + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }

    private CinemaProArchive.CinemaArchiveClipListSorted.SortKey getProbeSortKey(String str) {
        String lowerCase = str.toLowerCase();
        int iHashCode = lowerCase.hashCode();
        if (iHashCode == -284840886) {
            lowerCase.equals("unknown");
        } else if (iHashCode == 3076014 && lowerCase.equals("date")) {
            return CinemaProArchive.CinemaArchiveClipListSorted.SortKey.DATE;
        }
        return CinemaProArchive.CinemaArchiveClipListSorted.SortKey.UNKNOWN;
    }
}
