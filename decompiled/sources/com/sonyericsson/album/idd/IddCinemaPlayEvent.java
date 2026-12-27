package com.sonyericsson.album.idd;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.album.idd.common.DataSenderManager;
import com.sonyericsson.album.idd.common.IddEvent;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaPlayEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchivePlayEvent";
    private String mContentType;
    private CinemaProArchive.CinemaArchiveCommon.DestinationToSave mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.EMMC;
    private String mFrom;
    private boolean mIsHighRefreshRate;

    public static IddCinemaPlayEvent create() {
        return new IddCinemaPlayEvent(null, null, false);
    }

    public IddCinemaPlayEvent(IddCinemaContentType iddCinemaContentType, IddCinemaLaunchAppName iddCinemaLaunchAppName, boolean z) {
        this.mIsHighRefreshRate = false;
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        this.mFrom = IddCinemaHelper.toString(iddCinemaLaunchAppName, IddCinemaLaunchAppName.UNKNOWN);
        this.mIsHighRefreshRate = z;
    }

    public IddCinemaPlayEvent contentType(IddCinemaContentType iddCinemaContentType) {
        this.mContentType = IddCinemaHelper.toString(iddCinemaContentType, IddCinemaContentType.UNKNOWN);
        return this;
    }

    public IddCinemaPlayEvent from(IddCinemaLaunchAppName iddCinemaLaunchAppName) {
        this.mFrom = IddCinemaHelper.toString(iddCinemaLaunchAppName, IddCinemaLaunchAppName.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: com.sonyericsson.album.idd.IddCinemaPlayEvent$1 */
    static /* synthetic */ class C06841 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$storage$StorageType */
        static final /* synthetic */ int[] f91x75a551c3;

        static {
            int[] iArr = new int[StorageType.values().length];
            f91x75a551c3 = iArr;
            try {
                iArr[StorageType.EXTERNAL_CARD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f91x75a551c3[StorageType.INTERNAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public IddCinemaPlayEvent destinationToSave(StorageType storageType) {
        if (storageType != null) {
            if (C06841.f91x75a551c3[storageType.ordinal()] == 1) {
                this.mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.SDCARD;
            } else {
                this.mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.EMMC;
            }
        }
        return this;
    }

    public IddCinemaPlayEvent setIsHighRefreshRateChanged(boolean z) {
        this.mIsHighRefreshRate = z;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveContentsPlayed.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveContentsPlayed.newBuilder();
            if (this.mContentType != null) {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType(this.mContentType));
            } else {
                builderNewBuilder.setContentType(DataSenderManager.getInstance().getProbeContentType("unknown"));
            }
            String str = this.mFrom;
            if (str != null) {
                builderNewBuilder.setFrom(getProbeLaunchAppName(str));
            } else {
                builderNewBuilder.setFrom(getProbeLaunchAppName("unknown"));
            }
            builderNewBuilder.setDestinationToSave(this.mDestinationToSave);
            builderNewBuilder.setHighRefreshRateChanged(this.mIsHighRefreshRate);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            DataSenderManager.getInstance().log("CinemaArchivePlayEvent build failure!");
            return CinemaProArchive.CinemaArchiveContentsPlayed.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchivePlayEvent \nIDD: content_type: " + this.mContentType + " \nIDD: from: " + this.mFrom + " \nIDD: destination_to_save: " + this.mDestinationToSave + " \nIDD: high_refresh_rate_changed: " + this.mIsHighRefreshRate + "\nIDD: end";
    }

    public void trackEvent() {
        DataSenderManager.getInstance().sendEvent(new IddEvent(createProbeEvent(), createProbeDump()));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:17:0x0036  */
    private CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName getProbeLaunchAppName(String str) {
        byte b;
        switch (str.toLowerCase()) {
            case "cinema":
                b = 0;
                break;
            case "photos":
                b = 1;
                break;
            case "unknown":
                b = 3;
                break;
            case "offline_photos":
                b = 2;
                break;
            default:
                b = -1;
                break;
        }
        if (b == 0) {
            return CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.CINEMA;
        }
        if (b == 1) {
            return CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.PHOTOS;
        }
        if (b == 2) {
            return CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.OFFLINE_PHOTOS;
        }
        return CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.UNKNOWN;
    }
}
