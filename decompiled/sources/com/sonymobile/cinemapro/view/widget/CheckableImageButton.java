package com.sonymobile.cinemapro.view.widget;

import android.R;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.Checkable;
import androidx.appcompat.widget.AppCompatImageButton;

/* JADX INFO: loaded from: classes.dex */
public class CheckableImageButton extends AppCompatImageButton implements Checkable {
    private static final int[] STATE_CHECKED = {R.attr.state_checked};
    private boolean mIsChecked;
    private OnCheckedChangedListener mOnCheckedChangedListener;

    public interface OnCheckedChangedListener {
        void onCheckedChanged(Checkable checkable, boolean z);
    }

    public CheckableImageButton(Context context) {
        super(context);
        this.mIsChecked = false;
    }

    public CheckableImageButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mIsChecked = false;
    }

    public CheckableImageButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mIsChecked = false;
    }

    @Override // android.view.View
    public boolean performClick() {
        toggle();
        return super.performClick();
    }

    @Override // android.widget.ImageView, android.view.View
    public int[] onCreateDrawableState(int i) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i + 1);
        if (isChecked()) {
            mergeDrawableStates(iArrOnCreateDrawableState, STATE_CHECKED);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z) {
        if (z != this.mIsChecked) {
            this.mIsChecked = z;
            refreshDrawableState();
            OnCheckedChangedListener onCheckedChangedListener = this.mOnCheckedChangedListener;
            if (onCheckedChangedListener != null) {
                onCheckedChangedListener.onCheckedChanged(this, z);
            }
        }
    }

    @Override // android.widget.Checkable
    public void toggle() {
        setChecked(!this.mIsChecked);
    }

    @Override // android.widget.Checkable
    public boolean isChecked() {
        return this.mIsChecked;
    }

    public void setOnCheckedChangedListener(OnCheckedChangedListener onCheckedChangedListener) {
        this.mOnCheckedChangedListener = onCheckedChangedListener;
    }
}
