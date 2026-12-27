package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;

/* JADX INFO: loaded from: classes.dex */
public class HistogramView extends View implements CameraAccessor.HistogramChangedListener, UpdateDisplayMonitor.UpdateDisplayListener {
    private static final float VERTICAL_LIMIT_RATIO = 0.0417f;
    private int mBackgroundColor;
    private CameraAccessor mCameraAccessor;
    private int mFrameColor;
    private int mFrameThickness;
    private float mHeight;
    private CaptureResultNotifier.HistogramResult mHistogramResult;
    private boolean mIsUpdated;
    private final Paint mPaint;
    private float mWidth;

    public HistogramView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mPaint = new Paint();
        this.mIsUpdated = false;
        init(context, attributeSet);
    }

    public HistogramView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mPaint = new Paint();
        this.mIsUpdated = false;
        init(context, attributeSet);
    }

    public HistogramView(Context context) {
        super(context);
        this.mPaint = new Paint();
        this.mIsUpdated = false;
        init(context, null);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.mPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SCREEN));
        this.mFrameThickness = context.getResources().getDimensionPixelSize(C1007R.dimen.histogram_line_thickness);
        this.mFrameColor = context.getResources().getColor(C1007R.color.histogram_frame_color);
        TypedArray typedArrayObtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, C1007R.styleable.HistogramView);
        this.mBackgroundColor = typedArrayObtainStyledAttributes.getColor(0, ViewCompat.MEASURED_STATE_MASK);
        typedArrayObtainStyledAttributes.recycle();
    }

    public void setCameraAccessor(CameraAccessor cameraAccessor) {
        this.mCameraAccessor = cameraAccessor;
        updateHistogramChangedListener(getVisibility() == 0);
    }

    private void updateHistogramChangedListener(boolean z) {
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor == null) {
            return;
        }
        if (z) {
            cameraAccessor.registerHistogramChangedListener(this);
        } else {
            cameraAccessor.unregisterHistogramChangedListener(this);
        }
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.HistogramChangedListener
    public void onHistogramChanged(CaptureResultNotifier.HistogramResult histogramResult) {
        this.mHistogramResult = histogramResult;
        this.mIsUpdated = true;
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        if (this.mHistogramResult != null && getVisibility() == 0 && this.mIsUpdated) {
            postInvalidate();
            this.mIsUpdated = false;
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        this.mWidth = i;
        this.mHeight = i2;
    }

    @Override // android.view.View
    public void onVisibilityAggregated(boolean z) {
        super.onVisibilityAggregated(z);
        updateHistogramChangedListener(z);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.drawColor(this.mBackgroundColor);
        this.mPaint.setColor(this.mFrameColor);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setStrokeWidth(this.mFrameThickness);
        int i = this.mFrameThickness;
        canvas.drawRect((float) (((double) i) * 0.5d), (float) (((double) i) * 0.5d), this.mWidth - ((float) (((double) i) * 0.5d)), this.mHeight - ((float) (((double) i) * 0.5d)), this.mPaint);
        CaptureResultNotifier.HistogramResult histogramResult = this.mHistogramResult;
        if (histogramResult == null) {
            return;
        }
        int histogramBucketCount = histogramResult.getHistogramBucketCount();
        float f = this.mWidth;
        int i2 = this.mFrameThickness;
        float f2 = (f - (i2 * 2.0f)) / histogramBucketCount;
        float f3 = this.mHeight - (i2 * 2.0f);
        this.mPaint.setStrokeWidth(f2);
        this.mPaint.setColor(ContextCompat.getColor(getContext(), C1007R.color.histogram_l_chart_line_color));
        for (int i3 = 0; i3 < this.mHistogramResult.getHistogram().length; i3++) {
            float f4 = (i3 + 0.5f) * f2;
            float maxHistogramCount = this.mHistogramResult.getHistogram()[i3] / this.mHistogramResult.getMaxHistogramCount();
            float f5 = maxHistogramCount <= VERTICAL_LIMIT_RATIO ? maxHistogramCount / VERTICAL_LIMIT_RATIO : 1.0f;
            int i4 = this.mFrameThickness;
            canvas.drawLine(f4 + i4, this.mHeight - i4, f4 + i4, f3 - (f5 * f3), this.mPaint);
        }
    }
}
