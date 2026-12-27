package com.sonymobile.cinemapro.view.widget;

import android.R;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import androidx.core.view.ViewCompat;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.UpdateDisplayMonitor;
import com.sonymobile.cinemapro.common.util.CamLog;
import com.sonymobile.cinemapro.common.util.debug.DebugParameterUtils;
import com.sonymobile.cinemapro.setting.CinemaSettingKeys;
import com.sonymobile.cinemapro.setting.CinemaSettings;
import com.sonymobile.cinemapro.util.SpiritLevelMonitor;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class SpiritLevelView extends LinearLayout implements SpiritLevelMonitor.SpiritLevelListener, UpdateDisplayMonitor.UpdateDisplayListener {
    private static final float MAX_INDICATOR_RANGE = 20.0f;
    private static final float MIN_INDICATOR_RANGE = -20.0f;
    private TiltAngleView mHorizontalTiltAngleView;
    private volatile int mOrientation;
    private volatile float mPitch;
    private volatile float mRoll;
    private volatile float mRollOffset;
    private final SpiritLevelMonitor mSpiritLevelMonitor;

    public SpiritLevelView(Context context) {
        this(context, null);
    }

    public SpiritLevelView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SpiritLevelView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mOrientation = 0;
        this.mPitch = Float.NaN;
        this.mRoll = Float.NaN;
        this.mRollOffset = 0.0f;
        this.mSpiritLevelMonitor = SpiritLevelMonitor.getInstance(context.getApplicationContext());
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        TiltAngleView tiltAngleView = (TiltAngleView) findViewById(C1007R.id.tilt_angle_horizontal);
        this.mHorizontalTiltAngleView = tiltAngleView;
        tiltAngleView.setAngle(0, this.mRoll - this.mRollOffset);
    }

    @Override // android.view.View
    public void onVisibilityAggregated(boolean z) {
        super.onVisibilityAggregated(z);
        if (z) {
            this.mRollOffset = ((Float) CinemaSettings.getInstance().get(CinemaSettingKeys.KEY_SPIRIT_LEVEL_USER_CALIBRATION_OFFSET)).floatValue();
            this.mSpiritLevelMonitor.registerSpiritLevelListener(this);
        } else {
            this.mSpiritLevelMonitor.unregisterSpiritLevelListener(this);
        }
    }

    @Override // com.sonymobile.cinemapro.util.SpiritLevelMonitor.SpiritLevelListener
    public void onSpiritLevelChanged(int i, float f, float f2) {
        this.mOrientation = i;
        this.mPitch = f;
        this.mRoll = f2;
    }

    @Override // com.sonymobile.cinemapro.UpdateDisplayMonitor.UpdateDisplayListener
    public void onUpdateDisplayRequested() {
        int i = this.mOrientation;
        if (i == 1) {
            this.mHorizontalTiltAngleView.setAngle(1, MAX_INDICATOR_RANGE);
            return;
        }
        if (i == 2) {
            this.mHorizontalTiltAngleView.setAngle(0, this.mRoll - this.mRollOffset);
        } else if (i == 3) {
            this.mHorizontalTiltAngleView.setAngle(1, MIN_INDICATOR_RANGE);
        } else {
            if (i != 4) {
                return;
            }
            this.mHorizontalTiltAngleView.setAngle(1, this.mRoll - this.mRollOffset);
        }
    }

    public static class TiltAngleView extends View {
        public static final int AXIS_HORIZONTAL = 0;
        public static final int AXIS_HORIZONTAL_REVERSE = 1;
        public static final int AXIS_VERTICAL = 2;
        public static final int AXIS_VERTICAL_REVERSE = 3;
        private static final float CENTER_RANGE = 1.0f;
        private static final float FINENESS = 0.01f;
        private static final float INDICATOR_RANGE = 20.0f;
        private final boolean DEBUG;
        private float mAngle;
        private final Drawable mBackgroundDrawable;
        private final Drawable mIndicatorDrawable;
        private int mOrientation;
        private static final int[] DRAWABLE_STATE_NONE = new int[0];
        private static final int[] DRAWABLE_STATE_ACTIVE = {R.attr.state_active};

        public TiltAngleView(Context context) {
            this(context, null);
        }

        public TiltAngleView(Context context, AttributeSet attributeSet) {
            this(context, attributeSet, 0);
        }

        public TiltAngleView(Context context, AttributeSet attributeSet, int i) {
            super(context, attributeSet, i);
            this.DEBUG = DebugParameterUtils.INSTANCE.isShowSpiritLevelInDegrees(getContext());
            this.mOrientation = 0;
            this.mAngle = Float.NaN;
            this.mBackgroundDrawable = context.getDrawable(C1007R.drawable.spirit_level_background).mutate();
            this.mIndicatorDrawable = context.getDrawable(C1007R.drawable.spirit_level_indicator).mutate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            int width = getWidth();
            int height = getHeight();
            int paddingLeft = getPaddingLeft();
            int paddingTop = getPaddingTop();
            int paddingRight = (width - paddingLeft) - getPaddingRight();
            int paddingBottom = (height - paddingTop) - getPaddingBottom();
            int iSave = canvas.save();
            int i = this.mOrientation;
            if (i == 0) {
                canvas.translate(paddingLeft, paddingTop);
                drawIndicator(canvas, paddingRight, paddingBottom);
            } else if (i == 1) {
                canvas.rotate(180.0f);
                canvas.translate((-width) + paddingLeft, (-height) + paddingTop);
                drawIndicator(canvas, paddingRight, paddingBottom);
            } else if (i == 2) {
                canvas.rotate(90.0f);
                canvas.translate(paddingTop, (-width) + paddingLeft);
                drawIndicator(canvas, paddingBottom, paddingRight);
            } else if (i == 3) {
                canvas.rotate(270.0f);
                canvas.translate((-height) + paddingTop, paddingLeft);
                drawIndicator(canvas, paddingBottom, paddingRight);
            }
            canvas.restoreToCount(iSave);
            if (CamLog.DEBUG && this.DEBUG) {
                drawText(canvas);
            }
        }

        public void setAngle(int i, float f) {
            this.mOrientation = i;
            this.mAngle = f;
            invalidate();
        }

        private void drawIndicator(Canvas canvas, int i, int i2) {
            float f = this.mAngle;
            if (!Float.isNaN(f)) {
                f = ((int) (f / FINENESS)) * FINENESS;
                if (Math.abs(f) < 1.0f) {
                    f = 0.0f;
                }
            }
            if (f == 0.0f) {
                Drawable drawable = this.mBackgroundDrawable;
                int[] iArr = DRAWABLE_STATE_ACTIVE;
                drawable.setState(iArr);
                this.mIndicatorDrawable.setState(iArr);
            } else {
                Drawable drawable2 = this.mBackgroundDrawable;
                int[] iArr2 = DRAWABLE_STATE_NONE;
                drawable2.setState(iArr2);
                this.mIndicatorDrawable.setState(iArr2);
            }
            this.mBackgroundDrawable.setBounds(0, 0, i, i2);
            this.mBackgroundDrawable.draw(canvas);
            float f2 = i2 / 2.0f;
            float fConstrain = (i / 2.0f) * (1.0f - constrain(f / INDICATOR_RANGE, -1.0f, 1.0f));
            Drawable drawable3 = this.mIndicatorDrawable;
            drawable3.setBounds((int) Math.floor(fConstrain - (drawable3.getIntrinsicWidth() / 2.0f)), (int) Math.floor(f2 - (this.mIndicatorDrawable.getIntrinsicHeight() / 2.0f)), (int) Math.floor(fConstrain + (this.mIndicatorDrawable.getIntrinsicWidth() / 2.0f)), (int) Math.floor(f2 + (this.mIndicatorDrawable.getIntrinsicHeight() / 2.0f)));
            this.mIndicatorDrawable.draw(canvas);
        }

        private void drawText(Canvas canvas) {
            canvas.save();
            int height = getHeight();
            int i = this.mOrientation;
            if (i == 3 || i == 2) {
                canvas.rotate(90.0f);
                canvas.translate(0.0f, -getWidth());
                height = getWidth();
            }
            Paint paint = new Paint();
            paint.setStyle(Paint.Style.FILL);
            paint.setTypeface(Typeface.MONOSPACE);
            paint.setTextSize(17.5f);
            paint.setAntiAlias(true);
            String str = String.format(Locale.US, "%+06.2f°", Float.valueOf(this.mAngle));
            Rect rect = new Rect();
            paint.getTextBounds(str, 0, str.length(), rect);
            rect.offsetTo(0, height - rect.height());
            rect.inset(-5, -3);
            paint.setColor(ViewCompat.MEASURED_STATE_MASK);
            canvas.drawRect(rect, paint);
            paint.setColor(-16711681);
            canvas.drawText(str, 0.0f, height, paint);
            canvas.restore();
        }

        private static float constrain(float f, float f2, float f3) {
            return Math.max(Math.min(f, f3), f2);
        }
    }
}
