package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.SeekBar;
import androidx.appcompat.widget.AppCompatSeekBar;

/* JADX INFO: loaded from: classes.dex */
public class SliderView extends AppCompatSeekBar {
    private static final float SNAP_RANGE_RATE = 0.07f;
    private static final float SNAP_RATIO_LEFT = 0.9f;
    private static final float SNAP_RATIO_RIGHT = 0.100000024f;
    private final RectF mBounds;
    private SeekBar.OnSeekBarChangeListener mOnSeekBarChangeListener;
    private final SeekBar.OnSeekBarChangeListener mOnSeekBarChangeListenerImpl;
    private final View.OnKeyListener mOnSeekBarKeyListenerImpl;
    private int mScaledTouchSlopHalf;
    private PointF[] mSnapInterpolationCurve;
    private int mSnapProgress;
    private int mSnapRange;

    public SliderView(Context context) {
        this(context, null);
    }

    public SliderView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SliderView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mBounds = new RectF();
        SeekBar.OnSeekBarChangeListener onSeekBarChangeListener = new SeekBar.OnSeekBarChangeListener() { // from class: com.sonymobile.cinemapro.view.widget.SliderView.1
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar, int i2, boolean z) {
                if (SliderView.this.mOnSeekBarChangeListener != null) {
                    SliderView.this.mOnSeekBarChangeListener.onProgressChanged(seekBar, i2, z);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar) {
                if (SliderView.this.mOnSeekBarChangeListener != null) {
                    SliderView.this.mOnSeekBarChangeListener.onStartTrackingTouch(seekBar);
                }
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar) {
                if (SliderView.this.mOnSeekBarChangeListener != null) {
                    SliderView.this.mOnSeekBarChangeListener.onStopTrackingTouch(seekBar);
                }
            }
        };
        this.mOnSeekBarChangeListenerImpl = onSeekBarChangeListener;
        View.OnKeyListener onKeyListener = new View.OnKeyListener() { // from class: com.sonymobile.cinemapro.view.widget.SliderView.2
            @Override // android.view.View.OnKeyListener
            public boolean onKey(View view, int i2, KeyEvent keyEvent) {
                if (i2 == 21) {
                    if (keyEvent.getAction() == 1) {
                        SliderView sliderView = SliderView.this;
                        sliderView.setProgress(sliderView.getProgress() - 1, true);
                    }
                    return true;
                }
                if (i2 != 22) {
                    return false;
                }
                if (keyEvent.getAction() == 1) {
                    SliderView sliderView2 = SliderView.this;
                    sliderView2.setProgress(sliderView2.getProgress() + 1, true);
                }
                return true;
            }
        };
        this.mOnSeekBarKeyListenerImpl = onKeyListener;
        this.mScaledTouchSlopHalf = ViewConfiguration.get(context).getScaledTouchSlop() / 2;
        resetProgressInterpolator();
        super.setOnSeekBarChangeListener(onSeekBarChangeListener);
        super.setOnKeyListener(onKeyListener);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0080  */
    /* JADX WARN: Code duplicated, block: B:26:0x008f  */
    /* JADX WARN: Code duplicated, block: B:29:0x0098  */
    @Override // android.widget.AbsSeekBar, android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        SeekBar.OnSeekBarChangeListener onSeekBarChangeListener;
        if (getThumb() != null && motionEvent.getAction() == 0) {
            this.mBounds.set(getThumb().getBounds());
            this.mBounds.left -= this.mScaledTouchSlopHalf;
            this.mBounds.top -= this.mScaledTouchSlopHalf;
            this.mBounds.right += this.mScaledTouchSlopHalf;
            this.mBounds.bottom += this.mScaledTouchSlopHalf;
            if (!this.mBounds.contains(motionEvent.getX(), motionEvent.getY())) {
                return false;
            }
        }
        super.setOnSeekBarChangeListener(null);
        boolean zOnTouchEvent = super.onTouchEvent(motionEvent);
        if (zOnTouchEvent) {
            int action = motionEvent.getAction();
            if (action == 0) {
                SeekBar.OnSeekBarChangeListener onSeekBarChangeListener2 = this.mOnSeekBarChangeListener;
                if (onSeekBarChangeListener2 != null) {
                    onSeekBarChangeListener2.onStartTrackingTouch(this);
                }
            } else if (action == 1) {
                if (Math.abs(getProgress() - this.mSnapProgress) < this.mSnapRange) {
                    super.setProgress(this.mSnapProgress);
                }
                onSeekBarChangeListener = this.mOnSeekBarChangeListener;
                if (onSeekBarChangeListener != null) {
                    onSeekBarChangeListener.onStopTrackingTouch(this);
                }
            } else if (action == 2) {
                super.setProgress(getInterpolatedProgress());
                SeekBar.OnSeekBarChangeListener onSeekBarChangeListener3 = this.mOnSeekBarChangeListener;
                if (onSeekBarChangeListener3 != null) {
                    onSeekBarChangeListener3.onProgressChanged(this, getProgress(), true);
                }
            } else if (action == 3) {
                if (Math.abs(getProgress() - this.mSnapProgress) < this.mSnapRange) {
                    super.setProgress(this.mSnapProgress);
                }
                onSeekBarChangeListener = this.mOnSeekBarChangeListener;
                if (onSeekBarChangeListener != null) {
                    onSeekBarChangeListener.onStopTrackingTouch(this);
                }
            }
        }
        super.setOnSeekBarChangeListener(this.mOnSeekBarChangeListenerImpl);
        return zOnTouchEvent;
    }

    @Override // android.widget.AbsSeekBar, android.widget.ProgressBar
    public synchronized void setMax(int i) {
        super.setMax(i);
        this.mSnapProgress = constrain(this.mSnapProgress, getMin(), getMax());
        resetProgressInterpolator();
    }

    @Override // android.widget.AbsSeekBar, android.widget.ProgressBar
    public synchronized void setMin(int i) {
        super.setMin(i);
        this.mSnapProgress = constrain(this.mSnapProgress, getMin(), getMax());
        resetProgressInterpolator();
    }

    @Override // android.widget.SeekBar
    public void setOnSeekBarChangeListener(SeekBar.OnSeekBarChangeListener onSeekBarChangeListener) {
        this.mOnSeekBarChangeListener = onSeekBarChangeListener;
    }

    public void setSnapProgress(int i) {
        this.mSnapProgress = constrain(i, getMin(), getMax());
        this.mSnapRange = Math.max(Math.round(Math.abs(getMax() - getMin()) * SNAP_RANGE_RATE), 0);
        resetProgressInterpolator();
    }

    private void resetProgressInterpolator() {
        Path path = new Path();
        path.moveTo(getMin(), getMin());
        float fMax = Math.max(this.mSnapProgress - this.mSnapRange, getMin());
        path.lineTo(fMax, fMax);
        float f = fMax * SNAP_RATIO_LEFT;
        int i = this.mSnapProgress;
        path.quadTo(f + (i * SNAP_RATIO_RIGHT), i, i, i);
        float fMin = Math.min(this.mSnapProgress + this.mSnapRange, getMax());
        int i2 = this.mSnapProgress;
        path.quadTo((i2 * SNAP_RATIO_RIGHT) + (SNAP_RATIO_LEFT * fMin), i2, fMin, fMin);
        path.lineTo(getMax(), getMax());
        float[] fArrApproximate = path.approximate(1.0f);
        this.mSnapInterpolationCurve = new PointF[fArrApproximate.length / 3];
        int i3 = 0;
        int i4 = 0;
        while (true) {
            PointF[] pointFArr = this.mSnapInterpolationCurve;
            if (i3 >= pointFArr.length) {
                return;
            }
            pointFArr[i3] = new PointF(fArrApproximate[i4 + 1], fArrApproximate[i4 + 2]);
            i3++;
            i4 += 3;
        }
    }

    private int getInterpolatedProgress() {
        int progress = getProgress();
        int length = this.mSnapInterpolationCurve.length - 1;
        int i = 0;
        while (length - i > 1) {
            int i2 = (i + length) / 2;
            if (progress < this.mSnapInterpolationCurve[i2].x) {
                length = i2;
            } else {
                i = i2;
            }
        }
        if (this.mSnapInterpolationCurve[length].x == this.mSnapInterpolationCurve[i].x) {
            return Math.round(this.mSnapInterpolationCurve[i].y);
        }
        return Math.round(this.mSnapInterpolationCurve[i].y + ((this.mSnapInterpolationCurve[length].y - this.mSnapInterpolationCurve[i].y) * ((progress - this.mSnapInterpolationCurve[i].x) / (this.mSnapInterpolationCurve[length].x - this.mSnapInterpolationCurve[i].x))));
    }

    private static int constrain(int i, int i2, int i3) {
        return Math.max(Math.min(i, i3), i2);
    }
}
