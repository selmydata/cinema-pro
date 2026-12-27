package com.sonyericsson.album.video.player.subtitle;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.SurfaceHolder;
import com.sonyericsson.album.video.common.Logger;
import com.sonyericsson.album.video.common.SubtitleSetting;

/* JADX INFO: loaded from: classes.dex */
public class SubtitleRenderer implements ISubtitleRenderer {
    private final int mDensityDpi;
    private final SurfaceHolder mSurface;
    private final Paint mPaint = new Paint(2);
    private boolean mIsEnabled = true;

    public SubtitleRenderer(Context context, SurfaceHolder surfaceHolder) {
        if (context == null || surfaceHolder == null) {
            throw new IllegalArgumentException("there is null parameter");
        }
        this.mSurface = surfaceHolder;
        this.mDensityDpi = context.getResources().getConfiguration().densityDpi;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleRenderer
    public void enable(boolean z) {
        this.mIsEnabled = z;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleRenderer
    public boolean isEnabled() {
        return this.mIsEnabled;
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleRenderer
    public int render(SubtitleData subtitleData, int i, SubtitleSetting subtitleSetting) {
        if (subtitleData == null) {
            throw new IllegalArgumentException("data cannot be null!");
        }
        if (subtitleData.getStartTime() > i || i >= subtitleData.getStartTime() + subtitleData.getDuration()) {
            clear();
            return -1;
        }
        Canvas canvasLockCanvas = this.mSurface.lockCanvas();
        if (canvasLockCanvas == null) {
            Logger.m66e("Canvas is not available!");
            return -1;
        }
        try {
            canvasLockCanvas.setDensity(this.mDensityDpi);
            canvasLockCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
            SubtitleImageData subtitleImageData = subtitleData.getSubtitleImageData();
            if (this.mIsEnabled && subtitleImageData != null) {
                Bitmap bitmap = subtitleImageData.getBitmap();
                canvasLockCanvas.drawBitmap(bitmap, new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), new RectF(0.0f, 0.0f, canvasLockCanvas.getWidth(), canvasLockCanvas.getHeight()), this.mPaint);
            }
            return subtitleData.getStartTime() + subtitleData.getDuration();
        } finally {
            this.mSurface.unlockCanvasAndPost(canvasLockCanvas);
        }
    }

    @Override // com.sonyericsson.album.video.player.subtitle.ISubtitleRenderer
    public void clear() {
        Canvas canvasLockCanvas = this.mSurface.lockCanvas();
        if (canvasLockCanvas == null) {
            Logger.m66e("Canvas is not available!");
            return;
        }
        try {
            canvasLockCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
        } finally {
            this.mSurface.unlockCanvasAndPost(canvasLockCanvas);
        }
    }
}
