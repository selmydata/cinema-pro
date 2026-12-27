package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.FrameLayout;
import com.selmydata.cinemapro.R;

/** Hosts Sony's recovered audio-meter layout without the proprietary audio service. */
public class AudioLevelWidget extends FrameLayout {
    public AudioLevelWidget(Context context) { this(context, null); }
    public AudioLevelWidget(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }
    public AudioLevelWidget(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        LayoutInflater.from(context).inflate(R.layout.widget_audio_level, this, true);
    }
}
