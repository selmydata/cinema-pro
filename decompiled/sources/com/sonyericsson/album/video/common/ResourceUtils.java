package com.sonyericsson.album.video.common;

import android.content.Context;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public class ResourceUtils {
    private ResourceUtils() {
    }

    public static Drawable getDrawable(Context context, int i) {
        if (DeviceProperty.isLollipopOrLater()) {
            return getDrawableForLollipopOrLater(context, i);
        }
        return context.getResources().getDrawable(i);
    }

    private static Drawable getDrawableForLollipopOrLater(Context context, int i) {
        return context.getDrawable(i);
    }

    public static int getColor(Context context, int i) {
        if (DeviceProperty.isMOrLater()) {
            return MAPIWrapper.getColor(context, i);
        }
        return context.getResources().getColor(i);
    }
}
