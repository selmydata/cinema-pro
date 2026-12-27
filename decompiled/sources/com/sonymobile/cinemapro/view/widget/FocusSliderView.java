package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.SeekBar;
import com.sonymobile.cinemapro.C1007R;
import com.sonymobile.cinemapro.configuration.parameters.FocusRange;

/* JADX INFO: loaded from: classes.dex */
public class FocusSliderView extends FrameLayout {
    private PressButton mFocusButtonFar;
    private PressButton mFocusButtonNear;
    private SliderView mFocusSeekBar;
    private View mFrame;
    private View mImpl;
    private SeekBar mLabelSeekBar1st;
    private SeekBar mLabelSeekBar2nd;
    private Button mPullFocusButton1st;
    private Button mPullFocusButton2nd;

    public FocusSliderView(Context context) {
        super(context);
    }

    public FocusSliderView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public FocusSliderView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
    }

    public FocusSliderView(Context context, AttributeSet attributeSet, int i, int i2) {
        super(context, attributeSet, i, i2);
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        inflate(getContext(), C1007R.layout.view_focus_slider, this);
        this.mFrame = findViewById(C1007R.id.view_focus_slider_frame);
        this.mImpl = findViewById(C1007R.id.view_focus_slider_impl);
        SeekBar seekBar = (SeekBar) findViewById(C1007R.id.seekbar_focus_label_1st);
        this.mLabelSeekBar1st = seekBar;
        seekBar.setEnabled(false);
        SeekBar seekBar2 = (SeekBar) findViewById(C1007R.id.seekbar_focus_label_2nd);
        this.mLabelSeekBar2nd = seekBar2;
        seekBar2.setEnabled(false);
        this.mFocusSeekBar = (SliderView) findViewById(C1007R.id.seekbar_focus);
        Button button = (Button) findViewById(C1007R.id.focus_speed_button_1st);
        this.mPullFocusButton1st = button;
        button.setContentDescription(getResources().getString(C1007R.string.cinema_rec_accessibility_marker_button_txt, getResources().getString(C1007R.string.cinema_rec_focus_marker_indicator_1st_txt)));
        Button button2 = (Button) findViewById(C1007R.id.focus_speed_button_2nd);
        this.mPullFocusButton2nd = button2;
        button2.setContentDescription(getResources().getString(C1007R.string.cinema_rec_accessibility_marker_button_txt, getResources().getString(C1007R.string.cinema_rec_focus_marker_indicator_2nd_txt)));
        this.mFocusButtonFar = (PressButton) findViewById(C1007R.id.button_focus_far);
        this.mFocusButtonNear = (PressButton) findViewById(C1007R.id.button_focus_near);
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.mImpl.measure(View.MeasureSpec.makeMeasureSpec(this.mFrame.getMeasuredHeight(), Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(this.mFrame.getMeasuredWidth(), Integer.MIN_VALUE));
    }

    public void setFocusLabelPosition1st(int i) {
        this.mLabelSeekBar1st.setProgress(i);
    }

    public void setFocusLabelPosition2nd(int i) {
        this.mLabelSeekBar2nd.setProgress(i);
    }

    public void setFocusRange(FocusRange focusRange, int i, boolean z) {
        boolean z2 = focusRange.getKey().isSelectable() && focusRange == FocusRange.MF;
        this.mFocusSeekBar.setEnabled(z2);
        this.mFocusSeekBar.setMax(999);
        this.mFocusSeekBar.setProgress(i);
        this.mLabelSeekBar1st.setMax(999);
        this.mLabelSeekBar1st.setVisibility((z2 && z) ? 0 : 4);
        this.mLabelSeekBar1st.setProgress(999);
        this.mLabelSeekBar2nd.setMax(999);
        this.mLabelSeekBar2nd.setVisibility((z2 && z) ? 0 : 4);
        this.mLabelSeekBar2nd.setProgress(999);
        this.mPullFocusButton1st.setVisibility((z2 && z) ? 0 : 4);
        this.mPullFocusButton2nd.setVisibility((z2 && z) ? 0 : 4);
        this.mFocusButtonFar.setVisibility(z2 ? 0 : 4);
        this.mFocusButtonNear.setVisibility(z2 ? 0 : 4);
    }

    public void changeFocusRangeDisplay(boolean z, boolean z2) {
        this.mFocusSeekBar.setEnabled(z);
        this.mLabelSeekBar1st.setVisibility((z && z2) ? 0 : 4);
        this.mLabelSeekBar2nd.setVisibility((z && z2) ? 0 : 4);
        this.mPullFocusButton1st.setVisibility((z && z2) ? 0 : 4);
        this.mPullFocusButton2nd.setVisibility((z && z2) ? 0 : 4);
        this.mFocusButtonFar.setVisibility(z ? 0 : 4);
        this.mFocusButtonNear.setVisibility(z ? 0 : 4);
    }

    public void setFocusProgress(int i) {
        this.mFocusSeekBar.setProgress(i);
    }

    public int getFocusProgress() {
        return this.mFocusSeekBar.getProgress();
    }

    public int getFocusMin() {
        return this.mFocusSeekBar.getMin();
    }

    public int getFocusMax() {
        return this.mFocusSeekBar.getMax();
    }

    public void setOnSeekBarChangeListener(SeekBar.OnSeekBarChangeListener onSeekBarChangeListener) {
        this.mFocusSeekBar.setOnSeekBarChangeListener(onSeekBarChangeListener);
    }

    public void setOnPullFocus1stClickListener(View.OnClickListener onClickListener) {
        this.mPullFocusButton1st.setOnClickListener(onClickListener);
    }

    public void setOnPullFocus2ndClickListener(View.OnClickListener onClickListener) {
        this.mPullFocusButton2nd.setOnClickListener(onClickListener);
    }

    public void setOnFocusFarPressListener(PressButton.OnPressButtonEventListener onPressButtonEventListener) {
        this.mFocusButtonFar.setOnPressButtonEventListener(onPressButtonEventListener);
    }

    public void setOnFocusNearPressListener(PressButton.OnPressButtonEventListener onPressButtonEventListener) {
        this.mFocusButtonNear.setOnPressButtonEventListener(onPressButtonEventListener);
    }

    public void setFocusFarPressed(Boolean bool) {
        this.mFocusButtonFar.setPressed(bool.booleanValue());
    }

    public void setFocusNearPressed(Boolean bool) {
        this.mFocusButtonNear.setPressed(bool.booleanValue());
    }
}
