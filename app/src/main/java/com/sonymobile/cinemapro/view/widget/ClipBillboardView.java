package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import com.selmydata.cinemapro.R;

/** Displays the recovered clip billboard frame; clip loading is added separately. */
public class ClipBillboardView extends LinearLayout {
    public ClipBillboardView(Context context) { this(context, null); }
    public ClipBillboardView(Context context, AttributeSet attrs) {
        this(context, attrs, 0);
    }
    public ClipBillboardView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        LayoutInflater.from(context).inflate(R.layout.view_clip_billbord, this, true);
    }
}
