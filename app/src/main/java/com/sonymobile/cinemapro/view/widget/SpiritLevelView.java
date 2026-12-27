package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;

public class SpiritLevelView extends LinearLayout {
    public SpiritLevelView(Context context) { super(context); }
    public SpiritLevelView(Context context, AttributeSet attrs) { super(context, attrs); }
    public SpiritLevelView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
    }

    public static class TiltAngleView extends View {
        public TiltAngleView(Context context) { super(context); }
        public TiltAngleView(Context context, AttributeSet attrs) { super(context, attrs); }
        public TiltAngleView(Context context, AttributeSet attrs, int defStyleAttr) {
            super(context, attrs, defStyleAttr);
        }
    }
}
