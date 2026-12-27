package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddContentType;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;
import com.sonymobile.cinemapro.common.util.storage.StorageType;

/* JADX INFO: loaded from: classes.dex */
public class IddPlayEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchivePlayEvent";
    private String mContentType;
    private CinemaProArchive.CinemaArchiveCommon.DestinationToSave mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.EMMC;

    public static IddPlayEvent create() {
        return new IddPlayEvent(null);
    }

    public IddPlayEvent(IddContentType iddContentType) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
    }

    public IddPlayEvent contentType(IddContentType iddContentType) {
        this.mContentType = IddValues.toString(iddContentType, IddContentType.UNKNOWN);
        return this;
    }

    /* JADX INFO: renamed from: com.sonymobile.album.cinema.idd.event.IddPlayEvent$1 */
    static /* synthetic */ class C08931 {

        /* JADX INFO: renamed from: $SwitchMap$com$sonymobile$cinemapro$common$util$storage$StorageType */
        static final /* synthetic */ int[] f168x75a551c3;

        static {
            int[] iArr = new int[StorageType.values().length];
            f168x75a551c3 = iArr;
            try {
                iArr[StorageType.EXTERNAL_CARD.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f168x75a551c3[StorageType.INTERNAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    public IddPlayEvent destinationToSave(StorageType storageType) {
        if (storageType != null) {
            if (C08931.f168x75a551c3[storageType.ordinal()] == 1) {
                this.mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.SDCARD;
            } else {
                this.mDestinationToSave = CinemaProArchive.CinemaArchiveCommon.DestinationToSave.EMMC;
            }
        }
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveContentsPlayed.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveContentsPlayed.newBuilder();
            String str = this.mContentType;
            if (str != null) {
                builderNewBuilder.setContentType(IddManager.getProbeContentType(str));
            } else {
                builderNewBuilder.setContentType(IddManager.getProbeContentType("unknown"));
            }
            builderNewBuilder.setFrom(CinemaProArchive.CinemaArchiveContentsPlayed.LaunchAppName.CINEMA);
            builderNewBuilder.setDestinationToSave(this.mDestinationToSave);
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchivePlayEvent build failure!");
            return CinemaProArchive.CinemaArchiveContentsPlayed.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchivePlayEvent \nIDD: content_type: " + this.mContentType + " \nIDD: from:  \nIDD: destination_to_save: " + this.mDestinationToSave.toString() + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
