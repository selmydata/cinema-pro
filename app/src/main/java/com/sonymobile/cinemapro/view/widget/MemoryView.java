package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.os.Environment;
import android.os.StatFs;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.selmydata.cinemapro.R;

import java.text.DecimalFormat;

/** Sony memory strip backed by the port's actual app-private clip storage. */
public final class MemoryView extends LinearLayout {
    private TextView value;

    public MemoryView(Context context) { this(context, null); }
    public MemoryView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public MemoryView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setOrientation(VERTICAL);
        LayoutInflater.from(context).inflate(R.layout.view_storage_info, this, true);
    }

    @Override protected void onFinishInflate() {
        super.onFinishInflate();
        value = findViewById(R.id.remaining_memory_value);
        updateAvailableSpace();
    }

    public void updateAvailableSpace() {
        if (value == null) return;
        try {
            java.io.File directory = getContext().getExternalFilesDir(Environment.DIRECTORY_MOVIES);
            if (directory == null) {
                value.setText("—");
                return;
            }
            StatFs stats = new StatFs(directory.getAbsolutePath());
            long bytes = stats.getAvailableBytes();
            value.setText(formatBytes(bytes));
        } catch (RuntimeException e) {
            value.setText("—");
        }
    }

    private static String formatBytes(long bytes) {
        double gb = bytes / (1024d * 1024d * 1024d);
        if (gb >= 1d) return new DecimalFormat("0.0").format(gb) + " GB";
        return new DecimalFormat("0").format(bytes / (1024d * 1024d)) + " MB";
    }
}
