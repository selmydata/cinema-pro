package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import androidx.appcompat.widget.AppCompatSeekBar;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.CameraAccessor;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.configuration.UserSettingKey;
import com.sonymobile.cinemapro.configuration.parameters.Lens;
import com.sonymobile.cinemapro.device.CameraInfo;
import com.sonymobile.cinemapro.device.CaptureResultNotifier;
import com.sonymobile.cinemapro.util.CameraInfoUtil;
import com.sonymobile.cinemapro.util.capability.PlatformCapability;

/* JADX INFO: loaded from: classes.dex */
public class MeteredManualView extends AppCompatSeekBar implements CameraAccessor.ProperExposureGapChangedListener, CameraAccessor.SwitchCameraListener, UpdateDisplayMonitor.UpdateDisplayListener {
    private CameraAccessor mCameraAccessor;
    private final Paint mFrame;
    private volatile boolean mIsNeedUpdate;
    private boolean mIsVisibleMerterText;
    private final String mMinusText;
    private final String mPlusText;
    private volatile int mProperExposureGap;
    private final Paint mTextPaint;
    private final Drawable mTickDrawable;
    private final int mUiStep;

    @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
    public void onStarted() {
    }

    public MeteredManualView(Context context) {
        this(context, null);
    }

    public MeteredManualView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MeteredManualView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        Paint paint = new Paint();
        this.mTextPaint = paint;
        Paint paint2 = new Paint();
        this.mFrame = paint2;
        Drawable drawable = getContext().getDrawable(C1007R.drawable.cine_rec_mm_scale_icn);
        this.mTickDrawable = drawable;
        this.mPlusText = getContext().getString(C1007R.string.cinema_rec_ruler_label_plus_txt);
        this.mMinusText = getContext().getString(C1007R.string.cinema_rec_ruler_label_minus_txt);
        this.mUiStep = 3;
        this.mIsVisibleMerterText = true;
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        int i2 = intrinsicWidth >= 0 ? intrinsicWidth / 2 : 1;
        int i3 = intrinsicHeight >= 0 ? intrinsicHeight / 2 : 1;
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(C1007R.dimen.metered_manual_thickness);
        drawable.setBounds(-i2, -i3, i2, i3);
        paint.setTextSize(getResources().getDimensionPixelSize(C1007R.dimen.metered_manual_text_size));
        paint.setColor(getContext().getColor(C1007R.color.metered_manual_text_color));
        paint.setAntiAlias(true);
        paint2.setAntiAlias(true);
        paint2.setStrokeWidth(dimensionPixelSize);
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setColor(getContext().getColor(C1007R.color.metered_manual_frame_color));
        setEnabled(false);
    }

    @Override // android.widget.ProgressBar, android.view.View
    public void onVisibilityAggregated(boolean z) {
        super.onVisibilityAggregated(z);
        updateProperExposureGapChangedListener(z);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.ProperExposureGapChangedListener
    public void onProperExposureGapChanged(CaptureResultNotifier.ProperExposureGapResult properExposureGapResult) {
        if (properExposureGapResult != null) {
            this.mProperExposureGap = convert(properExposureGapResult.getProperExposureGap());
            this.mIsNeedUpdate = true;
        }
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        if (this.mIsNeedUpdate) {
            this.mIsNeedUpdate = false;
            setProgress(this.mProperExposureGap);
            if (this.mProperExposureGap < getMin() || this.mProperExposureGap > getMax()) {
                invalidate();
            }
        }
    }

    @Override // androidx.appcompat.widget.AppCompatSeekBar, android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    protected synchronized void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        drawRuler(canvas);
    }

    @Override // com.sonymobile.cinemapro.CameraAccessor.SwitchCameraListener
    public void onFinished() {
        updateRange();
    }

    public void setCameraAccessor(CameraAccessor cameraAccessor) {
        this.mCameraAccessor = cameraAccessor;
        updateProperExposureGapChangedListener(getVisibility() == 0);
    }

    private void drawRuler(Canvas canvas) {
        float width = getWidth();
        float height = getHeight();
        int max = getMax() - getMin();
        if (max <= 1) {
            return;
        }
        float width2 = ((getWidth() - getPaddingLeft()) - getPaddingRight()) / max;
        Paint.FontMetrics fontMetrics = this.mTextPaint.getFontMetrics();
        float f = (-(fontMetrics.ascent + fontMetrics.descent)) / 2.0f;
        canvas.save();
        canvas.translate(getPaddingLeft(), (((getHeight() - getPaddingBottom()) - fontMetrics.ascent) - fontMetrics.descent) / 2.0f);
        drawCursor();
        int min = getMin() / 3;
        int max2 = getMax() / 3;
        int i = 0;
        while (i <= max) {
            canvas.translate(i == 0 ? -width2 : width2, 0.0f);
            if (i % 3 == 0) {
                int i2 = (i / 3) + min;
                if (i2 == min || i2 == max2) {
                    drawSignedNumber(canvas, i2, width2, f);
                } else {
                    String strValueOf = String.valueOf(Math.abs(i2));
                    canvas.drawText(strValueOf, (-this.mTextPaint.measureText(strValueOf)) / 2.0f, f, this.mTextPaint);
                }
            } else {
                this.mTickDrawable.draw(canvas);
            }
            i++;
        }
        canvas.restore();
        canvas.drawRect(0.0f, 0.0f, width, height, this.mFrame);
    }

    private void updateProperExposureGapChangedListener(boolean z) {
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor == null) {
            return;
        }
        if (z) {
            updateRange();
            this.mCameraAccessor.registerProperExposureGapChangedListener(this);
            this.mCameraAccessor.registerSwitchCameraListener(this);
        } else {
            cameraAccessor.unregisterProperExposureGapChangedListener(this);
            this.mCameraAccessor.unregisterSwitchCameraListener(this);
        }
    }

    private void updateRange() {
        CameraAccessor cameraAccessor = this.mCameraAccessor;
        if (cameraAccessor == null || cameraAccessor.getUserSettings() == null) {
            return;
        }
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
        int minExposureCompensation = PlatformCapability.getMinExposureCompensation(cameraId);
        int maxExposureCompensation = PlatformCapability.getMaxExposureCompensation(cameraId);
        float exposureCompensationStep = 3.0f / ((int) (1.0f / PlatformCapability.getExposureCompensationStep(cameraId)));
        setMin((int) (minExposureCompensation * exposureCompensationStep));
        setMax((int) (maxExposureCompensation * exposureCompensationStep));
    }

    private void drawCursor() {
        Drawable thumb = getThumb();
        if (thumb instanceof AnimationDrawable) {
            if (this.mProperExposureGap < getMin() || this.mProperExposureGap > getMax()) {
                ((AnimationDrawable) thumb).start();
            } else {
                AnimationDrawable animationDrawable = (AnimationDrawable) thumb;
                animationDrawable.stop();
                animationDrawable.selectDrawable(0);
            }
            this.mIsVisibleMerterText = ((AnimationDrawable) thumb).getFrame(0).isVisible();
        }
    }

    private void drawSignedNumber(Canvas canvas, int i, float f, float f2) {
        String str = i > 0 ? this.mPlusText : this.mMinusText;
        String strValueOf = String.valueOf(Math.abs(i));
        if (isBlinkOn(i)) {
            str = "";
            strValueOf = "";
        }
        if (str.equals(this.mPlusText)) {
            canvas.drawText(strValueOf, (-this.mTextPaint.measureText(strValueOf)) / 2.0f, f2, this.mTextPaint);
            canvas.translate(f, 0.0f);
            canvas.drawText(str, (-this.mTextPaint.measureText(str)) / 2.0f, f2, this.mTextPaint);
        } else {
            canvas.drawText(str, (-this.mTextPaint.measureText(str)) / 2.0f, f2, this.mTextPaint);
            canvas.translate(f, 0.0f);
            canvas.drawText(strValueOf, (-this.mTextPaint.measureText(strValueOf)) / 2.0f, f2, this.mTextPaint);
        }
    }

    private boolean isBlinkOn(int i) {
        return !this.mIsVisibleMerterText && ((i > 0 && this.mProperExposureGap > getMax()) || (i < 0 && this.mProperExposureGap < getMin()));
    }

    private int convert(int i) {
        CameraInfo.CameraId cameraId = CameraInfoUtil.getCameraId(((Lens) this.mCameraAccessor.getUserSettings().get(UserSettingKey.LENS)).getCapturingMode());
        int minExposureCompensation = PlatformCapability.getMinExposureCompensation(cameraId);
        int maxExposureCompensation = PlatformCapability.getMaxExposureCompensation(cameraId);
        int exposureCompensationStep = (int) (1.0f / PlatformCapability.getExposureCompensationStep(cameraId));
        if (i < minExposureCompensation) {
            return ((int) (minExposureCompensation * (3.0f / exposureCompensationStep))) - 1;
        }
        return i > maxExposureCompensation ? ((int) (maxExposureCompensation * (3.0f / exposureCompensationStep))) + 1 : (int) (Math.ceil(((double) (Math.abs(i) * (3.0f / exposureCompensationStep))) - 0.5d) * ((double) Math.signum(i)));
    }
}
