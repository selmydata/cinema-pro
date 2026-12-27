package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.cinemapro.common.util.idd.IddUtilCommon;

/* JADX INFO: loaded from: classes.dex */
public class IddPlayerClosedEvent {
    private static final String EVENT_NAME = "CinemaArchivePlayerClosed";
    private CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.BACK_KEY;
    private String mContentType;

    public static IddPlayerClosedEvent create() {
        return new IddPlayerClosedEvent(null, null);
    }

    public IddPlayerClosedEvent(IddCinemaContentType iddCinemaContentType, String str) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
    }

    public IddPlayerClosedEvent contentType(IddCinemaContentType iddCinemaContentType) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.idd.IddPlayerClosedEvent$1 */
    static /* synthetic */ class C06851 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$idd$IddUtilCommon$ClosedBy */
        static final /* synthetic */ int[] f92x897a2a35;

        static {
            int[] iArr = new int[IddUtilCommon.ClosedBy.values().length];
            f92x897a2a35 = iArr;
            try {
                iArr[IddUtilCommon.ClosedBy.SWIPE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f92x897a2a35[IddUtilCommon.ClosedBy.BACK_KEY.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public IddPlayerClosedEvent closedBy(IddUtilCommon.ClosedBy closedBy) {
        if (closedBy != null && C06851.f92x897a2a35[closedBy.ordinal()] == 1) {
            this.mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.SWIPE;
        } else {
            this.mClosedBy = CinemaProArchive.CinemaArchivePlayerClosed.ClosedBy.BACK_KEY;
        }
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchivePlayerClosed.Builder builderNewBuilder = CinemaProArchive.CinemaArchivePlayerClosed.newBuilder();
            if (this.mContentType != null) {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType(this.mContentType));
            } else {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType("unknown"));
            }
            builderNewBuilder.setClosedBy(this.mClosedBy);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchivePlayerClosed build failure!");
            return CinemaProArchive.CinemaArchivePlayerClosed.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchivePlayerClosed \nIDD: content_type: " + this.mContentType + " \nIDD: closed_by: " + this.mClosedBy + " \nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
