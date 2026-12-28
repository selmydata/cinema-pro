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

/** Aspect-aware composition frame constrained to the actual camera picture area. */
public final class FrameLineView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Rect contentBounds = new Rect();
    private final Rect frame = new Rect();
    private final Rect clipping = new Rect();
    private final Path innerCircle = new Path();
    private final Path outerCircle = new Path();

    private float contentAspectRatio = 21f / 9f;
    private float aspectRatio = 16f / 9f;
    private int innerRadius;
    private int outerRadius;
    private int strokeWidth = 2;

    public FrameLineView(Context context) { this(context, null); }
    public FrameLineView(Context context, AttributeSet attrs) { this(context, attrs, 0); }

    public FrameLineView(Context context, AttributeSet attrs, int defStyleAttr) {
        super(context, attrs, defStyleAttr);
        setWillNotDraw(false);

        float recoveredRatio = getDimenInteger(context, "frame_line_aspect_ratio", 233);
        if (recoveredRatio > 10f) recoveredRatio /= 100f;
        // Sony stores height/width; this class consistently uses width/height.
        if (recoveredRatio > 0f && recoveredRatio < 1f) recoveredRatio = 1f / recoveredRatio;
        if (recoveredRatio > 0f) contentAspectRatio = recoveredRatio;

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
        rebuildGeometry(w, h);
    }

    private void rebuildGeometry(int width, int height) {
        int left = getPaddingLeft();
        int top = getPaddingTop();
        int right = Math.max(left, width - getPaddingRight());
        int bottom = Math.max(top, height - getPaddingBottom());
        clipping.set(left, top, right, bottom);
        contentBounds.set(left, top, right, bottom);
        fitInside(contentBounds, contentAspectRatio, contentBounds);
        frame.set(contentBounds);
        fitInside(contentBounds, aspectRatio, frame);
        // Sony expands the stroked frame by half its stroke width, then clips it
        // to the active picture bounds. Keep the entire edge visible at 16:9.
        int strokeOutset = (int) Math.ceil(strokeWidth / 2f);
        if (!frame.isEmpty() && strokeOutset > 0) {
            frame.inset(-strokeOutset, -strokeOutset);
        }

        innerCircle.reset();
        outerCircle.reset();
        if (!frame.isEmpty()) {
            innerCircle.addCircle(frame.exactCenterX(), frame.exactCenterY(),
                    innerRadius, Path.Direction.CW);
            outerCircle.addCircle(frame.exactCenterX(), frame.exactCenterY(),
                    outerRadius, Path.Direction.CW);
        }
        invalidate();
    }

    private static void fitInside(Rect bounds, float ratio, Rect out) {
        if (bounds.isEmpty() || ratio <= 0f) {
            out.setEmpty();
            return;
        }
        float width = bounds.width();
        float height = bounds.height();
        float boundsRatio = width / height;
        float fittedWidth = boundsRatio > ratio ? height * ratio : width;
        float fittedHeight = boundsRatio > ratio ? height : width / ratio;
        int left = Math.round(bounds.exactCenterX() - fittedWidth / 2f);
        int top = Math.round(bounds.exactCenterY() - fittedHeight / 2f);
        int right = Math.round(bounds.exactCenterX() + fittedWidth / 2f);
        int bottom = Math.round(bounds.exactCenterY() + fittedHeight / 2f);
        out.set(left, top, right, bottom);
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (frame.isEmpty()) return;

        canvas.save();
        canvas.clipRect(contentBounds);
        canvas.drawRect(frame, paint);
        canvas.save();
        canvas.clipOutPath(innerCircle);
        canvas.clipPath(outerCircle);
        canvas.drawLine(frame.left, frame.exactCenterY(),
                frame.right, frame.exactCenterY(), paint);
        canvas.drawLine(frame.exactCenterX(), frame.top,
                frame.exactCenterX(), frame.bottom, paint);
        canvas.restore();
        canvas.restore();
    }

    public void setStrokeColor(int color) { paint.setColor(color); invalidate(); }
    public void setStrokeWidth(int width) {
        strokeWidth = Math.max(1, width);
        paint.setStrokeWidth(strokeWidth);
        rebuildGeometry(getWidth(), getHeight());
    }

    /** Sets the guide's width-to-height ratio, e.g. 16f / 9f. */
    public void setAspectRatio(float ratio) {
        if (ratio <= 0f || Float.isNaN(ratio) || Float.isInfinite(ratio)) return;
        aspectRatio = ratio;
        rebuildGeometry(getWidth(), getHeight());
    }

    /** Sets the actual preview picture ratio used as the guide's clipping region. */
    public void setContentAspectRatio(float ratio) {
        if (ratio <= 0f || Float.isNaN(ratio) || Float.isInfinite(ratio)) return;
        contentAspectRatio = ratio;
        rebuildGeometry(getWidth(), getHeight());
    }

    public float getAspectRatio() { return aspectRatio; }
    public float getContentAspectRatio() { return contentAspectRatio; }

    public void setInnerRadius(int radius) {
        innerRadius = Math.max(0, radius);
        rebuildGeometry(getWidth(), getHeight());
    }

    public void setOuterRadius(int radius) {
        outerRadius = Math.max(innerRadius, radius);
        rebuildGeometry(getWidth(), getHeight());
    }
}