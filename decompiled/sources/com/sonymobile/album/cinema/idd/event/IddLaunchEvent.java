package com.sonymobile.album.cinema.idd.event;

import com.google.protobuf.GeneratedMessageLite;
import com.sonyericsson.idd.probe.android.camera.CinemaProArchive;
import com.sonymobile.album.cinema.common.idd.IddEvent;
import com.sonymobile.album.cinema.common.idd.IddManager;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import com.sonymobile.cinemapro.common.util.idd.value.IddValues;

/* JADX INFO: loaded from: classes.dex */
public class IddLaunchEvent {
    private static final String EMPTY_STRING = "";
    private static final String EVENT_NAME = "CinemaArchiveLaunchEvent";
    private String mLaunchFrom = IddScreenName.UNKNOWN.toString();
    private Integer mNumberOfFinalFilms;
    private Integer mNumberOfProjects;

    public static IddLaunchEvent create() {
        return new IddLaunchEvent(null);
    }

    public IddLaunchEvent(IddScreenName iddScreenName) {
    }

    public IddLaunchEvent from(IddScreenName iddScreenName) {
        this.mLaunchFrom = IddValues.toString(iddScreenName, IddScreenName.UNKNOWN);
        return this;
    }

    public IddLaunchEvent numberOfFinalFilms(Integer num) {
        this.mNumberOfFinalFilms = num;
        return this;
    }

    public IddLaunchEvent numberOfProjects(Integer num) {
        this.mNumberOfProjects = num;
        return this;
    }

    public GeneratedMessageLite createProbeEvent() {
        try {
            CinemaProArchive.CinemaArchiveLaunched.Builder builderNewBuilder = CinemaProArchive.CinemaArchiveLaunched.newBuilder();
            String str = this.mLaunchFrom;
            if (str != null) {
                builderNewBuilder.setLaunchedFrom(IddManager.getProbeScreenName(str));
            } else {
                builderNewBuilder.setLaunchedFrom(IddManager.getProbeScreenName("unknown"));
            }
            Integer num = this.mNumberOfFinalFilms;
            if (num != null) {
                builderNewBuilder.setNumberOfFinalFilms(num.intValue());
            }
            if (this.mNumberOfFinalFilms != null) {
                builderNewBuilder.setNumberOfProjects(this.mNumberOfProjects.intValue());
            }
            return builderNewBuilder.build();
        } catch (Throwable unused) {
            IddManager.log("CinemaArchiveLaunchEvent build failure!");
            return CinemaProArchive.CinemaArchiveLaunched.newBuilder().build();
        }
    }

    public String createProbeDump() {
        return "\nIDD: start\nIDD: type: CinemaArchiveLaunchEvent \nIDD: launched_from: " + this.mLaunchFrom + " \nIDD: number_of_final_films: " + this.mNumberOfFinalFilms + " \nIDD: number_of_projects: " + this.mNumberOfProjects + " \nIDD: end";
    }

    public void send() {
        IddManager.send(new IddEvent(createProbeEvent(), createProbeDump()));
    }
}
