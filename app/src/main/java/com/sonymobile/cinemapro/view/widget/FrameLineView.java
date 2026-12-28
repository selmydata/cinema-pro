package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;

import com.selmydata.cinemapro.R;

/** Sony framing guide: 21:9 frame box with centre crosshair and clear centre disc. */
public final class FrameLineView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Rect frame = new Rect();
    private final Rect clipping = new Rect();
    private final Path innerCircle = new Path();
    private final Path outerCircle = new Path();
    private float aspectRatio = 21f / 9f;
    private int innerRadius;
    private int outerRadius;
    private int strokeWidth = 2;

    public FrameLineView(Context context) { this(context, null); }
    public FrameLineView(Context context, AttributeSet attrs) { this(context, attrs, 0); }
    public FrameLineView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setWillNotDraw(false);
        aspectRatio = getDimenInteger(context, "frame_line_aspect_ratio", 233);
        if (aspectRatio > 10f) aspectRatio /= 100f;
        innerRadius = getDimen(context, "frame_line_center_inner_radius", 9);
        outerRadius = getDimen(context, "frame_line_center_outer_radius", 22);
        strokeWidth = getDimen(context, "frame_line_stroke_width", 2);
        paint.setColor(getColor(context, "frame_line_stroke_color", 0x99FFFFFF));
        paint.setStrokeWidth(strokeWidth);
        paint.setStyle(Paint.Style.STROKE);
    }

    private static int getDimen(Context c, String name, int fallbackDp) {
        int id = c.getResources().getIdentifier(name, "dimen", c.getPackageName());
        return id == 0 ? Math.round(fallbackDp * c.getResources().getDisplayMetrics().density)
                : c.getResources().getDimensionPixelSize(id);
    }

    private static float getDimenInteger(Context c, String name, int fallback) {
        int id = c.getResources().getIdentifier(name, "integer", c.getPackageName());
        if (id == 0) return fallback / 100f;

        TypedValue value = new TypedValue();
        c.getResources().getValue(id, value, true);
        // The recovered Sony resource stores a floating-point ratio despite
        // being declared as an integer. Resources.getInteger() rejects TYPE_FLOAT.
        if (value.type == TypedValue.TYPE_FLOAT) return value.getFloat();
        if (value.type >= TypedValue.TYPE_FIRST_INT && value.type <= TypedValue.TYPE_LAST_INT) {
            return value.data / 100f;
        }
        return fallback / 100f;
    }

    private static int getColor(Context c, String name, int fallback) {
        int id = c.getResources().getIdentifier(name, "color", c.getPackageName());
        return id == 0 ? fallback : c.getColor(id);
    }

    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        frame.set(getPaddingLeft(), getPaddingTop(), w - getPaddingRight(), h - getPaddingBottom());
        if (frame.width() <= 0 || frame.height() <= 0) return;
        float viewAspect = (float) frame.width() / frame.height();
        if (viewAspect > aspectRatio) {
            int inset = (frame.width() - (int) (frame.height() * aspectRatio)) / 2;
            frame.left += inset;
            frame.right -= inset;
        } else {
            int inset = (frame.height() - (int) (frame.width() / aspectRatio)) / 2;
            frame.top += inset;
            frame.bottom -= inset;
        }
        clipping.set(getPaddingLeft(), getPaddingTop(), w - getPaddingRight(), h - getPaddingBottom());
        innerCircle.reset();
        innerCircle.addCircle(frame.exactCenterX(), frame.exactCenterY(), innerRadius, Path.Direction.CW);
        outerCircle.reset();
        outerCircle.addCircle(frame.exactCenterX(), frame.exactCenterY(), outerRadius, Path.Direction.CW);
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (frame.isEmpty()) return;
        canvas.save();
        canvas.clipRect(clipping);
        canvas.drawRect(frame, paint);
        canvas.restore();

        canvas.save();
        canvas.clipOutPath(innerCircle);
        canvas.clipPath(outerCircle);
        canvas.drawLine(frame.left, frame.exactCenterY(), frame.right, frame.exactCenterY(), paint);
        canvas.drawLine(frame.exactCenterX(), frame.top, frame.exactCenterX(), frame.bottom, paint);
        canvas.restore();
    }

    public void setStrokeColor(int color) { paint.setColor(color); invalidate(); }
    public void setStrokeWidth(int width) { strokeWidth = width; paint.setStrokeWidth(width); requestLayout(); }
    public void setAspectRatio(float ratio) { aspectRatio = Math.max(0.1f, ratio); requestLayout(); }
    public void setInnerRadius(int radius) { innerRadius = Math.max(0, radius); requestLayout(); }
    public void setOuterRadius(int radius) { outerRadius = Math.max(innerRadius, radius); requestLayout(); }
}
