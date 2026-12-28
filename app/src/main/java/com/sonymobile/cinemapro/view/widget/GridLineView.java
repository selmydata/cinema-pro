package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;

import com.selmydata.cinemapro.R;

/** Sony 3x3-style composition grid, with original recovered dimensions and colour. */
public final class GridLineView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Rect frame = new Rect();
    private final Rect clipping = new Rect();
    private int columns = 3;
    private int rows = 3;

    public GridLineView(Context context) { this(context, null); }
    public GridLineView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public GridLineView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setWillNotDraw(false);
        int columnsId = context.getResources().getIdentifier("grid_line_fraction", "integer",
                context.getPackageName());
        if (columnsId != 0) columns = Math.max(1, context.getResources().getInteger(columnsId));
        int colorId = context.getResources().getIdentifier("grid_line_stroke_color", "color",
                context.getPackageName());
        paint.setColor(colorId == 0 ? 0x99FFFFFF : context.getColor(colorId));
        int widthId = context.getResources().getIdentifier("grid_line_stroke_width", "dimen",
                context.getPackageName());
        paint.setStrokeWidth(widthId == 0 ? 1f
                : context.getResources().getDimensionPixelSize(widthId));
        paint.setStyle(Paint.Style.STROKE);
    }

    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        frame.set(0, 0, w, h);
        clipping.set(getPaddingLeft(), getPaddingTop(), w - getPaddingRight(),
                h - getPaddingBottom());
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (columns < 2 && rows < 2) return;
        canvas.save();
        canvas.clipRect(clipping);
        for (int i = 1; i < columns; i++) {
            float x = frame.width() * i / (float) columns;
            canvas.drawLine(x, frame.top, x, frame.bottom, paint);
        }
        for (int i = 1; i < rows; i++) {
            float y = frame.height() * i / (float) rows;
            canvas.drawLine(frame.left, y, frame.right, y, paint);
        }
        canvas.restore();
    }

    public void setStrokeColor(int color) { paint.setColor(color); invalidate(); }
    public void setStrokeWidth(int width) { paint.setStrokeWidth(width); invalidate(); }
    public void setFraction(int columnCount, int rowCount) {
        columns = Math.max(1, columnCount);
        rows = Math.max(1, rowCount);
        invalidate();
    }
}
