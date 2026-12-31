package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import android.view.View;

/** Touch AF overlay with the same square focus marker interaction as Sony's view. */
public final class TouchAutoFocusView extends FrameLayout {
    public interface PreviewTouchListener {
        void onTouch(Rect rect);
    }

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Paint markerPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private boolean autoFocus;
    private Rect focusRect;
    private PreviewTouchListener listener;
    private int previewWidth;
    private int previewHeight;
    private final Runnable removeMarker = () -> {
        focusRect = null;
        invalidate();
    };

    public TouchAutoFocusView(Context context) { this(context, null); }
    public TouchAutoFocusView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public TouchAutoFocusView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        if (attrs != null) {
            autoFocus = attrs.getAttributeBooleanValue(
                    "http://schemas.android.com/apk/res-auto", "autoFocus", false);
        }
        markerPaint.setColor(0xFFF5F5F5);
        markerPaint.setStyle(Paint.Style.STROKE);
        markerPaint.setStrokeWidth(Math.max(2f, getResources().getDisplayMetrics().density * 1.5f));
        setWillNotDraw(false);
        setClickable(true);
    }

    public void setCallback(PreviewTouchListener callback) { listener = callback; }

    public void setPreviewSize(int width, int height) {
        previewWidth = width;
        previewHeight = height;
    }

    public void setLockFocusImage(boolean locked) {
        if (locked && focusRect != null) {
            markerPaint.setColor(0xFFFFB000);
            invalidate();
            handler.removeCallbacks(removeMarker);
            handler.postDelayed(removeMarker, 1000L);
        } else {
            removeChild();
        }
    }

    public void removeChild() {
        handler.removeCallbacks(removeMarker);
        focusRect = null;
        markerPaint.setColor(0xFFF5F5F5);
        invalidate();
    }

    @Override protected void onDetachedFromWindow() {
        handler.removeCallbacks(removeMarker);
        focusRect = null;
        super.onDetachedFromWindow();
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_UP
                || event.getActionMasked() == MotionEvent.ACTION_POINTER_UP) {
            int x = Math.round(event.getX());
            int y = Math.round(event.getY());
            if (focusRect != null && autoFocus && focusRect.contains(x, y)) {
                removeChild();
                if (listener != null) listener.onTouch(null);
                return true;
            }
            int side;
            if (autoFocus && previewWidth > 0) {
                side = Math.max(48, previewWidth / 6);
            } else {
                side = Math.round(72 * getResources().getDisplayMetrics().density);
            }
            int half = side / 2;
            x = Math.max(half, Math.min(getWidth() - half, x));
            y = Math.max(half, Math.min(getHeight() - half, y));
            focusRect = new Rect(x - half, y - half, x + half, y + half);
            markerPaint.setColor(0xFFF5F5F5);
            invalidate();
            if (listener != null) listener.onTouch(new Rect(focusRect));
            handler.removeCallbacks(removeMarker);
            handler.postDelayed(removeMarker, 1800L);
        }
        return true;
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (focusRect == null) return;
        canvas.drawRect(focusRect, markerPaint);
        float cx = focusRect.exactCenterX();
        float cy = focusRect.exactCenterY();
        float gap = 5f * getResources().getDisplayMetrics().density;
        float arm = 9f * getResources().getDisplayMetrics().density;
        canvas.drawLine(cx - arm, cy, cx - gap, cy, markerPaint);
        canvas.drawLine(cx + gap, cy, cx + arm, cy, markerPaint);
        canvas.drawLine(cx, cy - arm, cx, cy - gap, markerPaint);
        canvas.drawLine(cx, cy + gap, cx, cy + arm, markerPaint);
    }
}
