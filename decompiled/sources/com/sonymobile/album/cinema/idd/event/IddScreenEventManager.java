package com.sonymobile.album.cinema.idd.event;

import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;

/* JADX INFO: loaded from: classes.dex */
public interface IddScreenEventManager {
    void onContentShown(Integer num);

    void onStartOverlayActivity();

    void setLaunchedFrom(IddScreenName iddScreenName);

    void setScreenName(IddScreenName iddScreenName);
}
