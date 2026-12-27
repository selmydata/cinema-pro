package com.sonymobile.album.cinema.util;

import android.app.Activity;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public class ScapeModeHelper {
    private final Activity mActivity;
    private final DisplayManager.DisplayListener mDisplayListener;
    private final DisplayManager mDisplayManager;
    private int mDisplayOrientation;
    private ScapeModeChangeListener mScapeModeChangeListener;

    public interface ScapeModeChangeListener {
        void onScapeModeChanged();
    }

    public ScapeModeHelper(Activity activity) {
        DisplayManager.DisplayListener displayListener = new DisplayManager.DisplayListener() { // from class: com.sonymobile.album.cinema.util.ScapeModeHelper.1
            @Override // android.hardware.display.DisplayManager.DisplayListener
            public void onDisplayAdded(int i) {
            }

            @Override // android.hardware.display.DisplayManager.DisplayListener
            public void onDisplayRemoved(int i) {
            }

            @Override // android.hardware.display.DisplayManager.DisplayListener
            public void onDisplayChanged(int i) {
                int rotation = ScapeModeHelper.this.mActivity.getDisplay().getRotation();
                boolean z = ScapeModeHelper.this.mDisplayOrientation != rotation;
                ScapeModeHelper.this.mDisplayOrientation = rotation;
                if (!z || ScapeModeHelper.this.mScapeModeChangeListener == null) {
                    return;
                }
                ScapeModeHelper.this.mScapeModeChangeListener.onScapeModeChanged();
            }
        };
        this.mDisplayListener = displayListener;
        this.mActivity = activity;
        this.mDisplayOrientation = activity.getDisplay().getRotation();
        DisplayManager displayManager = (DisplayManager) activity.getSystemService("display");
        this.mDisplayManager = displayManager;
        displayManager.registerDisplayListener(displayListener, new Handler(Looper.getMainLooper()));
    }

    public void setScapeModeChangeListener(ScapeModeChangeListener scapeModeChangeListener) {
        this.mScapeModeChangeListener = scapeModeChangeListener;
    }

    public void destroy() {
        this.mScapeModeChangeListener = null;
        this.mDisplayManager.unregisterDisplayListener(this.mDisplayListener);
    }

    public int getCurrentDisplayOrientation() {
        return this.mDisplayOrientation;
    }
}
