package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.selmydata.cinemapro.R;

/** Sony two-channel audio meter driven by MediaRecorder's sampled input amplitude. */
public final class AudioLevelWidget extends FrameLayout {
    private final View[][] gauges = new View[2][16];

    public AudioLevelWidget(Context context) { this(context, null); }
    public AudioLevelWidget(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public AudioLevelWidget(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        LayoutInflater.from(context).inflate(R.layout.widget_audio_level, this, true);
        bindRow(0, R.id.audio_level_gauge1, R.id.audio_level_gauge16);
        bindRow(1, R.id.audio_level_2_gauge1, R.id.audio_level_2_gauge16);
    }

    private void bindRow(int row, int firstId, int lastId) {
        int[] ids = row == 0 ? new int[]{
                R.id.audio_level_gauge1,R.id.audio_level_gauge2,R.id.audio_level_gauge3,
                R.id.audio_level_gauge4,R.id.audio_level_gauge5,R.id.audio_level_gauge6,
                R.id.audio_level_gauge7,R.id.audio_level_gauge8,R.id.audio_level_gauge9,
                R.id.audio_level_gauge10,R.id.audio_level_gauge11,R.id.audio_level_gauge12,
                R.id.audio_level_gauge13,R.id.audio_level_gauge14,R.id.audio_level_gauge15,
                R.id.audio_level_gauge16} : new int[]{
                R.id.audio_level_2_gauge1,R.id.audio_level_2_gauge2,R.id.audio_level_2_gauge3,
                R.id.audio_level_2_gauge4,R.id.audio_level_2_gauge5,R.id.audio_level_2_gauge6,
                R.id.audio_level_2_gauge7,R.id.audio_level_2_gauge8,R.id.audio_level_2_gauge9,
                R.id.audio_level_2_gauge10,R.id.audio_level_2_gauge11,R.id.audio_level_2_gauge12,
                R.id.audio_level_2_gauge13,R.id.audio_level_2_gauge14,R.id.audio_level_2_gauge15,
                R.id.audio_level_2_gauge16};
        for (int i=0;i<16;i++) {
            View wrapper=findViewById(ids[i]);
            gauges[row][i]=wrapper==null?null:wrapper.findViewById(R.id.gauge);
        }
    }

    public void setAudioLevel(float normalized) {
        int lit = Math.max(0, Math.min(16, Math.round(normalized * 16f)));
        for (int row=0;row<2;row++) for (int i=0;i<16;i++) {
            View gauge=gauges[row][i];
            if(gauge!=null) gauge.setAlpha(i<lit?1f:0.17f);
        }
    }

    public void clearAudioLevel() { setAudioLevel(0f); }
}
