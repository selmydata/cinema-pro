package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.BatteryManager;
import android.util.AttributeSet;
import android.widget.TextView;

/** Battery status field using Android's system battery broadcast. */
public final class BatteryTextView extends TextView {
    public BatteryTextView(Context context) { this(context, null); }
    public BatteryTextView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public BatteryTextView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        updateFromStickyIntent(context.registerReceiver(null,
                new IntentFilter(Intent.ACTION_BATTERY_CHANGED)));
    }

    public void updateFromStickyIntent(Intent battery) {
        if (battery == null) {
            setText("—");
            return;
        }
        int level = battery.getIntExtra(BatteryManager.EXTRA_LEVEL, -1);
        int scale = battery.getIntExtra(BatteryManager.EXTRA_SCALE, 100);
        if (level < 0 || scale <= 0) {
            setText("—");
            return;
        }
        setText(Math.max(0, Math.min(100, Math.round(level * 100f / scale))) + "%");
    }
}
