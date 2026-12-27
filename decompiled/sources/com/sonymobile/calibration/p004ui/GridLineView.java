package com.sonymobile.calibration.p004ui;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.View;
import com.sonymobile.calibration.lib.C0962R;

/* JADX INFO: loaded from: classes.dex */
public class GridLineView extends View {
    private final Rect mClipping;
    private float mColumns;
    private final Rect mFrame;
    private final Paint mPaint;
    private float mRows;

    public GridLineView(Context context) {
        this(context, null);
    }

    public GridLineView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public GridLineView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Paint paint = new Paint();
        this.mPaint = paint;
        this.mFrame = new Rect();
        this.mClipping = new Rect();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, C0962R.styleable.GridLineView);
        paint.setColor(typedArrayObtainStyledAttributes.getColor(C0962R.styleable.GridLineView_strokeColor, -1));
        paint.setStrokeWidth(typedArrayObtainStyledAttributes.getDimensionPixelSize(C0962R.styleable.GridLineView_strokeWidth, 1));
        paint.setStyle(Paint.Style.STROKE);
        this.mColumns = typedArrayObtainStyledAttributes.getInteger(C0962R.styleable.GridLineView_columns, 0);
        this.mRows = typedArrayObtainStyledAttributes.getInteger(C0962R.styleable.GridLineView_rows, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        this.mFrame.set(i, i2, i3, i4);
        this.mClipping.set(i, i2, i3, i4);
        this.mClipping.left += getPaddingLeft();
        this.mClipping.top += getPaddingTop();
        this.mClipping.right -= getPaddingRight();
        this.mClipping.bottom -= getPaddingBottom();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        canvas.clipRect(this.mClipping);
        for (int i = 1; i < this.mColumns; i++) {
            float fWidth = (this.mFrame.width() * i) / this.mColumns;
            canvas.drawLine(fWidth, this.mFrame.top, fWidth, this.mFrame.bottom, this.mPaint);
        }
        for (int i2 = 1; i2 < this.mRows; i2++) {
            float fHeight = (this.mFrame.height() * i2) / this.mRows;
            canvas.drawLine(this.mFrame.left, fHeight, this.mFrame.right, fHeight, this.mPaint);
        }
        canvas.restore();
    }

    public void setStrokeColor(int i) {
        this.mPaint.setColor(i);
        invalidate();
    }

    public void setStrokeWidth(int i) {
        this.mPaint.setStrokeWidth(i);
        invalidate();
    }

    public void setFraction(int i, int i2) {
        this.mColumns = i;
        this.mRows = i2;
        invalidate();
    }
}
