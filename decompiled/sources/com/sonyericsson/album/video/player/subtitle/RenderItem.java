package com.sonyericsson.album.video.player.subtitle;

import android.graphics.RectF;
import com.sonyericsson.album.video.player.subtitle.model.Style;

/* JADX INFO: loaded from: classes.dex */
class RenderItem {
    private final Style.RenderParams mParam;
    private final RectF mRect;
    private final String mText;

    RenderItem(String str, RectF rectF, Style.RenderParams renderParams) {
        if (str == null) {
            throw new IllegalArgumentException("String must not be null.");
        }
        if (rectF == null) {
            throw new IllegalArgumentException("RectF must not be null.");
        }
        if (renderParams == null) {
            throw new IllegalArgumentException("RenderParams must not be null.");
        }
        this.mText = str;
        this.mRect = rectF;
        this.mParam = renderParams;
    }

    String getText() {
        return this.mText;
    }

    RectF getRect() {
        return this.mRect;
    }

    Style.RenderParams getRenderParams() {
        return this.mParam;
    }
}
