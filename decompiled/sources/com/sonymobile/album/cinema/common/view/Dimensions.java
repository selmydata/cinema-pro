package com.sonymobile.album.cinema.common.view;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class Dimensions {
    private static float sDensity;

    public static void initialize(Context context) {
        sDensity = context.getResources().getDisplayMetrics().density;
    }

    private Dimensions() {
    }

    /* JADX INFO: renamed from: px */
    public static int m73px(float f) {
        return (int) Math.ceil(f);
    }

    public static int pxOffset(float f) {
        return (int) Math.floor(f);
    }

    /* JADX INFO: renamed from: dp */
    public static int m72dp(float f) {
        return m73px(f * sDensity);
    }
}
