package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddPlayerClosedEvent {
    private static final String EVENT_NAME = "CinemaArchivePlayerClosed";
    private CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.BACK_KEY;
    private String mContentType;

    public static IddPlayerClosedEvent create() {
        return new IddPlayerClosedEvent(null, null);
    }

    public IddPlayerClosedEvent(IddContentType iddContentType, String str) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
    }

    public IddPlayerClosedEvent contentType(IddContentType iddContentType) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: com.sonymobile.album.cinema.idd.event.IddPlayerClosedEvent$1 */
    static /* synthetic */ class C08941 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy */
        static final /* synthetic */ int[] f169x897a2a35;

        static {
            int[] iArr = new int[IddUtilCommon.ClosedBy.values().length];
            f169x897a2a35 = iArr;
            try {
                iArr[IddUtilCommon.ClosedBy.SWIPE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f169x897a2a35[IddUtilCommon.ClosedBy.BACK_KEY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public IddPlayerClosedEvent closedBy(IddUtilCommon.ClosedBy closedBy) {
        if (closedBy != null && C08941.f169x897a2a35[closedBy.ordinal()] == 1) {
            this.mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.SWIPE;
        } else {
            this.mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.BACK_KEY;
        }
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchivePlayerClosed.Builder builderNewBuilder = CinemaProArchive.CinemaArchivePlayerClosed.newBuilder();
            String str = this.mContentType;
            if (str != null) {
                builderNewBuilder.setContentType(IddManager.getProbeContentType(str));
            } else {
                builderNewBuilder.setContentType(IddManager.getProbeContentType("unknown"));
            }
            builderNewBuilder.setClosedBy(this.mClosedBy);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchivePlayerClosed build failure!");
            return CinemaProArchive.CinemaArchivePlayerClosed.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchivePlayerClosed \nIDD: content_type: " + this.mContentType + " \nIDD: closed_by: " + this.mClosedBy + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
