package com.sonyericsson.album.common.util;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Rect;
import android.view.WindowManager;

/* JADX INFO: loaded from: classes.dex */
public enum DeviceType {
    PHONE,
    TABLET;

    private static final int BASE_DPI = 160;
    private static final int DP_TABLET_7_INCH = 600;

    public static DeviceType fromConfiguration(Configuration configuration) {
        if (configuration.smallestScreenWidthDp >= 600) {
            return TABLET;
        }
        return PHONE;
    }

    public static boolean isTablet(WindowManager windowManager, Context context) {
        Rect bounds = windowManager.getCurrentWindowMetrics().getBounds();
        return ((int) (((float) Math.min(bounds.width(), bounds.height())) / (((float) context.getResources().getConfiguration().densityDpi) / 160.0f))) >= 600;
    }
}
