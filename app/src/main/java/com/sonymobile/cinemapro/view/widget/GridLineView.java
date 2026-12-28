package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;

import com.selmydata.cinemapro.R;

/** Thirds grid drawn only inside the active camera picture, not the letterbox area. */
public final class GridLineView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Rect frame = new Rect();
    private final Rect clipping = new Rect();
    private int columns = 3;
    private int rows = 3;
    private float aspectRatio = 21f / 9f;

    public GridLineView(Context context) { this(context, null); }
    public GridLineView(Context context, AttributeSet attrs) { this(context, attrs, 0); }

    public GridLineView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setWillNotDraw(false);
        int columnsId = context.getResources().getIdentifier(
                "grid_line_fraction", "integer", context.getPackageName());
        if (columnsId != 0) columns = Math.max(1, context.getResources().getInteger(columnsId));
        rows = columns;
        int colorId = context.getResources().getIdentifier(
                "grid_line_stroke_color", "color", context.getPackageName());
        paint.setColor(colorId == 0 ? 0x99FFFFFF : context.getColor(colorId));
        int widthId = context.getResources().getIdentifier(
                "grid_line_stroke_width", "dimen", context.getPackageName());
        paint.setStrokeWidth(widthId == 0 ? 1f
                : context.getResources().getDimensionPixelSize(widthId));
        paint.setStyle(Paint.Style.STROKE);
    }

    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        rebuildGeometry(w, h);
    }

    private void rebuildGeometry(int width, int height) {
        clipping.set(getPaddingLeft(), getPaddingTop(),
                Math.max(getPaddingLeft(), width - getPaddingRight()),
                Math.max(getPaddingTop(), height - getPaddingBottom()));
        frame.set(clipping);
        if (frame.isEmpty() || aspectRatio <= 0f) return;
        float boundsRatio = frame.width() / (float) frame.height();
        float fittedWidth = boundsRatio > aspectRatio
                ? frame.height() * aspectRatio : frame.width();
        float fittedHeight = boundsRatio > aspectRatio
                ? frame.height() : frame.width() / aspectRatio;
        int left = Math.round(frame.exactCenterX() - fittedWidth / 2f);
        int top = Math.round(frame.exactCenterY() - fittedHeight / 2f);
        int right = Math.round(frame.exactCenterX() + fittedWidth / 2f);
        int bottom = Math.round(frame.exactCenterY() + fittedHeight / 2f);
        frame.set(left, top, right, bottom);
        invalidate();
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (columns < 2 && rows < 2 || frame.isEmpty()) return;
        canvas.save();
        canvas.clipRect(clipping);
        for (int i = 1; i < columns; i++) {
            float x = frame.left + frame.width() * i / (float) columns;
            canvas.drawLine(x, frame.top, x, frame.bottom, paint);
        }
        for (int i = 1; i < rows; i++) {
            float y = frame.top + frame.height() * i / (float) rows;
            canvas.drawLine(frame.left, y, frame.right, y, paint);
        }
        canvas.restore();
    }

    public void setStrokeColor(int color) { paint.setColor(color); invalidate(); }
    public void setStrokeWidth(int width) {
        paint.setStrokeWidth(Math.max(1, width));
        invalidate();
    }

    public void setFraction(int columnCount, int rowCount) {
        columns = Math.max(1, columnCount);
        rows = Math.max(1, rowCount);
        invalidate();
    }

    public void setAspectRatio(float ratio) {
        if (ratio <= 0f || Float.isNaN(ratio) || Float.isInfinite(ratio)) return;
        aspectRatio = ratio;
        rebuildGeometry(getWidth(), getHeight());
    }
}