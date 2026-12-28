package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;

/** Splash host shim; the recovered activity animation is not required by the port. */
public class SplashScreen extends FrameLayout {
    public SplashScreen(Context context) { this(context, null); }
    public SplashScreen(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }
    public SplashScreen(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setVisibility(View.GONE);
    }
}
