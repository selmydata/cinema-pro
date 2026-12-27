package com.sonymobile.cinemapro;

import kotlin.Metadata;

/* JADX INFO: compiled from: UpdateDisplayMonitor.kt */
/* JADX INFO: loaded from: classes.dex */
@Metadata(m88d1 = {"\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\bf\u0018\u00002\u00020\u0001:\u0001\u0007J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H&¨\u0006\b"}, m89d2 = {"Lcom/sonymobile/cinemapro/UpdateDisplayMonitor;", "", "registerUpdateDisplayListener", "", "listener", "Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;", "unregisterUpdateDisplayListener", "UpdateDisplayListener", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
public interface UpdateDisplayMonitor {

    /* JADX INFO: compiled from: UpdateDisplayMonitor.kt */
    @Metadata(m88d1 = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0002\n\u0000\bf\u0018\u00002\u00020\u0001J\b\u0010\u0002\u001a\u00020\u0003H&¨\u0006\u0004"}, m89d2 = {"Lcom/sonymobile/cinemapro/UpdateDisplayMonitor$UpdateDisplayListener;", "", "onUpdateDisplayRequested", "", "SomcCinemaPro_release"}, m90k = 1, m91mv = {1, 9, 0}, m93xi = 48)
    public interface UpdateDisplayListener {
        void onUpdateDisplayRequested();
    }

    void registerUpdateDisplayListener(UpdateDisplayListener listener);

    void unregisterUpdateDisplayListener(UpdateDisplayListener listener);
}
