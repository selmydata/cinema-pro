package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.util.AttributeSet;
import android.view.TextureView;
import android.view.View;

import java.util.Arrays;

/** Lightweight live luminance histogram sampled from the visible Camera2 preview. */
public final class HistogramView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float[] bins = new float[64];
    private final Path path = new Path();
    private TextureView source;
    private boolean sampling;
    private final Runnable sample = new Runnable() {
        @Override public void run() {
            if (!sampling || source == null || !isShown()) return;
            Bitmap frame = null;
            try {
                if (source.isAvailable()) frame = source.getBitmap(96, 54);
                if (frame != null) {
                    Arrays.fill(bins, 0f);
                    int[] pixels = new int[96 * 54];
                    frame.getPixels(pixels, 0, 96, 0, 0, 96, 54);
                    for (int pixel : pixels) {
                        int r = (pixel >> 16) & 0xff;
                        int g = (pixel >> 8) & 0xff;
                        int b = pixel & 0xff;
                        int y = (r * 54 + g * 183 + b * 19) >> 8;
                        bins[Math.min(63, y >> 2)]++;
                    }
                    float max = 1f;
                    for (float bin : bins) max = Math.max(max, bin);
                    for (int i = 0; i < bins.length; i++) bins[i] /= max;
                    invalidate();
                }
            } catch (RuntimeException ignored) {
            } finally {
                if (frame != null && !frame.isRecycled()) frame.recycle();
            }
            postDelayed(this, 750L);
        }
    };

    public HistogramView(Context context) { this(context, null); }
    public HistogramView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public HistogramView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, getResources().getDisplayMetrics().density));
        paint.setColor(0xFFD9E0E5);
        setWillNotDraw(false);
    }

    public void setPreviewSource(TextureView texture) {
        source = texture;
        updateSampling();
    }

    @Override protected void onVisibilityChanged(View changedView, int visibility) {
        super.onVisibilityChanged(changedView, visibility);
        updateSampling();
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        updateSampling();
    }

    @Override protected void onDetachedFromWindow() {
        sampling = false;
        removeCallbacks(sample);
        super.onDetachedFromWindow();
    }

    private void updateSampling() {
        boolean shouldSample = source != null && isShown() && getVisibility() == VISIBLE;
        if (shouldSample && !sampling) {
            sampling = true;
            removeCallbacks(sample);
            post(sample);
        } else if (!shouldSample && sampling) {
            sampling = false;
            removeCallbacks(sample);
        }
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float left = getPaddingLeft();
        float top = getPaddingTop();
        float width = getWidth() - left - getPaddingRight();
        float height = getHeight() - top - getPaddingBottom();
        if (width <= 0 || height <= 0) return;
        paint.setStyle(Paint.Style.STROKE);
        paint.setColor(0x66888888);
        canvas.drawRect(left, top, left + width, top + height, paint);
        path.reset();
        for (int i = 0; i < bins.length; i++) {
            float x = left + width * i / (bins.length - 1f);
            float y = top + height - bins[i] * (height - 3f);
            if (i == 0) path.moveTo(x, y); else path.lineTo(x, y);
        }
        paint.setColor(0xFFE5E5E5);
        paint.setStyle(Paint.Style.STROKE);
        canvas.drawPath(path, paint);
    }
}
