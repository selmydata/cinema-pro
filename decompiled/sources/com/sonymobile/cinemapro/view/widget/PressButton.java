package com.sonymobile.cinemapro.view.widget;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.widget.AppCompatButton;

/* JADX INFO: loaded from: classes.dex */
public class PressButton extends AppCompatButton {
    private boolean mIsPressed;
    private OnPressButtonEventListener mOnPressButtonEventListener;

    public interface OnPressButtonEventListener {
        void onClick(View view);

        void onPress(View view, boolean z);
    }

    public PressButton(Context context) {
        this(context, null);
    }

    public PressButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PressButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mIsPressed = false;
    }

    @Override // android.view.View
    protected void dispatchSetPressed(boolean z) {
        super.dispatchSetPressed(z);
        this.mIsPressed = z;
        OnPressButtonEventListener onPressButtonEventListener = this.mOnPressButtonEventListener;
        if (onPressButtonEventListener != null) {
            onPressButtonEventListener.onPress(this, z);
        }
    }

    @Override // android.view.View
    public boolean performClick() {
        OnPressButtonEventListener onPressButtonEventListener;
        if (!this.mIsPressed && (onPressButtonEventListener = this.mOnPressButtonEventListener) != null) {
            onPressButtonEventListener.onClick(this);
        }
        return super.performClick();
    }

    public void setOnPressButtonEventListener(OnPressButtonEventListener onPressButtonEventListener) {
        this.mOnPressButtonEventListener = onPressButtonEventListener;
        setClickable(onPressButtonEventListener != null);
    }
}
