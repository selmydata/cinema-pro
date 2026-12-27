package com.sonymobile.album.cinema.idd.event;

import android.app.Activity;
import android.os.Bundle;
import com.sonymobile.cinemapro.common.util.idd.value.IddScreenName;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public class IddScreenEventDelegate implements IddScreenEventManager {
    private static final String KEY_HAS_OVERLAY_ACTIVITY;
    private static final String KEY_IS_CONFIG_CHANGE;
    private static final String KEY_LAUNCHED_FROM;
    private static final String KEY_PREFIX;
    private static final String KEY_SCREEN_NAME;
    private static final IddScreenEventManager NULL_IMPL;
    private final WeakReference<Activity> mActivity;
    private IddScreenName mLaunchedFrom;
    private IddScreenName mScreenName;
    private boolean mShouldSendIddEvent = false;
    private boolean mIsConfigChange = false;
    private boolean mHasOverlayActivity = false;

    public interface Holder {
        IddScreenEventDelegate getIddScreenEventDelegate();
    }

    static {
        String str = IddScreenEventDelegate.class.getName() + ".";
        KEY_PREFIX = str;
        KEY_SCREEN_NAME = str + "screen_name";
        KEY_LAUNCHED_FROM = str + "launched_from";
        KEY_IS_CONFIG_CHANGE = str + "is_config_change";
        KEY_HAS_OVERLAY_ACTIVITY = str + "has_overlay_activity";
        NULL_IMPL = new IddScreenEventManager() { // from class: com.sonymobile.album.cinema.idd.event.IddScreenEventDelegate.1
            @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
            public void onContentShown(Integer num) {
            }

            @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
            public void onStartOverlayActivity() {
            }

            @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
            public void setLaunchedFrom(IddScreenName iddScreenName) {
            }

            @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
            public void setScreenName(IddScreenName iddScreenName) {
            }
        };
    }

    public static IddScreenEventManager get(Object obj) {
        IddScreenEventDelegate iddScreenEventDelegate = obj instanceof Holder ? ((Holder) obj).getIddScreenEventDelegate() : null;
        return iddScreenEventDelegate != null ? iddScreenEventDelegate : NULL_IMPL;
    }

    public IddScreenEventDelegate(Activity activity) {
        this.mActivity = new WeakReference<>(activity);
    }

    public void onCreate(Bundle bundle) {
        if (bundle != null) {
            this.mScreenName = (IddScreenName) bundle.getSerializable(KEY_SCREEN_NAME);
            this.mLaunchedFrom = (IddScreenName) bundle.getSerializable(KEY_LAUNCHED_FROM);
            this.mIsConfigChange = bundle.getBoolean(KEY_IS_CONFIG_CHANGE);
            this.mHasOverlayActivity = bundle.getBoolean(KEY_HAS_OVERLAY_ACTIVITY);
        }
    }

    public void onStart() {
        if (this.mHasOverlayActivity) {
            return;
        }
        onAliveToScreen();
    }

    public void onResume() {
        if (this.mHasOverlayActivity) {
            onAliveToScreen();
            if (this.mIsConfigChange) {
                return;
            }
            this.mHasOverlayActivity = false;
        }
    }

    private void onAliveToScreen() {
        this.mShouldSendIddEvent = !this.mIsConfigChange;
    }

    public void onSaveInstanceState(Bundle bundle) {
        Activity activity = this.mActivity.get();
        this.mIsConfigChange = activity != null && activity.isChangingConfigurations();
        bundle.putSerializable(KEY_SCREEN_NAME, this.mScreenName);
        bundle.putSerializable(KEY_LAUNCHED_FROM, this.mLaunchedFrom);
        bundle.putBoolean(KEY_IS_CONFIG_CHANGE, this.mIsConfigChange);
        bundle.putBoolean(KEY_HAS_OVERLAY_ACTIVITY, this.mHasOverlayActivity);
    }

    public void onPause() {
        if (this.mHasOverlayActivity) {
            onLeaveFromScreen();
        }
    }

    public void onStop() {
        if (this.mHasOverlayActivity) {
            return;
        }
        onLeaveFromScreen();
    }

    private void onLeaveFromScreen() {
        boolean z = false;
        this.mShouldSendIddEvent = false;
        Activity activity = this.mActivity.get();
        if (activity != null && activity.isChangingConfigurations()) {
            z = true;
        }
        this.mIsConfigChange = z;
    }

    @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
    public void onContentShown(Integer num) {
        if (this.mScreenName != null && this.mShouldSendIddEvent) {
            IddScreenEvent iddScreenEventM74to = IddScreenEvent.create().m74to(this.mScreenName);
            IddScreenName iddScreenName = this.mLaunchedFrom;
            if (iddScreenName != null) {
                iddScreenEventM74to.from(iddScreenName);
                this.mLaunchedFrom = null;
            }
            if (num != null) {
                iddScreenEventM74to.contentNum(num);
            }
            iddScreenEventM74to.send();
            this.mShouldSendIddEvent = false;
        }
    }

    @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
    public void setScreenName(IddScreenName iddScreenName) {
        this.mScreenName = iddScreenName;
    }

    @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
    public void setLaunchedFrom(IddScreenName iddScreenName) {
        if (this.mIsConfigChange) {
            return;
        }
        this.mLaunchedFrom = iddScreenName;
    }

    @Override // com.sonymobile.album.cinema.idd.event.IddScreenEventManager
    public void onStartOverlayActivity() {
        this.mHasOverlayActivity = true;
    }
}
