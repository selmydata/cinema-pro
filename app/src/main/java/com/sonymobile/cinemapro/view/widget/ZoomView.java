package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;

import java.util.Locale;

/** Compact vertical zoom rail for the recovered Cinema Pro viewfinder. */
public final class ZoomView extends View {
    public interface OnZoomChangedListener {
        void onZoomChanged(float ratio);
    }

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF track = new RectF();
    private final RectF bounds = new RectF();
    private final android.graphics.Typeface zoomTypeface =
            android.graphics.Typeface.create("sans-serif-medium", android.graphics.Typeface.NORMAL);
    private float minZoom = 1f;
    private float maxZoom = 1f;
    private float currentZoom = 1f;
    private OnZoomChangedListener listener;

    public ZoomView(Context context) { this(context, null); }
    public ZoomView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public ZoomView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setClickable(true);
        setFocusable(true);
    }

    public void setRange(float minimum, float maximum) {
        minZoom = Math.max(0.1f, minimum);
        maxZoom = Math.max(minZoom, maximum);
        currentZoom = Math.max(minZoom, Math.min(maxZoom, currentZoom));
        invalidate();
    }

    public void setZoomRatio(float ratio) {
        currentZoom = Math.max(minZoom, Math.min(maxZoom, ratio));
        invalidate();
    }

    public float getZoomRatio() { return currentZoom; }

    public void setOnZoomChangedListener(OnZoomChangedListener value) {
        listener = value;
    }

    @Override protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        int width = Math.round(42 * getResources().getDisplayMetrics().density);
        int height = Math.round(220 * getResources().getDisplayMetrics().density);
        setMeasuredDimension(resolveSize(width, widthMeasureSpec),
                resolveSize(height, heightMeasureSpec));
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float density = getResources().getDisplayMetrics().density;
        float cx = getWidth() / 2f;
        float top = getPaddingTop() + 12 * density;
        float bottom = getHeight() - getPaddingBottom() - 12 * density;
        float rail = Math.max(1f, 3f * density);
        track.set(cx - rail / 2f, top, cx + rail / 2f, bottom);

        paint.setStyle(Paint.Style.FILL);
        paint.setColor(0x88000000);
        bounds.set(0, 0, getWidth(), getHeight());
        canvas.drawRoundRect(bounds, 9 * density, 9 * density, paint);

        paint.setColor(0x99EEEEEE);
        canvas.drawRoundRect(track, rail, rail, paint);
        paint.setTextSize(9f * density);
        paint.setTextAlign(Paint.Align.CENTER);
        paint.setColor(0xFFFFFFFF);

        for (int step = 1; step <= (int) Math.floor(maxZoom); step++) {
            float y = bottom - ((step - minZoom) / Math.max(0.001f, maxZoom - minZoom))
                    * (bottom - top);
            if (y < top - 1 || y > bottom + 1) continue;
            canvas.drawLine(cx - 5 * density, y, cx + 5 * density, y, paint);
            if (step <= 4 || step == (int) Math.floor(maxZoom)) {
                canvas.drawText(step + "×", cx, y - 5 * density, paint);
            }
        }

        float markerY = bottom - ((currentZoom - minZoom)
                / Math.max(0.001f, maxZoom - minZoom)) * (bottom - top);
        paint.setColor(0xFFFFAA00);
        canvas.drawCircle(cx, markerY, 6 * density, paint);
        paint.setColor(0xFFFFFFFF);
        paint.setTypeface(zoomTypeface);
        canvas.drawText(String.format(Locale.US, "%.1f×", currentZoom),
                cx, getHeight() - 2 * density, paint);
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN
                || event.getActionMasked() == MotionEvent.ACTION_MOVE
                || event.getActionMasked() == MotionEvent.ACTION_UP) {
            float top = getPaddingTop() + 12f * getResources().getDisplayMetrics().density;
            float bottom = getHeight() - getPaddingBottom()
                    - 12f * getResources().getDisplayMetrics().density;
            float progress = 1f - Math.max(0f, Math.min(1f,
                    (event.getY() - top) / Math.max(1f, bottom - top)));
            float ratio = minZoom + progress * (maxZoom - minZoom);
            currentZoom = Math.max(minZoom, Math.min(maxZoom, ratio));
            invalidate();
            if (listener != null) listener.onZoomChanged(currentZoom);
            performClick();
            return true;
        }
        return super.onTouchEvent(event);
    }

    @Override public boolean performClick() {
        super.performClick();
        return true;
    }
}
