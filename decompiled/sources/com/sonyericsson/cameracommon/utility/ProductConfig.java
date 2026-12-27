package com.sonyericsson.cameracommon.utility;

import android.content.Context;
import android.graphics.Rect;
import com.sonyericsson.album.video.common.WindowUtils;

/* JADX INFO: loaded from: classes.dex */
public class ProductConfig {
    public static final String TAG = "ProductConfig";

    private ProductConfig() {
    }

    public static int getMountAngle(Context context) {
        int rotation = context.getDisplay().getRotation();
        int i = 0;
        if (rotation != 0) {
            if (rotation == 1) {
                i = 270;
            } else if (rotation == 2) {
                i = 180;
            } else if (rotation == 3) {
                i = 90;
            }
        }
        Rect displayRectSize = WindowUtils.getDisplayRectSize(context);
        return displayRectSize.width() > displayRectSize.height() ? i : i + 270;
    }
}
