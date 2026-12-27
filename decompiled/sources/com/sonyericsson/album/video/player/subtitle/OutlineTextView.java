package com.sonyericsson.album.video.player.subtitle;

import android.content.Context;
import android.graphics.Canvas;
import androidx.appcompat.widget.AppCompatTextView;

/* JADX INFO: loaded from: classes.dex */
public class OutlineTextView extends AppCompatTextView {
    private static final int OUTLINED_TEXT_DRAW_TIMES = 5;
    private int mColor;
    private boolean mIsOutline;
    private float mThickness;

    public OutlineTextView(Context context) {
        super(context);
    }

    void setOutlineEnable(boolean z) {
        this.mIsOutline = z;
    }

    void setOutlineParam(float f, int i) {
        this.mThickness = f;
        this.mColor = i;
    }

    @Override // android.widget.TextView, android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        float shadowRadius = getShadowRadius();
        float shadowDx = getShadowDx();
        float shadowDy = getShadowDy();
        int shadowColor = getShadowColor();
        if (this.mIsOutline) {
            setShadowLayer(this.mThickness, 0.0f, 0.0f, this.mColor);
            i = 5;
        } else {
            i = 1;
        }
        for (int i2 = 0; i2 < i; i2++) {
            super.onDraw(canvas);
        }
        if (this.mIsOutline) {
            setShadowLayer(shadowRadius, shadowDx, shadowDy, shadowColor);
        }
    }
}
