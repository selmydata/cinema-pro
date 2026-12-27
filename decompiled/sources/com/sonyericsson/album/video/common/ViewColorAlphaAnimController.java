package com.sonyericsson.album.video.common;

import android.graphics.drawable.ColorDrawable;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class ViewColorAlphaAnimController {
    private static final int COLORIZE_ANIM_FADE_IN_DURATION = 500;
    private static final int COLORIZE_ANIM_FADE_OUT_DURATION = 250;
    private final Runnable mAlphaAnimEndAction = new Runnable() { // from class: com.sonyericsson.album.video.common.ViewColorAlphaAnimController.1
        @Override // java.lang.Runnable
        public void run() {
            if (ViewColorAlphaAnimController.this.mAnimInfo != null && ViewColorAlphaAnimController.this.mAnimInfo.mIsSetColorAfterAnim) {
                ViewColorAlphaAnimController.this.mColorDrawable.setColor(ViewColorAlphaAnimController.this.mAnimInfo.mColor);
            }
            ViewColorAlphaAnimController.this.mAnimInfo = null;
        }
    };
    private AlphaAnimInfo mAnimInfo;
    private final ColorDrawable mColorDrawable;
    private boolean mIsColorized;
    private final View mView;

    public ViewColorAlphaAnimController(View view) {
        if (view == null) {
            throw new IllegalArgumentException("view should not be null.");
        }
        this.mView = view;
        ColorDrawable colorDrawable = new ColorDrawable();
        this.mColorDrawable = colorDrawable;
        view.setBackground(colorDrawable);
    }

    public void setColorAndAlphaAnim(boolean z, int i) {
        setColorAndAlphaAnim(z, i, true);
    }

    public void setColorAndAlphaAnim(boolean z, int i, boolean z2) {
        float f;
        float alpha = 1.0f;
        if (z && !this.mIsColorized) {
            f = 1.0f;
            alpha = 0.0f;
        } else if (z || !this.mIsColorized) {
            alpha = -1.0f;
            f = -1.0f;
        } else {
            f = 0.0f;
        }
        if (alpha >= 0.0f && f >= 0.0f) {
            this.mView.animate().cancel();
            if (this.mAnimInfo != null) {
                alpha = this.mView.getAlpha();
            }
            this.mAnimInfo = new AlphaAnimInfo(!z, i);
            this.mView.setAlpha(alpha);
            if (z2) {
                this.mView.animate().alpha(f).setDuration(z ? 500 : 250).withEndAction(this.mAlphaAnimEndAction).start();
            }
        }
        if (z) {
            this.mColorDrawable.setColor(i);
        }
        this.mIsColorized = z;
    }

    public void cancel() {
        if (this.mAnimInfo != null) {
            this.mView.animate().cancel();
            this.mAlphaAnimEndAction.run();
            this.mAnimInfo = null;
        }
    }

    private static class AlphaAnimInfo {
        private int mColor;
        private boolean mIsSetColorAfterAnim;

        AlphaAnimInfo(boolean z, int i) {
            this.mIsSetColorAfterAnim = z;
            this.mColor = i;
        }
    }
}
