package com.sonymobile.album.cinema.idd.event;

import com.google.gson.annotations.SerializedName;
import com.sonymobile.cinemapro.common.util.idd.value.IddRotateDirection;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddActionRotateEvent {
    private static final String EVENT_NAME = "CinemaArchiveActionRotate";

    @SerializedName("rotation")
    private String mDirection;

    public void send() {
    }

    public static IddActionRotateEvent create() {
        return new IddActionRotateEvent(null);
    }

    public IddActionRotateEvent(IddRotateDirection iddRotateDirection) {
        this.mDirection = IddValues.toString(iddRotateDirection, IddRotateDirection.UNKNOWN);
    }

    public IddActionRotateEvent setDirection(IddRotateDirection iddRotateDirection) {
        this.mDirection = IddValues.toString(iddRotateDirection, IddRotateDirection.UNKNOWN);
        return this;
    }
}
