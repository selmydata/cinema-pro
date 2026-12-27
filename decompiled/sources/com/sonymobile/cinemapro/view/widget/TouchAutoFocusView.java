package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Point;
import android.graphics.Rect;
import android.os.Handler;
import android.os.Looper;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import android.widget.ImageView;
import com.sonymobile.cinemapro.C1007R;

/* JADX INFO: loaded from: classes.dex */
public class TouchAutoFocusView extends FrameLayout {
    private static final int FOCUS_LOCK_TIME_MILLIS = 1000;
    private boolean mIsAf;
    private PreviewTouchListener mListener;
    private Rect mPosition;
    private int mPreviewHeight;
    private int mPreviewWidth;

    public interface PreviewTouchListener {
        void onTouch(Rect rect);
    }

    public TouchAutoFocusView(Context context) {
        this(context, null);
    }

    public TouchAutoFocusView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, C1007R.styleable.TouchAutoFocusView);
        this.mIsAf = typedArrayObtainStyledAttributes.getBoolean(0, false);
        typedArrayObtainStyledAttributes.recycle();
    }

    public void setCallback(PreviewTouchListener previewTouchListener) {
        this.mListener = previewTouchListener;
    }

    public void setLockFocusImage(boolean z) {
        if (z) {
            setFocusImage(C1007R.drawable.cine_rec_touch_focus_locked_icn);
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() { // from class: com.sonymobile.cinemapro.view.widget.TouchAutoFocusView.1
                @Override // java.lang.Runnable
                public void run() {
                    TouchAutoFocusView.this.removeChild();
                }
            }, 1000L);
            return;
        }
        removeChild();
    }

    public void removeChild() {
        for (int i = 0; i < getChildCount(); i++) {
            removeViewAt(i);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Rect rect;
        if (this.mListener != null && ((motionEvent.getAction() == 1 || motionEvent.getAction() == 6) && contains((int) motionEvent.getX(), (int) motionEvent.getY()))) {
            if (this.mIsAf && (rect = this.mPosition) != null && rect.contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
                this.mPosition = null;
                removeChild();
                this.mListener.onTouch(null);
            } else {
                this.mPosition = getPosition(motionEvent);
                setFocusImage(this.mIsAf ? C1007R.drawable.cine_rec_focus_area_icn : C1007R.drawable.cine_rec_touch_focus_icn);
                this.mListener.onTouch(this.mPosition);
            }
        }
        return true;
    }

    private Rect getPosition(MotionEvent motionEvent) {
        int dimensionPixelSize;
        Point point = new Point((int) motionEvent.getX(), (int) motionEvent.getY());
        if (this.mIsAf) {
            dimensionPixelSize = (this.mPreviewWidth / 6) / 2;
            if (point.x - dimensionPixelSize < 0) {
                point.x = dimensionPixelSize;
            }
            if (point.y - dimensionPixelSize < 0) {
                point.y = dimensionPixelSize;
            }
            int i = point.x;
            int i2 = this.mPreviewWidth;
            if (i > i2 - dimensionPixelSize) {
                point.x = i2 - dimensionPixelSize;
            }
            int i3 = point.y;
            int i4 = this.mPreviewHeight;
            if (i3 > i4 - dimensionPixelSize) {
                point.y = i4 - dimensionPixelSize;
            }
        } else {
            dimensionPixelSize = getContext().getResources().getDimensionPixelSize(C1007R.dimen.focus_rect_single_width) / 2;
        }
        return new Rect(point.x - dimensionPixelSize, point.y - dimensionPixelSize, point.x + dimensionPixelSize, point.y + dimensionPixelSize);
    }

    private void setFocusImage(int i) {
        if (this.mPosition == null) {
            return;
        }
        removeChild();
        Context context = getContext();
        if (context == null) {
            return;
        }
        ImageView imageView = new ImageView(context);
        imageView.setImageDrawable(context.getDrawable(i));
        imageView.setScaleType(ImageView.ScaleType.FIT_XY);
        imageView.setPadding(this.mPosition.left, this.mPosition.top, getWidth() - this.mPosition.right, getHeight() - this.mPosition.bottom);
        addView(imageView);
    }

    private boolean contains(int i, int i2) {
        Rect rect = new Rect();
        getDrawingRect(rect);
        return rect.contains(i, i2);
    }

    public void setPreviewSize(int i, int i2) {
        this.mPreviewWidth = i;
        this.mPreviewHeight = i2;
    }
}
