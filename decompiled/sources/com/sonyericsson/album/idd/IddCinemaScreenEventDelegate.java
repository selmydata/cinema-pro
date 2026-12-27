package com.sonyericsson.album.idd;

import android.util.Pair;

/* JADX INFO: loaded from: classes.dex */
public class IddCinemaScreenEventDelegate {
    private IddCinemaScreenName mLaunchedFrom;
    private IddCinemaScreenName mScreenName;
    private boolean mShouldSendIddEvent = false;

    public void onStart() {
        this.mShouldSendIddEvent = true;
    }

    public void onStop() {
        this.mShouldSendIddEvent = false;
        this.mLaunchedFrom = null;
    }

    public boolean trackScreenEventIfNeed(String str) {
        Pair<IddCinemaScreenName, IddCinemaContentType> contentTypes;
        if (str == null || (contentTypes = IddCinemaHelper.getContentTypes(str)) == null) {
            return false;
        }
        this.mScreenName = (IddCinemaScreenName) contentTypes.first;
        if (!this.mShouldSendIddEvent) {
            return true;
        }
        IddCinemaScreenEvent iddCinemaScreenEventM63to = IddCinemaScreenEvent.create().m63to(this.mScreenName);
        IddCinemaScreenName iddCinemaScreenName = this.mLaunchedFrom;
        if (iddCinemaScreenName != null) {
            iddCinemaScreenEventM63to.from(iddCinemaScreenName);
        }
        iddCinemaScreenEventM63to.trackEvent();
        this.mShouldSendIddEvent = false;
        return true;
    }

    public void setLaunchedFrom(IddCinemaScreenName iddCinemaScreenName) {
        this.mLaunchedFrom = iddCinemaScreenName;
    }
}
